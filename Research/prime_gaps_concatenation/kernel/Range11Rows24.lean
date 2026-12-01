import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits768 : ℕ := eval% primeBits 8192 6291456 sieveRows flagsBase
def tab768 : ℕ := eval% bytePrefixes bits768 0 1024
theorem raw768 : primeBits 8192 6291456 sieveRows flagsBase=bits768 := by decide +kernel
theorem tabs768 : tab768=bytePrefixes bits768 0 1024 := by decide +kernel
def leaf768 : CountRange 6291456 6299648 431502 432048 := by
  apply makeRange (bytes:=1024) (mask:=bits768) (tab:=tab768) _ tabs768 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6291456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw768
def bits769 : ℕ := eval% primeBits 8192 6299648 sieveRows flagsBase
def tab769 : ℕ := eval% bytePrefixes bits769 0 1024
theorem raw769 : primeBits 8192 6299648 sieveRows flagsBase=bits769 := by decide +kernel
theorem tabs769 : tab769=bytePrefixes bits769 0 1024 := by decide +kernel
def leaf769 : CountRange 6299648 6307840 432048 432589 := by
  apply makeRange (bytes:=1024) (mask:=bits769) (tab:=tab769) _ tabs769 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6299648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw769
def bits770 : ℕ := eval% primeBits 8192 6307840 sieveRows flagsBase
def tab770 : ℕ := eval% bytePrefixes bits770 0 1024
theorem raw770 : primeBits 8192 6307840 sieveRows flagsBase=bits770 := by decide +kernel
theorem tabs770 : tab770=bytePrefixes bits770 0 1024 := by decide +kernel
def leaf770 : CountRange 6307840 6316032 432589 433098 := by
  apply makeRange (bytes:=1024) (mask:=bits770) (tab:=tab770) _ tabs770 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6307840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw770
def bits771 : ℕ := eval% primeBits 8192 6316032 sieveRows flagsBase
def tab771 : ℕ := eval% bytePrefixes bits771 0 1024
theorem raw771 : primeBits 8192 6316032 sieveRows flagsBase=bits771 := by decide +kernel
theorem tabs771 : tab771=bytePrefixes bits771 0 1024 := by decide +kernel
def leaf771 : CountRange 6316032 6324224 433098 433628 := by
  apply makeRange (bytes:=1024) (mask:=bits771) (tab:=tab771) _ tabs771 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6316032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw771
def bits772 : ℕ := eval% primeBits 8192 6324224 sieveRows flagsBase
def tab772 : ℕ := eval% bytePrefixes bits772 0 1024
theorem raw772 : primeBits 8192 6324224 sieveRows flagsBase=bits772 := by decide +kernel
theorem tabs772 : tab772=bytePrefixes bits772 0 1024 := by decide +kernel
def leaf772 : CountRange 6324224 6332416 433628 434164 := by
  apply makeRange (bytes:=1024) (mask:=bits772) (tab:=tab772) _ tabs772 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6324224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw772
def bits773 : ℕ := eval% primeBits 8192 6332416 sieveRows flagsBase
def tab773 : ℕ := eval% bytePrefixes bits773 0 1024
theorem raw773 : primeBits 8192 6332416 sieveRows flagsBase=bits773 := by decide +kernel
theorem tabs773 : tab773=bytePrefixes bits773 0 1024 := by decide +kernel
def leaf773 : CountRange 6332416 6340608 434164 434669 := by
  apply makeRange (bytes:=1024) (mask:=bits773) (tab:=tab773) _ tabs773 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6332416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw773
def bits774 : ℕ := eval% primeBits 8192 6340608 sieveRows flagsBase
def tab774 : ℕ := eval% bytePrefixes bits774 0 1024
theorem raw774 : primeBits 8192 6340608 sieveRows flagsBase=bits774 := by decide +kernel
theorem tabs774 : tab774=bytePrefixes bits774 0 1024 := by decide +kernel
def leaf774 : CountRange 6340608 6348800 434669 435183 := by
  apply makeRange (bytes:=1024) (mask:=bits774) (tab:=tab774) _ tabs774 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6340608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw774
def bits775 : ℕ := eval% primeBits 8192 6348800 sieveRows flagsBase
def tab775 : ℕ := eval% bytePrefixes bits775 0 1024
theorem raw775 : primeBits 8192 6348800 sieveRows flagsBase=bits775 := by decide +kernel
theorem tabs775 : tab775=bytePrefixes bits775 0 1024 := by decide +kernel
def leaf775 : CountRange 6348800 6356992 435183 435711 := by
  apply makeRange (bytes:=1024) (mask:=bits775) (tab:=tab775) _ tabs775 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6348800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw775
