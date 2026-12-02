module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus45326131200To45829447680Boundaries
import ConfirmedCensus45326131200To45829447680Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus45326131200To45829447680
theorem c288 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45359923200=1930939637 :=
  positive_midpoint (a:=45356236800) (b:=45359923200) (c:=45363732480) (lo:=1930789719) (mid:=1930939637) (hi:=1931095128) (u:=149918) (v:=155491) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45357957120=1930859740 :=
  positive_midpoint (a:=45356236800) (b:=45357957120) (c:=45359923200) (lo:=1930789719) (mid:=1930859740) (hi:=1930939637) (u:=70021) (v:=79897) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45357219840=1930829828 :=
  positive_midpoint (a:=45356236800) (b:=45357219840) (c:=45357957120) (lo:=1930789719) (mid:=1930829828) (hi:=1930859740) (u:=40109) (v:=29912) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45356728320=1930809816 :=
  positive_midpoint (a:=45356236800) (b:=45356728320) (c:=45357219840) (lo:=1930789719) (mid:=1930809816) (hi:=1930829828) (u:=20097) (v:=20012) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45356482560=1930799711 :=
  positive_midpoint (a:=45356236800) (b:=45356482560) (c:=45356728320) (lo:=1930789719) (mid:=1930799711) (hi:=1930809816) (u:=9992) (v:=10105) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45356359680=1930794690 :=
  positive_midpoint (a:=45356236800) (b:=45356359680) (c:=45356482560) (lo:=1930789719) (mid:=1930794690) (hi:=1930799711) (u:=4971) (v:=5021) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45356605440=1930804706 :=
  positive_midpoint (a:=45356482560) (b:=45356605440) (c:=45356728320) (lo:=1930799711) (mid:=1930804706) (hi:=1930809816) (u:=4995) (v:=5110) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45356974080=1930819786 :=
  positive_midpoint (a:=45356728320) (b:=45356974080) (c:=45357219840) (lo:=1930809816) (mid:=1930819786) (hi:=1930829828) (u:=9970) (v:=10042) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45356851200=1930814880 :=
  positive_midpoint (a:=45356728320) (b:=45356851200) (c:=45356974080) (lo:=1930809816) (mid:=1930814880) (hi:=1930819786) (u:=5064) (v:=4906) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45357096960=1930824805 :=
  positive_midpoint (a:=45356974080) (b:=45357096960) (c:=45357219840) (lo:=1930819786) (mid:=1930824805) (hi:=1930829828) (u:=5019) (v:=5023) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45357588480=1930844694 :=
  positive_midpoint (a:=45357219840) (b:=45357588480) (c:=45357957120) (lo:=1930829828) (mid:=1930844694) (hi:=1930859740) (u:=14866) (v:=15046) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45357439301=1930838660 :=
  positive_midpoint (a:=45357219840) (b:=45357439301) (c:=45357588480) (lo:=1930829828) (mid:=1930838660) (hi:=1930844694) (u:=8832) (v:=6034) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45357342720=1930834782 :=
  positive_midpoint (a:=45357219840) (b:=45357342720) (c:=45357439301) (lo:=1930829828) (mid:=1930834782) (hi:=1930838660) (u:=4954) (v:=3878) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45357465600=1930839715 :=
  positive_midpoint (a:=45357439301) (b:=45357465600) (c:=45357588480) (lo:=1930838660) (mid:=1930839715) (hi:=1930844694) (u:=1055) (v:=4979) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45357834240=1930854798 :=
  positive_midpoint (a:=45357588480) (b:=45357834240) (c:=45357957120) (lo:=1930844694) (mid:=1930854798) (hi:=1930859740) (u:=10104) (v:=4942) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45357711360=1930849742 :=
  positive_midpoint (a:=45357588480) (b:=45357711360) (c:=45357834240) (lo:=1930844694) (mid:=1930849742) (hi:=1930854798) (u:=5048) (v:=5056) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45357850764=1930855461 :=
  positive_midpoint (a:=45357834240) (b:=45357850764) (c:=45357957120) (lo:=1930854798) (mid:=1930855461) (hi:=1930859740) (u:=663) (v:=4279) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45358940160=1930899733 :=
  positive_midpoint (a:=45357957120) (b:=45358940160) (c:=45359923200) (lo:=1930859740) (mid:=1930899733) (hi:=1930939637) (u:=39993) (v:=39904) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45358448640=1930879824 :=
  positive_midpoint (a:=45357957120) (b:=45358448640) (c:=45358940160) (lo:=1930859740) (mid:=1930879824) (hi:=1930899733) (u:=20084) (v:=19909) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45358202880=1930869849 :=
  positive_midpoint (a:=45357957120) (b:=45358202880) (c:=45358448640) (lo:=1930859740) (mid:=1930869849) (hi:=1930879824) (u:=10109) (v:=9975) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45358080000=1930864769 :=
  positive_midpoint (a:=45357957120) (b:=45358080000) (c:=45358202880) (lo:=1930859740) (mid:=1930864769) (hi:=1930869849) (u:=5029) (v:=5080) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45358325760=1930874782 :=
  positive_midpoint (a:=45358202880) (b:=45358325760) (c:=45358448640) (lo:=1930869849) (mid:=1930874782) (hi:=1930879824) (u:=4933) (v:=5042) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45358694400=1930889777 :=
  positive_midpoint (a:=45358448640) (b:=45358694400) (c:=45358940160) (lo:=1930879824) (mid:=1930889777) (hi:=1930899733) (u:=9953) (v:=9956) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45358571520=1930884753 :=
  positive_midpoint (a:=45358448640) (b:=45358571520) (c:=45358694400) (lo:=1930879824) (mid:=1930884753) (hi:=1930889777) (u:=4929) (v:=5024) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45358817280=1930894708 :=
  positive_midpoint (a:=45358694400) (b:=45358817280) (c:=45358940160) (lo:=1930889777) (mid:=1930894708) (hi:=1930899733) (u:=4931) (v:=5025) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45359431680=1930919659 :=
  positive_midpoint (a:=45358940160) (b:=45359431680) (c:=45359923200) (lo:=1930899733) (mid:=1930919659) (hi:=1930939637) (u:=19926) (v:=19978) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45359185920=1930909748 :=
  positive_midpoint (a:=45358940160) (b:=45359185920) (c:=45359431680) (lo:=1930899733) (mid:=1930909748) (hi:=1930919659) (u:=10015) (v:=9911) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45359063040=1930904774 :=
  positive_midpoint (a:=45358940160) (b:=45359063040) (c:=45359185920) (lo:=1930899733) (mid:=1930904774) (hi:=1930909748) (u:=5041) (v:=4974) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45359308800=1930914686 :=
  positive_midpoint (a:=45359185920) (b:=45359308800) (c:=45359431680) (lo:=1930909748) (mid:=1930914686) (hi:=1930919659) (u:=4938) (v:=4973) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45359677440=1930929542 :=
  positive_midpoint (a:=45359431680) (b:=45359677440) (c:=45359923200) (lo:=1930919659) (mid:=1930929542) (hi:=1930939637) (u:=9883) (v:=10095) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45359554560=1930924638 :=
  positive_midpoint (a:=45359431680) (b:=45359554560) (c:=45359677440) (lo:=1930919659) (mid:=1930924638) (hi:=1930929542) (u:=4979) (v:=4904) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45359800320=1930934626 :=
  positive_midpoint (a:=45359677440) (b:=45359800320) (c:=45359923200) (lo:=1930929542) (mid:=1930934626) (hi:=1930939637) (u:=5084) (v:=5011) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45361889280=1931019867 :=
  positive_midpoint (a:=45359923200) (b:=45361889280) (c:=45363732480) (lo:=1930939637) (mid:=1931019867) (hi:=1931095128) (u:=80230) (v:=75261) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45360906240=1930979826 :=
  positive_midpoint (a:=45359923200) (b:=45360906240) (c:=45361889280) (lo:=1930939637) (mid:=1930979826) (hi:=1931019867) (u:=40189) (v:=40041) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45360414720=1930959694 :=
  positive_midpoint (a:=45359923200) (b:=45360414720) (c:=45360906240) (lo:=1930939637) (mid:=1930959694) (hi:=1930979826) (u:=20057) (v:=20132) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45360168960=1930949703 :=
  positive_midpoint (a:=45359923200) (b:=45360168960) (c:=45360414720) (lo:=1930939637) (mid:=1930949703) (hi:=1930959694) (u:=10066) (v:=9991) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45360046080=1930944677 :=
  positive_midpoint (a:=45359923200) (b:=45360046080) (c:=45360168960) (lo:=1930939637) (mid:=1930944677) (hi:=1930949703) (u:=5040) (v:=5026) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45360291840=1930954744 :=
  positive_midpoint (a:=45360168960) (b:=45360291840) (c:=45360414720) (lo:=1930949703) (mid:=1930954744) (hi:=1930959694) (u:=5041) (v:=4950) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45360660480=1930969766 :=
  positive_midpoint (a:=45360414720) (b:=45360660480) (c:=45360906240) (lo:=1930959694) (mid:=1930969766) (hi:=1930979826) (u:=10072) (v:=10060) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45360537600=1930964707 :=
  positive_midpoint (a:=45360414720) (b:=45360537600) (c:=45360660480) (lo:=1930959694) (mid:=1930964707) (hi:=1930969766) (u:=5013) (v:=5059) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45360783360=1930974813 :=
  positive_midpoint (a:=45360660480) (b:=45360783360) (c:=45360906240) (lo:=1930969766) (mid:=1930974813) (hi:=1930979826) (u:=5047) (v:=5013) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45361397760=1930999866 :=
  positive_midpoint (a:=45360906240) (b:=45361397760) (c:=45361889280) (lo:=1930979826) (mid:=1930999866) (hi:=1931019867) (u:=20040) (v:=20001) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45361152000=1930989895 :=
  positive_midpoint (a:=45360906240) (b:=45361152000) (c:=45361397760) (lo:=1930979826) (mid:=1930989895) (hi:=1930999866) (u:=10069) (v:=9971) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45361029120=1930984871 :=
  positive_midpoint (a:=45360906240) (b:=45361029120) (c:=45361152000) (lo:=1930979826) (mid:=1930984871) (hi:=1930989895) (u:=5045) (v:=5024) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45361274880=1930994872 :=
  positive_midpoint (a:=45361152000) (b:=45361274880) (c:=45361397760) (lo:=1930989895) (mid:=1930994872) (hi:=1930999866) (u:=4977) (v:=4994) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45361643520=1931009821 :=
  positive_midpoint (a:=45361397760) (b:=45361643520) (c:=45361889280) (lo:=1930999866) (mid:=1931009821) (hi:=1931019867) (u:=9955) (v:=10046) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45361520640=1931004870 :=
  positive_midpoint (a:=45361397760) (b:=45361520640) (c:=45361643520) (lo:=1930999866) (mid:=1931004870) (hi:=1931009821) (u:=5004) (v:=4951) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45361766400=1931014858 :=
  positive_midpoint (a:=45361643520) (b:=45361766400) (c:=45361889280) (lo:=1931009821) (mid:=1931014858) (hi:=1931019867) (u:=5037) (v:=5009) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45362749440=1931054991 :=
  positive_midpoint (a:=45361889280) (b:=45362749440) (c:=45363732480) (lo:=1931019867) (mid:=1931054991) (hi:=1931095128) (u:=35124) (v:=40137) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45362377352=1931039733 :=
  positive_midpoint (a:=45361889280) (b:=45362377352) (c:=45362749440) (lo:=1931019867) (mid:=1931039733) (hi:=1931054991) (u:=19866) (v:=15258) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45362135040=1931029854 :=
  positive_midpoint (a:=45361889280) (b:=45362135040) (c:=45362377352) (lo:=1931019867) (mid:=1931029854) (hi:=1931039733) (u:=9987) (v:=9879) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45362012160=1931024870 :=
  positive_midpoint (a:=45361889280) (b:=45362012160) (c:=45362135040) (lo:=1931019867) (mid:=1931024870) (hi:=1931029854) (u:=5003) (v:=4984) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45362257920=1931034879 :=
  positive_midpoint (a:=45362135040) (b:=45362257920) (c:=45362377352) (lo:=1931029854) (mid:=1931034879) (hi:=1931039733) (u:=5025) (v:=4854) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45362503680=1931044850 :=
  positive_midpoint (a:=45362377352) (b:=45362503680) (c:=45362749440) (lo:=1931039733) (mid:=1931044850) (hi:=1931054991) (u:=5117) (v:=10141) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45362380800=1931039881 :=
  positive_midpoint (a:=45362377352) (b:=45362380800) (c:=45362503680) (lo:=1931039733) (mid:=1931039881) (hi:=1931044850) (u:=148) (v:=4969) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45362626560=1931049934 :=
  positive_midpoint (a:=45362503680) (b:=45362626560) (c:=45362749440) (lo:=1931044850) (mid:=1931049934) (hi:=1931054991) (u:=5084) (v:=5057) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45363240960=1931075100 :=
  positive_midpoint (a:=45362749440) (b:=45363240960) (c:=45363732480) (lo:=1931054991) (mid:=1931075100) (hi:=1931095128) (u:=20109) (v:=20028) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45362995200=1931065114 :=
  positive_midpoint (a:=45362749440) (b:=45362995200) (c:=45363240960) (lo:=1931054991) (mid:=1931065114) (hi:=1931075100) (u:=10123) (v:=9986) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45362872320=1931060058 :=
  positive_midpoint (a:=45362749440) (b:=45362872320) (c:=45362995200) (lo:=1931054991) (mid:=1931060058) (hi:=1931065114) (u:=5067) (v:=5056) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45363118080=1931070077 :=
  positive_midpoint (a:=45362995200) (b:=45363118080) (c:=45363240960) (lo:=1931065114) (mid:=1931070077) (hi:=1931075100) (u:=4963) (v:=5023) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45363486720=1931085084 :=
  positive_midpoint (a:=45363240960) (b:=45363486720) (c:=45363732480) (lo:=1931075100) (mid:=1931085084) (hi:=1931095128) (u:=9984) (v:=10044) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45363363840=1931080113 :=
  positive_midpoint (a:=45363240960) (b:=45363363840) (c:=45363486720) (lo:=1931075100) (mid:=1931080113) (hi:=1931085084) (u:=5013) (v:=4971) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45363609600=1931090109 :=
  positive_midpoint (a:=45363486720) (b:=45363609600) (c:=45363732480) (lo:=1931085084) (mid:=1931090109) (hi:=1931095128) (u:=5025) (v:=5019) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank220471FromCounts (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : (45357439300:ℕ).primeCounting=1930838660 := c266 h0 h1
theorem rank220469FromCounts (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : (45357850763:ℕ).primeCounting=1930855461 := c271 h0 h1
theorem rank220447FromCounts (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : (45362377351:ℕ).primeCounting=1931039733 := c308 h0 h1
end ConfirmedCensus45326131200To45829447680
