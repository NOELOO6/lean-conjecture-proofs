module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42809548800To43312865280Boundaries
import ConfirmedCensus42809548800To43312865280Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42809548800To43312865280
theorem c800 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42903183360=1830706085 :=
  positive_midpoint (a:=42899374080) (b:=42903183360) (c:=42906869760) (lo:=1830550372) (mid:=1830706085) (hi:=1830856488) (u:=155713) (v:=150403) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42901340160=1830630585 :=
  positive_midpoint (a:=42899374080) (b:=42901340160) (c:=42903183360) (lo:=1830550372) (mid:=1830630585) (hi:=1830706085) (u:=80213) (v:=75500) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42900357120=1830590478 :=
  positive_midpoint (a:=42899374080) (b:=42900357120) (c:=42901340160) (lo:=1830550372) (mid:=1830590478) (hi:=1830630585) (u:=40106) (v:=40107) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42899865600=1830570322 :=
  positive_midpoint (a:=42899374080) (b:=42899865600) (c:=42900357120) (lo:=1830550372) (mid:=1830570322) (hi:=1830590478) (u:=19950) (v:=20156) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42899619840=1830560346 :=
  positive_midpoint (a:=42899374080) (b:=42899619840) (c:=42899865600) (lo:=1830550372) (mid:=1830560346) (hi:=1830570322) (u:=9974) (v:=9976) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42899496960=1830555301 :=
  positive_midpoint (a:=42899374080) (b:=42899496960) (c:=42899619840) (lo:=1830550372) (mid:=1830555301) (hi:=1830560346) (u:=4929) (v:=5045) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42899742720=1830565359 :=
  positive_midpoint (a:=42899619840) (b:=42899742720) (c:=42899865600) (lo:=1830560346) (mid:=1830565359) (hi:=1830570322) (u:=5013) (v:=4963) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42900111360=1830580524 :=
  positive_midpoint (a:=42899865600) (b:=42900111360) (c:=42900357120) (lo:=1830570322) (mid:=1830580524) (hi:=1830590478) (u:=10202) (v:=9954) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42899988480=1830575422 :=
  positive_midpoint (a:=42899865600) (b:=42899988480) (c:=42900111360) (lo:=1830570322) (mid:=1830575422) (hi:=1830580524) (u:=5100) (v:=5102) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42900234240=1830585542 :=
  positive_midpoint (a:=42900111360) (b:=42900234240) (c:=42900357120) (lo:=1830580524) (mid:=1830585542) (hi:=1830590478) (u:=5018) (v:=4936) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42900848640=1830610512 :=
  positive_midpoint (a:=42900357120) (b:=42900848640) (c:=42901340160) (lo:=1830590478) (mid:=1830610512) (hi:=1830630585) (u:=20034) (v:=20073) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42900602880=1830600509 :=
  positive_midpoint (a:=42900357120) (b:=42900602880) (c:=42900848640) (lo:=1830590478) (mid:=1830600509) (hi:=1830610512) (u:=10031) (v:=10003) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42900480000=1830595529 :=
  positive_midpoint (a:=42900357120) (b:=42900480000) (c:=42900602880) (lo:=1830590478) (mid:=1830595529) (hi:=1830600509) (u:=5051) (v:=4980) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42900725760=1830605495 :=
  positive_midpoint (a:=42900602880) (b:=42900725760) (c:=42900848640) (lo:=1830600509) (mid:=1830605495) (hi:=1830610512) (u:=4986) (v:=5017) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42901094400=1830620527 :=
  positive_midpoint (a:=42900848640) (b:=42901094400) (c:=42901340160) (lo:=1830610512) (mid:=1830620527) (hi:=1830630585) (u:=10015) (v:=10058) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42900971520=1830615480 :=
  positive_midpoint (a:=42900848640) (b:=42900971520) (c:=42901094400) (lo:=1830610512) (mid:=1830615480) (hi:=1830620527) (u:=4968) (v:=5047) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42901217280=1830625559 :=
  positive_midpoint (a:=42901094400) (b:=42901217280) (c:=42901340160) (lo:=1830620527) (mid:=1830625559) (hi:=1830630585) (u:=5032) (v:=5026) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42902323200=1830670869 :=
  positive_midpoint (a:=42901340160) (b:=42902323200) (c:=42903183360) (lo:=1830630585) (mid:=1830670869) (hi:=1830706085) (u:=40284) (v:=35216) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42901831680=1830650702 :=
  positive_midpoint (a:=42901340160) (b:=42901831680) (c:=42902323200) (lo:=1830630585) (mid:=1830650702) (hi:=1830670869) (u:=20117) (v:=20167) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42901585920=1830640667 :=
  positive_midpoint (a:=42901340160) (b:=42901585920) (c:=42901831680) (lo:=1830630585) (mid:=1830640667) (hi:=1830650702) (u:=10082) (v:=10035) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42901463040=1830635666 :=
  positive_midpoint (a:=42901340160) (b:=42901463040) (c:=42901585920) (lo:=1830630585) (mid:=1830635666) (hi:=1830640667) (u:=5081) (v:=5001) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42901708800=1830645721 :=
  positive_midpoint (a:=42901585920) (b:=42901708800) (c:=42901831680) (lo:=1830640667) (mid:=1830645721) (hi:=1830650702) (u:=5054) (v:=4981) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42902077440=1830660737 :=
  positive_midpoint (a:=42901831680) (b:=42902077440) (c:=42902323200) (lo:=1830650702) (mid:=1830660737) (hi:=1830670869) (u:=10035) (v:=10132) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42901954560=1830655714 :=
  positive_midpoint (a:=42901831680) (b:=42901954560) (c:=42902077440) (lo:=1830650702) (mid:=1830655714) (hi:=1830660737) (u:=5012) (v:=5023) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42902200320=1830665808 :=
  positive_midpoint (a:=42902077440) (b:=42902200320) (c:=42902323200) (lo:=1830660737) (mid:=1830665808) (hi:=1830670869) (u:=5071) (v:=5061) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42902814720=1830691024 :=
  positive_midpoint (a:=42902323200) (b:=42902814720) (c:=42903183360) (lo:=1830670869) (mid:=1830691024) (hi:=1830706085) (u:=20155) (v:=15061) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42902568960=1830680846 :=
  positive_midpoint (a:=42902323200) (b:=42902568960) (c:=42902814720) (lo:=1830670869) (mid:=1830680846) (hi:=1830691024) (u:=9977) (v:=10178) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42902446080=1830675864 :=
  positive_midpoint (a:=42902323200) (b:=42902446080) (c:=42902568960) (lo:=1830670869) (mid:=1830675864) (hi:=1830680846) (u:=4995) (v:=4982) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42902691840=1830685976 :=
  positive_midpoint (a:=42902568960) (b:=42902691840) (c:=42902814720) (lo:=1830680846) (mid:=1830685976) (hi:=1830691024) (u:=5130) (v:=5048) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42903060480=1830701064 :=
  positive_midpoint (a:=42902814720) (b:=42903060480) (c:=42903183360) (lo:=1830691024) (mid:=1830701064) (hi:=1830706085) (u:=10040) (v:=5021) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42902937600=1830696007 :=
  positive_midpoint (a:=42902814720) (b:=42902937600) (c:=42903060480) (lo:=1830691024) (mid:=1830696007) (hi:=1830701064) (u:=4983) (v:=5057) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42903171832=1830705605 :=
  positive_midpoint (a:=42903060480) (b:=42903171832) (c:=42903183360) (lo:=1830701064) (mid:=1830705605) (hi:=1830706085) (u:=4541) (v:=480) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42905149440=1830786461 :=
  positive_midpoint (a:=42903183360) (b:=42905149440) (c:=42906869760) (lo:=1830706085) (mid:=1830786461) (hi:=1830856488) (u:=80376) (v:=70027) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42904166400=1830746349 :=
  positive_midpoint (a:=42903183360) (b:=42904166400) (c:=42905149440) (lo:=1830706085) (mid:=1830746349) (hi:=1830786461) (u:=40264) (v:=40112) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42903674880=1830726336 :=
  positive_midpoint (a:=42903183360) (b:=42903674880) (c:=42904166400) (lo:=1830706085) (mid:=1830726336) (hi:=1830746349) (u:=20251) (v:=20013) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42903429120=1830716179 :=
  positive_midpoint (a:=42903183360) (b:=42903429120) (c:=42903674880) (lo:=1830706085) (mid:=1830716179) (hi:=1830726336) (u:=10094) (v:=10157) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42903306240=1830711126 :=
  positive_midpoint (a:=42903183360) (b:=42903306240) (c:=42903429120) (lo:=1830706085) (mid:=1830711126) (hi:=1830716179) (u:=5041) (v:=5053) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42903552000=1830721213 :=
  positive_midpoint (a:=42903429120) (b:=42903552000) (c:=42903674880) (lo:=1830716179) (mid:=1830721213) (hi:=1830726336) (u:=5034) (v:=5123) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42903920640=1830736350 :=
  positive_midpoint (a:=42903674880) (b:=42903920640) (c:=42904166400) (lo:=1830726336) (mid:=1830736350) (hi:=1830746349) (u:=10014) (v:=9999) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42903797760=1830731332 :=
  positive_midpoint (a:=42903674880) (b:=42903797760) (c:=42903920640) (lo:=1830726336) (mid:=1830731332) (hi:=1830736350) (u:=4996) (v:=5018) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42904043520=1830741347 :=
  positive_midpoint (a:=42903920640) (b:=42904043520) (c:=42904166400) (lo:=1830736350) (mid:=1830741347) (hi:=1830746349) (u:=4997) (v:=5002) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42904657920=1830766408 :=
  positive_midpoint (a:=42904166400) (b:=42904657920) (c:=42905149440) (lo:=1830746349) (mid:=1830766408) (hi:=1830786461) (u:=20059) (v:=20053) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42904412160=1830756319 :=
  positive_midpoint (a:=42904166400) (b:=42904412160) (c:=42904657920) (lo:=1830746349) (mid:=1830756319) (hi:=1830766408) (u:=9970) (v:=10089) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42904289280=1830751290 :=
  positive_midpoint (a:=42904166400) (b:=42904289280) (c:=42904412160) (lo:=1830746349) (mid:=1830751290) (hi:=1830756319) (u:=4941) (v:=5029) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42904535040=1830761373 :=
  positive_midpoint (a:=42904412160) (b:=42904535040) (c:=42904657920) (lo:=1830756319) (mid:=1830761373) (hi:=1830766408) (u:=5054) (v:=5035) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42904903680=1830776471 :=
  positive_midpoint (a:=42904657920) (b:=42904903680) (c:=42905149440) (lo:=1830766408) (mid:=1830776471) (hi:=1830786461) (u:=10063) (v:=9990) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42904780800=1830771468 :=
  positive_midpoint (a:=42904657920) (b:=42904780800) (c:=42904903680) (lo:=1830766408) (mid:=1830771468) (hi:=1830776471) (u:=5060) (v:=5003) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42905026560=1830781468 :=
  positive_midpoint (a:=42904903680) (b:=42905026560) (c:=42905149440) (lo:=1830776471) (mid:=1830781468) (hi:=1830786461) (u:=4997) (v:=4993) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42905886720=1830816414 :=
  positive_midpoint (a:=42905149440) (b:=42905886720) (c:=42906869760) (lo:=1830786461) (mid:=1830816414) (hi:=1830856488) (u:=29953) (v:=40074) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42905518080=1830801467 :=
  positive_midpoint (a:=42905149440) (b:=42905518080) (c:=42905886720) (lo:=1830786461) (mid:=1830801467) (hi:=1830816414) (u:=15006) (v:=14947) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42905380764=1830795963 :=
  positive_midpoint (a:=42905149440) (b:=42905380764) (c:=42905518080) (lo:=1830786461) (mid:=1830795963) (hi:=1830801467) (u:=9502) (v:=5504) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42905272320=1830791460 :=
  positive_midpoint (a:=42905149440) (b:=42905272320) (c:=42905380764) (lo:=1830786461) (mid:=1830791460) (hi:=1830795963) (u:=4999) (v:=4503) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42905395200=1830796556 :=
  positive_midpoint (a:=42905380764) (b:=42905395200) (c:=42905518080) (lo:=1830795963) (mid:=1830796556) (hi:=1830801467) (u:=593) (v:=4911) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42905748942=1830810896 :=
  positive_midpoint (a:=42905518080) (b:=42905748942) (c:=42905886720) (lo:=1830801467) (mid:=1830810896) (hi:=1830816414) (u:=9429) (v:=5518) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42905640960=1830806539 :=
  positive_midpoint (a:=42905518080) (b:=42905640960) (c:=42905748942) (lo:=1830801467) (mid:=1830806539) (hi:=1830810896) (u:=5072) (v:=4357) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42905763840=1830811478 :=
  positive_midpoint (a:=42905748942) (b:=42905763840) (c:=42905886720) (lo:=1830810896) (mid:=1830811478) (hi:=1830816414) (u:=582) (v:=4936) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42906378240=1830836522 :=
  positive_midpoint (a:=42905886720) (b:=42906378240) (c:=42906869760) (lo:=1830816414) (mid:=1830836522) (hi:=1830856488) (u:=20108) (v:=19966) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42906132480=1830826448 :=
  positive_midpoint (a:=42905886720) (b:=42906132480) (c:=42906378240) (lo:=1830816414) (mid:=1830826448) (hi:=1830836522) (u:=10034) (v:=10074) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42906009600=1830821473 :=
  positive_midpoint (a:=42905886720) (b:=42906009600) (c:=42906132480) (lo:=1830816414) (mid:=1830821473) (hi:=1830826448) (u:=5059) (v:=4975) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42906255360=1830831451 :=
  positive_midpoint (a:=42906132480) (b:=42906255360) (c:=42906378240) (lo:=1830826448) (mid:=1830831451) (hi:=1830836522) (u:=5003) (v:=5071) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42906624000=1830846471 :=
  positive_midpoint (a:=42906378240) (b:=42906624000) (c:=42906869760) (lo:=1830836522) (mid:=1830846471) (hi:=1830856488) (u:=9949) (v:=10017) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42906501120=1830841494 :=
  positive_midpoint (a:=42906378240) (b:=42906501120) (c:=42906624000) (lo:=1830836522) (mid:=1830841494) (hi:=1830846471) (u:=4972) (v:=4977) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42906746880=1830851470 :=
  positive_midpoint (a:=42906624000) (b:=42906746880) (c:=42906869760) (lo:=1830846471) (mid:=1830851470) (hi:=1830856488) (u:=4999) (v:=5018) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank233083FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42903171831:ℕ).primeCounting=1830705605 := c799 h0 h1
theorem rank233071FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42905380763:ℕ).primeCounting=1830795963 := c818 h0 h1
theorem rank233069FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42905748941:ℕ).primeCounting=1830810896 := c822 h0 h1
end ConfirmedCensus42809548800To43312865280