def bits776 : ℕ := eval% primeBits 8192 6356992 sieveRows flagsBase
def tab776 : ℕ := eval% bytePrefixes bits776 0 1024
theorem raw776 : primeBits 8192 6356992 sieveRows flagsBase=bits776 := by decide +kernel
theorem tabs776 : tab776=bytePrefixes bits776 0 1024 := by decide +kernel
def leaf776 : CountRange 6356992 6365184 435711 436224 := by
  apply makeRange (bytes:=1024) (mask:=bits776) (tab:=tab776) _ tabs776 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6356992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw776
def bits777 : ℕ := eval% primeBits 8192 6365184 sieveRows flagsBase
def tab777 : ℕ := eval% bytePrefixes bits777 0 1024
theorem raw777 : primeBits 8192 6365184 sieveRows flagsBase=bits777 := by decide +kernel
theorem tabs777 : tab777=bytePrefixes bits777 0 1024 := by decide +kernel
def leaf777 : CountRange 6365184 6373376 436224 436730 := by
  apply makeRange (bytes:=1024) (mask:=bits777) (tab:=tab777) _ tabs777 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6365184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw777
def bits778 : ℕ := eval% primeBits 8192 6373376 sieveRows flagsBase
def tab778 : ℕ := eval% bytePrefixes bits778 0 1024
theorem raw778 : primeBits 8192 6373376 sieveRows flagsBase=bits778 := by decide +kernel
theorem tabs778 : tab778=bytePrefixes bits778 0 1024 := by decide +kernel
def leaf778 : CountRange 6373376 6381568 436730 437239 := by
  apply makeRange (bytes:=1024) (mask:=bits778) (tab:=tab778) _ tabs778 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6373376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw778
def bits779 : ℕ := eval% primeBits 8192 6381568 sieveRows flagsBase
def tab779 : ℕ := eval% bytePrefixes bits779 0 1024
theorem raw779 : primeBits 8192 6381568 sieveRows flagsBase=bits779 := by decide +kernel
theorem tabs779 : tab779=bytePrefixes bits779 0 1024 := by decide +kernel
def leaf779 : CountRange 6381568 6389760 437239 437744 := by
  apply makeRange (bytes:=1024) (mask:=bits779) (tab:=tab779) _ tabs779 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6381568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw779
def bits780 : ℕ := eval% primeBits 8192 6389760 sieveRows flagsBase
def tab780 : ℕ := eval% bytePrefixes bits780 0 1024
theorem raw780 : primeBits 8192 6389760 sieveRows flagsBase=bits780 := by decide +kernel
theorem tabs780 : tab780=bytePrefixes bits780 0 1024 := by decide +kernel
def leaf780 : CountRange 6389760 6397952 437744 438270 := by
  apply makeRange (bytes:=1024) (mask:=bits780) (tab:=tab780) _ tabs780 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6389760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw780
def bits781 : ℕ := eval% primeBits 8192 6397952 sieveRows flagsBase
def tab781 : ℕ := eval% bytePrefixes bits781 0 1024
theorem raw781 : primeBits 8192 6397952 sieveRows flagsBase=bits781 := by decide +kernel
theorem tabs781 : tab781=bytePrefixes bits781 0 1024 := by decide +kernel
def leaf781 : CountRange 6397952 6406144 438270 438800 := by
  apply makeRange (bytes:=1024) (mask:=bits781) (tab:=tab781) _ tabs781 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6397952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw781
def bits782 : ℕ := eval% primeBits 8192 6406144 sieveRows flagsBase
def tab782 : ℕ := eval% bytePrefixes bits782 0 1024
theorem raw782 : primeBits 8192 6406144 sieveRows flagsBase=bits782 := by decide +kernel
theorem tabs782 : tab782=bytePrefixes bits782 0 1024 := by decide +kernel
def leaf782 : CountRange 6406144 6414336 438800 439307 := by
  apply makeRange (bytes:=1024) (mask:=bits782) (tab:=tab782) _ tabs782 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6406144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw782
def bits783 : ℕ := eval% primeBits 8192 6414336 sieveRows flagsBase
def tab783 : ℕ := eval% bytePrefixes bits783 0 1024
theorem raw783 : primeBits 8192 6414336 sieveRows flagsBase=bits783 := by decide +kernel
theorem tabs783 : tab783=bytePrefixes bits783 0 1024 := by decide +kernel
def leaf783 : CountRange 6414336 6422528 439307 439839 := by
  apply makeRange (bytes:=1024) (mask:=bits783) (tab:=tab783) _ tabs783 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6414336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw783
def bits784 : ℕ := eval% primeBits 8192 6422528 sieveRows flagsBase
def tab784 : ℕ := eval% bytePrefixes bits784 0 1024
theorem raw784 : primeBits 8192 6422528 sieveRows flagsBase=bits784 := by decide +kernel
theorem tabs784 : tab784=bytePrefixes bits784 0 1024 := by decide +kernel
def leaf784 : CountRange 6422528 6430720 439839 440362 := by
  apply makeRange (bytes:=1024) (mask:=bits784) (tab:=tab784) _ tabs784 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6422528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw784
