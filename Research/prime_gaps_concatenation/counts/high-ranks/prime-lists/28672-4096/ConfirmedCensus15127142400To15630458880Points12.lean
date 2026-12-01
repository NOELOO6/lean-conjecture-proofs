module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c800 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15196323840=678558288 :=
  positive_midpoint (a:=15193666065) (b:=15196323840) (c:=15199208426) (lo:=678444995) (mid:=678558288) (hi:=678681232) (u:=113293) (v:=122944) b768_800 b800_832 (c768 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c784 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194866567=678496201 :=
  positive_midpoint (a:=15193666065) (b:=15194866567) (c:=15196323840) (lo:=678444995) (mid:=678496201) (hi:=678558288) (u:=51206) (v:=62087) b768_784 b784_800 (c768 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c776 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194357760=678474388 :=
  positive_midpoint (a:=15193666065) (b:=15194357760) (c:=15194866567) (lo:=678444995) (mid:=678474388) (hi:=678496201) (u:=29393) (v:=21813) b768_776 b776_784 (c768 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c772 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15193989120=678458693 :=
  positive_midpoint (a:=15193666065) (b:=15193989120) (c:=15194357760) (lo:=678444995) (mid:=678458693) (hi:=678474388) (u:=13698) (v:=15695) b768_772 b772_776 (c768 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c770 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15193866240=678453505 :=
  positive_midpoint (a:=15193666065) (b:=15193866240) (c:=15193989120) (lo:=678444995) (mid:=678453505) (hi:=678458693) (u:=8510) (v:=5188) b768_770 b770_772 (c768 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c769 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15193743360=678448265 :=
  positive_midpoint (a:=15193666065) (b:=15193743360) (c:=15193866240) (lo:=678444995) (mid:=678448265) (hi:=678453505) (u:=3270) (v:=5240) delta768 delta769 (c768 h0 h1) (c770 h0 h1) (by decide) (by decide)
theorem c771 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15193896916=678454825 :=
  positive_midpoint (a:=15193866240) (b:=15193896916) (c:=15193989120) (lo:=678453505) (mid:=678454825) (hi:=678458693) (u:=1320) (v:=3868) delta770 delta771 (c770 h0 h1) (c772 h0 h1) (by decide) (by decide)
theorem c774 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194112000=678463919 :=
  positive_midpoint (a:=15193989120) (b:=15194112000) (c:=15194357760) (lo:=678458693) (mid:=678463919) (hi:=678474388) (u:=5226) (v:=10469) b772_774 b774_776 (c772 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c773 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194035430=678460692 :=
  positive_midpoint (a:=15193989120) (b:=15194035430) (c:=15194112000) (lo:=678458693) (mid:=678460692) (hi:=678463919) (u:=1999) (v:=3227) delta772 delta773 (c772 h0 h1) (c774 h0 h1) (by decide) (by decide)
theorem c775 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194234880=678469166 :=
  positive_midpoint (a:=15194112000) (b:=15194234880) (c:=15194357760) (lo:=678463919) (mid:=678469166) (hi:=678474388) (u:=5247) (v:=5222) delta774 delta775 (c774 h0 h1) (c776 h0 h1) (by decide) (by decide)
theorem c780 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194635686=678486336 :=
  positive_midpoint (a:=15194357760) (b:=15194635686) (c:=15194866567) (lo:=678474388) (mid:=678486336) (hi:=678496201) (u:=11948) (v:=9865) b776_780 b780_784 (c776 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c778 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194480640=678479653 :=
  positive_midpoint (a:=15194357760) (b:=15194480640) (c:=15194635686) (lo:=678474388) (mid:=678479653) (hi:=678486336) (u:=5265) (v:=6683) b776_778 b778_780 (c776 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c777 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194358639=678474423 :=
  positive_midpoint (a:=15194357760) (b:=15194358639) (c:=15194480640) (lo:=678474388) (mid:=678474423) (hi:=678479653) (u:=35) (v:=5230) delta776 delta777 (c776 h0 h1) (c778 h0 h1) (by decide) (by decide)
theorem c779 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194603520=678484953 :=
  positive_midpoint (a:=15194480640) (b:=15194603520) (c:=15194635686) (lo:=678479653) (mid:=678484953) (hi:=678486336) (u:=5300) (v:=1383) delta778 delta779 (c778 h0 h1) (c780 h0 h1) (by decide) (by decide)
theorem c782 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194728038=678490220 :=
  positive_midpoint (a:=15194635686) (b:=15194728038) (c:=15194866567) (lo:=678486336) (mid:=678490220) (hi:=678496201) (u:=3884) (v:=5981) b780_782 b782_784 (c780 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c781 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194726400=678490155 :=
  positive_midpoint (a:=15194635686) (b:=15194726400) (c:=15194728038) (lo:=678486336) (mid:=678490155) (hi:=678490220) (u:=3819) (v:=65) delta780 delta781 (c780 h0 h1) (c782 h0 h1) (by decide) (by decide)
theorem c783 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194849280=678495463 :=
  positive_midpoint (a:=15194728038) (b:=15194849280) (c:=15194866567) (lo:=678490220) (mid:=678495463) (hi:=678496201) (u:=5243) (v:=738) delta782 delta783 (c782 h0 h1) (c784 h0 h1) (by decide) (by decide)
theorem c792 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15195709440=678532094 :=
  positive_midpoint (a:=15194866567) (b:=15195709440) (c:=15196323840) (lo:=678496201) (mid:=678532094) (hi:=678558288) (u:=35893) (v:=26194) b784_792 b792_800 (c784 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c788 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15195217920=678511104 :=
  positive_midpoint (a:=15194866567) (b:=15195217920) (c:=15195709440) (lo:=678496201) (mid:=678511104) (hi:=678532094) (u:=14903) (v:=20990) b784_788 b788_792 (c784 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c786 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15195005098=678502089 :=
  positive_midpoint (a:=15194866567) (b:=15195005098) (c:=15195217920) (lo:=678496201) (mid:=678502089) (hi:=678511104) (u:=5888) (v:=9015) b784_786 b786_788 (c784 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c785 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15194972160=678500728 :=
  positive_midpoint (a:=15194866567) (b:=15194972160) (c:=15195005098) (lo:=678496201) (mid:=678500728) (hi:=678502089) (u:=4527) (v:=1361) delta784 delta785 (c784 h0 h1) (c786 h0 h1) (by decide) (by decide)
theorem c787 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15195095040=678505917 :=
  positive_midpoint (a:=15195005098) (b:=15195095040) (c:=15195217920) (lo:=678502089) (mid:=678505917) (hi:=678511104) (u:=3828) (v:=5187) delta786 delta787 (c786 h0 h1) (c788 h0 h1) (by decide) (by decide)
theorem c790 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15195463680=678521643 :=
  positive_midpoint (a:=15195217920) (b:=15195463680) (c:=15195709440) (lo:=678511104) (mid:=678521643) (hi:=678532094) (u:=10539) (v:=10451) b788_790 b790_792 (c788 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c789 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15195340800=678516370 :=
  positive_midpoint (a:=15195217920) (b:=15195340800) (c:=15195463680) (lo:=678511104) (mid:=678516370) (hi:=678521643) (u:=5266) (v:=5273) delta788 delta789 (c788 h0 h1) (c790 h0 h1) (by decide) (by decide)
theorem c791 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15195586560=678526832 :=
  positive_midpoint (a:=15195463680) (b:=15195586560) (c:=15195709440) (lo:=678521643) (mid:=678526832) (hi:=678532094) (u:=5189) (v:=5262) delta790 delta791 (c790 h0 h1) (c792 h0 h1) (by decide) (by decide)
theorem c796 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15195974891=678543373 :=
  positive_midpoint (a:=15195709440) (b:=15195974891) (c:=15196323840) (lo:=678532094) (mid:=678543373) (hi:=678558288) (u:=11279) (v:=14915) b792_796 b796_800 (c792 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c794 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15195832320=678537356 :=
  positive_midpoint (a:=15195709440) (b:=15195832320) (c:=15195974891) (lo:=678532094) (mid:=678537356) (hi:=678543373) (u:=5262) (v:=6017) b792_794 b794_796 (c792 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c793 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15195743977=678533575 :=
  positive_midpoint (a:=15195709440) (b:=15195743977) (c:=15195832320) (lo:=678532094) (mid:=678533575) (hi:=678537356) (u:=1481) (v:=3781) delta792 delta793 (c792 h0 h1) (c794 h0 h1) (by decide) (by decide)
theorem c795 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15195955200=678542594 :=
  positive_midpoint (a:=15195832320) (b:=15195955200) (c:=15195974891) (lo:=678537356) (mid:=678542594) (hi:=678543373) (u:=5238) (v:=779) delta794 delta795 (c794 h0 h1) (c796 h0 h1) (by decide) (by decide)
theorem c798 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15196200960=678552999 :=
  positive_midpoint (a:=15195974891) (b:=15196200960) (c:=15196323840) (lo:=678543373) (mid:=678552999) (hi:=678558288) (u:=9626) (v:=5289) b796_798 b798_800 (c796 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c797 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15196078080=678547749 :=
  positive_midpoint (a:=15195974891) (b:=15196078080) (c:=15196200960) (lo:=678543373) (mid:=678547749) (hi:=678552999) (u:=4376) (v:=5250) delta796 delta797 (c796 h0 h1) (c798 h0 h1) (by decide) (by decide)
theorem c799 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15196251997=678555162 :=
  positive_midpoint (a:=15196200960) (b:=15196251997) (c:=15196323840) (lo:=678552999) (mid:=678555162) (hi:=678558288) (u:=2163) (v:=3126) delta798 delta799 (c798 h0 h1) (c800 h0 h1) (by decide) (by decide)
theorem c816 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15197921280=678626359 :=
  positive_midpoint (a:=15196323840) (b:=15197921280) (c:=15199208426) (lo:=678558288) (mid:=678626359) (hi:=678681232) (u:=68071) (v:=54873) b800_816 b816_832 (c800 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c808 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15197061120=678589857 :=
  positive_midpoint (a:=15196323840) (b:=15197061120) (c:=15197921280) (lo:=678558288) (mid:=678589857) (hi:=678626359) (u:=31569) (v:=36502) b800_808 b808_816 (c800 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c804 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15196575300=678569102 :=
  positive_midpoint (a:=15196323840) (b:=15196575300) (c:=15197061120) (lo:=678558288) (mid:=678569102) (hi:=678589857) (u:=10814) (v:=20755) b800_804 b804_808 (c800 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c802 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15196446720=678563520 :=
  positive_midpoint (a:=15196323840) (b:=15196446720) (c:=15196575300) (lo:=678558288) (mid:=678563520) (hi:=678569102) (u:=5232) (v:=5582) b800_802 b802_804 (c800 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c801 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15196390554=678561137 :=
  positive_midpoint (a:=15196323840) (b:=15196390554) (c:=15196446720) (lo:=678558288) (mid:=678561137) (hi:=678563520) (u:=2849) (v:=2383) delta800 delta801 (c800 h0 h1) (c802 h0 h1) (by decide) (by decide)
theorem c803 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15196569600=678568854 :=
  positive_midpoint (a:=15196446720) (b:=15196569600) (c:=15196575300) (lo:=678563520) (mid:=678568854) (hi:=678569102) (u:=5334) (v:=248) delta802 delta803 (c802 h0 h1) (c804 h0 h1) (by decide) (by decide)
theorem c806 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15196815360=678579393 :=
  positive_midpoint (a:=15196575300) (b:=15196815360) (c:=15197061120) (lo:=678569102) (mid:=678579393) (hi:=678589857) (u:=10291) (v:=10464) b804_806 b806_808 (c804 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c805 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15196692480=678574126 :=
  positive_midpoint (a:=15196575300) (b:=15196692480) (c:=15196815360) (lo:=678569102) (mid:=678574126) (hi:=678579393) (u:=5024) (v:=5267) delta804 delta805 (c804 h0 h1) (c806 h0 h1) (by decide) (by decide)
theorem c807 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15196938240=678584622 :=
  positive_midpoint (a:=15196815360) (b:=15196938240) (c:=15197061120) (lo:=678579393) (mid:=678584622) (hi:=678589857) (u:=5229) (v:=5235) delta806 delta807 (c806 h0 h1) (c808 h0 h1) (by decide) (by decide)
theorem c812 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15197545293=678610488 :=
  positive_midpoint (a:=15197061120) (b:=15197545293) (c:=15197921280) (lo:=678589857) (mid:=678610488) (hi:=678626359) (u:=20631) (v:=15871) b808_812 b812_816 (c808 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c810 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15197306880=678600291 :=
  positive_midpoint (a:=15197061120) (b:=15197306880) (c:=15197545293) (lo:=678589857) (mid:=678600291) (hi:=678610488) (u:=10434) (v:=10197) b808_810 b810_812 (c808 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c809 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15197184000=678595047 :=
  positive_midpoint (a:=15197061120) (b:=15197184000) (c:=15197306880) (lo:=678589857) (mid:=678595047) (hi:=678600291) (u:=5190) (v:=5244) delta808 delta809 (c808 h0 h1) (c810 h0 h1) (by decide) (by decide)
theorem c811 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15197429760=678605494 :=
  positive_midpoint (a:=15197306880) (b:=15197429760) (c:=15197545293) (lo:=678600291) (mid:=678605494) (hi:=678610488) (u:=5203) (v:=4994) delta810 delta811 (c810 h0 h1) (c812 h0 h1) (by decide) (by decide)
theorem c814 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15197675520=678615958 :=
  positive_midpoint (a:=15197545293) (b:=15197675520) (c:=15197921280) (lo:=678610488) (mid:=678615958) (hi:=678626359) (u:=5470) (v:=10401) b812_814 b814_816 (c812 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c813 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15197552640=678610805 :=
  positive_midpoint (a:=15197545293) (b:=15197552640) (c:=15197675520) (lo:=678610488) (mid:=678610805) (hi:=678615958) (u:=317) (v:=5153) delta812 delta813 (c812 h0 h1) (c814 h0 h1) (by decide) (by decide)
theorem c815 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15197798400=678621120 :=
  positive_midpoint (a:=15197675520) (b:=15197798400) (c:=15197921280) (lo:=678615958) (mid:=678621120) (hi:=678626359) (u:=5162) (v:=5239) delta814 delta815 (c814 h0 h1) (c816 h0 h1) (by decide) (by decide)
theorem c824 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15198535680=678652520 :=
  positive_midpoint (a:=15197921280) (b:=15198535680) (c:=15199208426) (lo:=678626359) (mid:=678652520) (hi:=678681232) (u:=26161) (v:=28712) b816_824 b824_832 (c816 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c820 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15198192024=678637934 :=
  positive_midpoint (a:=15197921280) (b:=15198192024) (c:=15198535680) (lo:=678626359) (mid:=678637934) (hi:=678652520) (u:=11575) (v:=14586) b816_820 b820_824 (c816 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c818 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15198044160=678631651 :=
  positive_midpoint (a:=15197921280) (b:=15198044160) (c:=15198192024) (lo:=678626359) (mid:=678631651) (hi:=678637934) (u:=5292) (v:=6283) b816_818 b818_820 (c816 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c817 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15197961042=678628058 :=
  positive_midpoint (a:=15197921280) (b:=15197961042) (c:=15198044160) (lo:=678626359) (mid:=678628058) (hi:=678631651) (u:=1699) (v:=3593) delta816 delta817 (c816 h0 h1) (c818 h0 h1) (by decide) (by decide)
theorem c819 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15198167040=678636864 :=
  positive_midpoint (a:=15198044160) (b:=15198167040) (c:=15198192024) (lo:=678631651) (mid:=678636864) (hi:=678637934) (u:=5213) (v:=1070) delta818 delta819 (c818 h0 h1) (c820 h0 h1) (by decide) (by decide)
theorem c822 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15198412800=678647286 :=
  positive_midpoint (a:=15198192024) (b:=15198412800) (c:=15198535680) (lo:=678637934) (mid:=678647286) (hi:=678652520) (u:=9352) (v:=5234) b820_822 b822_824 (c820 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c821 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15198289920=678642099 :=
  positive_midpoint (a:=15198192024) (b:=15198289920) (c:=15198412800) (lo:=678637934) (mid:=678642099) (hi:=678647286) (u:=4165) (v:=5187) delta820 delta821 (c820 h0 h1) (c822 h0 h1) (by decide) (by decide)
theorem c823 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15198515410=678651691 :=
  positive_midpoint (a:=15198412800) (b:=15198515410) (c:=15198535680) (lo:=678647286) (mid:=678651691) (hi:=678652520) (u:=4405) (v:=829) delta822 delta823 (c822 h0 h1) (c824 h0 h1) (by decide) (by decide)
theorem c828 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15198904320=678668269 :=
  positive_midpoint (a:=15198535680) (b:=15198904320) (c:=15199208426) (lo:=678652520) (mid:=678668269) (hi:=678681232) (u:=15749) (v:=12963) b824_828 b828_832 (c824 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c826 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15198781440=678662991 :=
  positive_midpoint (a:=15198535680) (b:=15198781440) (c:=15198904320) (lo:=678652520) (mid:=678662991) (hi:=678668269) (u:=10471) (v:=5278) b824_826 b826_828 (c824 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c825 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15198658560=678657745 :=
  positive_midpoint (a:=15198535680) (b:=15198658560) (c:=15198781440) (lo:=678652520) (mid:=678657745) (hi:=678662991) (u:=5225) (v:=5246) delta824 delta825 (c824 h0 h1) (c826 h0 h1) (by decide) (by decide)
theorem c827 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15198792608=678663483 :=
  positive_midpoint (a:=15198781440) (b:=15198792608) (c:=15198904320) (lo:=678662991) (mid:=678663483) (hi:=678668269) (u:=492) (v:=4786) delta826 delta827 (c826 h0 h1) (c828 h0 h1) (by decide) (by decide)
theorem c830 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15199150080=678678707 :=
  positive_midpoint (a:=15198904320) (b:=15199150080) (c:=15199208426) (lo:=678668269) (mid:=678678707) (hi:=678681232) (u:=10438) (v:=2525) b828_830 b830_832 (c828 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c829 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15199027200=678673465 :=
  positive_midpoint (a:=15198904320) (b:=15199027200) (c:=15199150080) (lo:=678668269) (mid:=678673465) (hi:=678678707) (u:=5196) (v:=5242) delta828 delta829 (c828 h0 h1) (c830 h0 h1) (by decide) (by decide)
theorem c831 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15199162223=678679241 :=
  positive_midpoint (a:=15199150080) (b:=15199162223) (c:=15199208426) (lo:=678678707) (mid:=678679241) (hi:=678681232) (u:=534) (v:=1991) delta830 delta831 (c830 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem rank658169FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15193666064:ℕ).primeCounting=678444995 := c768 h0 h1
theorem rank658159FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15193896915:ℕ).primeCounting=678454825 := c771 h0 h1
theorem rank658153FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15194035429:ℕ).primeCounting=678460692 := c773 h0 h1
theorem rank658139FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15194358638:ℕ).primeCounting=678474423 := c777 h0 h1
theorem rank658127FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15194635685:ℕ).primeCounting=678486336 := c780 h0 h1
theorem rank658123FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15194728037:ℕ).primeCounting=678490220 := c782 h0 h1
theorem rank658117FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15194866566:ℕ).primeCounting=678496201 := c784 h0 h1
theorem rank658111FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15195005097:ℕ).primeCounting=678502089 := c786 h0 h1
theorem rank658079FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15195743976:ℕ).primeCounting=678533575 := c793 h0 h1
theorem rank658069FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15195974890:ℕ).primeCounting=678543373 := c796 h0 h1
theorem rank658057FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15196251996:ℕ).primeCounting=678555162 := c799 h0 h1
theorem rank658051FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15196390553:ℕ).primeCounting=678561137 := c801 h0 h1
theorem rank658043FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15196575299:ℕ).primeCounting=678569102 := c804 h0 h1
theorem rank658001FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15197545292:ℕ).primeCounting=678610488 := c812 h0 h1
theorem rank657983FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15197961041:ℕ).primeCounting=678628058 := c817 h0 h1
theorem rank657973FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15198192023:ℕ).primeCounting=678637934 := c820 h0 h1
theorem rank657959FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15198515409:ℕ).primeCounting=678651691 := c823 h0 h1
theorem rank657947FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15198792607:ℕ).primeCounting=678663483 := c827 h0 h1
theorem rank657931FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15199162222:ℕ).primeCounting=678679241 := c831 h0 h1
end ConfirmedCensus15127142400To15630458880