def bits785 : ℕ := eval% primeBits 8192 6430720 sieveRows flagsBase
def tab785 : ℕ := eval% bytePrefixes bits785 0 1024
theorem raw785 : primeBits 8192 6430720 sieveRows flagsBase=bits785 := by decide +kernel
theorem tabs785 : tab785=bytePrefixes bits785 0 1024 := by decide +kernel
def leaf785 : CountRange 6430720 6438912 440362 440862 := by
  apply makeRange (bytes:=1024) (mask:=bits785) (tab:=tab785) _ tabs785 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6430720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw785
def bits786 : ℕ := eval% primeBits 8192 6438912 sieveRows flagsBase
def tab786 : ℕ := eval% bytePrefixes bits786 0 1024
theorem raw786 : primeBits 8192 6438912 sieveRows flagsBase=bits786 := by decide +kernel
theorem tabs786 : tab786=bytePrefixes bits786 0 1024 := by decide +kernel
def leaf786 : CountRange 6438912 6447104 440862 441383 := by
  apply makeRange (bytes:=1024) (mask:=bits786) (tab:=tab786) _ tabs786 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6438912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw786
def bits787 : ℕ := eval% primeBits 8192 6447104 sieveRows flagsBase
def tab787 : ℕ := eval% bytePrefixes bits787 0 1024
theorem raw787 : primeBits 8192 6447104 sieveRows flagsBase=bits787 := by decide +kernel
theorem tabs787 : tab787=bytePrefixes bits787 0 1024 := by decide +kernel
def leaf787 : CountRange 6447104 6455296 441383 441921 := by
  apply makeRange (bytes:=1024) (mask:=bits787) (tab:=tab787) _ tabs787 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6447104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw787
def bits788 : ℕ := eval% primeBits 8192 6455296 sieveRows flagsBase
def tab788 : ℕ := eval% bytePrefixes bits788 0 1024
theorem raw788 : primeBits 8192 6455296 sieveRows flagsBase=bits788 := by decide +kernel
theorem tabs788 : tab788=bytePrefixes bits788 0 1024 := by decide +kernel
def leaf788 : CountRange 6455296 6463488 441921 442434 := by
  apply makeRange (bytes:=1024) (mask:=bits788) (tab:=tab788) _ tabs788 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6455296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw788
def bits789 : ℕ := eval% primeBits 8192 6463488 sieveRows flagsBase
def tab789 : ℕ := eval% bytePrefixes bits789 0 1024
theorem raw789 : primeBits 8192 6463488 sieveRows flagsBase=bits789 := by decide +kernel
theorem tabs789 : tab789=bytePrefixes bits789 0 1024 := by decide +kernel
def leaf789 : CountRange 6463488 6471680 442434 442963 := by
  apply makeRange (bytes:=1024) (mask:=bits789) (tab:=tab789) _ tabs789 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6463488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw789
def bits790 : ℕ := eval% primeBits 8192 6471680 sieveRows flagsBase
def tab790 : ℕ := eval% bytePrefixes bits790 0 1024
theorem raw790 : primeBits 8192 6471680 sieveRows flagsBase=bits790 := by decide +kernel
theorem tabs790 : tab790=bytePrefixes bits790 0 1024 := by decide +kernel
def leaf790 : CountRange 6471680 6479872 442963 443471 := by
  apply makeRange (bytes:=1024) (mask:=bits790) (tab:=tab790) _ tabs790 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6471680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw790
def bits791 : ℕ := eval% primeBits 8192 6479872 sieveRows flagsBase
def tab791 : ℕ := eval% bytePrefixes bits791 0 1024
theorem raw791 : primeBits 8192 6479872 sieveRows flagsBase=bits791 := by decide +kernel
theorem tabs791 : tab791=bytePrefixes bits791 0 1024 := by decide +kernel
def leaf791 : CountRange 6479872 6488064 443471 443987 := by
  apply makeRange (bytes:=1024) (mask:=bits791) (tab:=tab791) _ tabs791 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6479872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw791
def bits792 : ℕ := eval% primeBits 8192 6488064 sieveRows flagsBase
def tab792 : ℕ := eval% bytePrefixes bits792 0 1024
theorem raw792 : primeBits 8192 6488064 sieveRows flagsBase=bits792 := by decide +kernel
theorem tabs792 : tab792=bytePrefixes bits792 0 1024 := by decide +kernel
def leaf792 : CountRange 6488064 6496256 443987 444514 := by
  apply makeRange (bytes:=1024) (mask:=bits792) (tab:=tab792) _ tabs792 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6488064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw792
def bits793 : ℕ := eval% primeBits 8192 6496256 sieveRows flagsBase
def tab793 : ℕ := eval% bytePrefixes bits793 0 1024
theorem raw793 : primeBits 8192 6496256 sieveRows flagsBase=bits793 := by decide +kernel
theorem tabs793 : tab793=bytePrefixes bits793 0 1024 := by decide +kernel
def leaf793 : CountRange 6496256 6504448 444514 445061 := by
  apply makeRange (bytes:=1024) (mask:=bits793) (tab:=tab793) _ tabs793 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6496256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw793
def bits794 : ℕ := eval% primeBits 8192 6504448 sieveRows flagsBase
def tab794 : ℕ := eval% bytePrefixes bits794 0 1024
theorem raw794 : primeBits 8192 6504448 sieveRows flagsBase=bits794 := by decide +kernel
theorem tabs794 : tab794=bytePrefixes bits794 0 1024 := by decide +kernel
def leaf794 : CountRange 6504448 6512640 445061 445578 := by
  apply makeRange (bytes:=1024) (mask:=bits794) (tab:=tab794) _ tabs794 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6504448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw794
def bits795 : ℕ := eval% primeBits 8192 6512640 sieveRows flagsBase
def tab795 : ℕ := eval% bytePrefixes bits795 0 1024
theorem raw795 : primeBits 8192 6512640 sieveRows flagsBase=bits795 := by decide +kernel
theorem tabs795 : tab795=bytePrefixes bits795 0 1024 := by decide +kernel
def leaf795 : CountRange 6512640 6520832 445578 446095 := by
  apply makeRange (bytes:=1024) (mask:=bits795) (tab:=tab795) _ tabs795 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6512640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw795
def bits796 : ℕ := eval% primeBits 8192 6520832 sieveRows flagsBase
def tab796 : ℕ := eval% bytePrefixes bits796 0 1024
theorem raw796 : primeBits 8192 6520832 sieveRows flagsBase=bits796 := by decide +kernel
theorem tabs796 : tab796=bytePrefixes bits796 0 1024 := by decide +kernel
def leaf796 : CountRange 6520832 6529024 446095 446616 := by
  apply makeRange (bytes:=1024) (mask:=bits796) (tab:=tab796) _ tabs796 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6520832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw796
def bits797 : ℕ := eval% primeBits 8192 6529024 sieveRows flagsBase
def tab797 : ℕ := eval% bytePrefixes bits797 0 1024
theorem raw797 : primeBits 8192 6529024 sieveRows flagsBase=bits797 := by decide +kernel
theorem tabs797 : tab797=bytePrefixes bits797 0 1024 := by decide +kernel
def leaf797 : CountRange 6529024 6537216 446616 447139 := by
  apply makeRange (bytes:=1024) (mask:=bits797) (tab:=tab797) _ tabs797 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6529024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw797
def bits798 : ℕ := eval% primeBits 8192 6537216 sieveRows flagsBase
def tab798 : ℕ := eval% bytePrefixes bits798 0 1024
theorem raw798 : primeBits 8192 6537216 sieveRows flagsBase=bits798 := by decide +kernel
theorem tabs798 : tab798=bytePrefixes bits798 0 1024 := by decide +kernel
def leaf798 : CountRange 6537216 6545408 447139 447654 := by
  apply makeRange (bytes:=1024) (mask:=bits798) (tab:=tab798) _ tabs798 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6537216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw798
def bits799 : ℕ := eval% primeBits 8192 6545408 sieveRows flagsBase
def tab799 : ℕ := eval% bytePrefixes bits799 0 1024
theorem raw799 : primeBits 8192 6545408 sieveRows flagsBase=bits799 := by decide +kernel
theorem tabs799 : tab799=bytePrefixes bits799 0 1024 := by decide +kernel
def leaf799 : CountRange 6545408 6553600 447654 448182 := by
  apply makeRange (bytes:=1024) (mask:=bits799) (tab:=tab799) _ tabs799 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6545408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw799
def group24 : CountRange 6291456 6553600 431502 448182 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf768 leaf769) (joinRange leaf770 leaf771)) (joinRange (joinRange leaf772 leaf773) (joinRange leaf774 leaf775))) (joinRange (joinRange (joinRange leaf776 leaf777) (joinRange leaf778 leaf779)) (joinRange (joinRange leaf780 leaf781) (joinRange leaf782 leaf783)))) (joinRange (joinRange (joinRange (joinRange leaf784 leaf785) (joinRange leaf786 leaf787)) (joinRange (joinRange leaf788 leaf789) (joinRange leaf790 leaf791))) (joinRange (joinRange (joinRange leaf792 leaf793) (joinRange leaf794 leaf795)) (joinRange (joinRange leaf796 leaf797) (joinRange leaf798 leaf799)))))
end FiroozCount.R11
