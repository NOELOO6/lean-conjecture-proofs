import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits800 : ℕ := eval% primeBits 8192 6553600 sieveRows flagsBase
def tab800 : ℕ := eval% bytePrefixes bits800 0 1024
theorem raw800 : primeBits 8192 6553600 sieveRows flagsBase=bits800 := by decide +kernel
theorem tabs800 : tab800=bytePrefixes bits800 0 1024 := by decide +kernel
def leaf800 : CountRange 6553600 6561792 448182 448721 := by
  apply makeRange (bytes:=1024) (mask:=bits800) (tab:=tab800) _ tabs800 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6553600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw800
def bits801 : ℕ := eval% primeBits 8192 6561792 sieveRows flagsBase
def tab801 : ℕ := eval% bytePrefixes bits801 0 1024
theorem raw801 : primeBits 8192 6561792 sieveRows flagsBase=bits801 := by decide +kernel
theorem tabs801 : tab801=bytePrefixes bits801 0 1024 := by decide +kernel
def leaf801 : CountRange 6561792 6569984 448721 449226 := by
  apply makeRange (bytes:=1024) (mask:=bits801) (tab:=tab801) _ tabs801 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6561792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw801
def bits802 : ℕ := eval% primeBits 8192 6569984 sieveRows flagsBase
def tab802 : ℕ := eval% bytePrefixes bits802 0 1024
theorem raw802 : primeBits 8192 6569984 sieveRows flagsBase=bits802 := by decide +kernel
theorem tabs802 : tab802=bytePrefixes bits802 0 1024 := by decide +kernel
def leaf802 : CountRange 6569984 6578176 449226 449756 := by
  apply makeRange (bytes:=1024) (mask:=bits802) (tab:=tab802) _ tabs802 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6569984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw802
def bits803 : ℕ := eval% primeBits 8192 6578176 sieveRows flagsBase
def tab803 : ℕ := eval% bytePrefixes bits803 0 1024
theorem raw803 : primeBits 8192 6578176 sieveRows flagsBase=bits803 := by decide +kernel
theorem tabs803 : tab803=bytePrefixes bits803 0 1024 := by decide +kernel
def leaf803 : CountRange 6578176 6586368 449756 450297 := by
  apply makeRange (bytes:=1024) (mask:=bits803) (tab:=tab803) _ tabs803 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6578176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw803
def bits804 : ℕ := eval% primeBits 8192 6586368 sieveRows flagsBase
def tab804 : ℕ := eval% bytePrefixes bits804 0 1024
theorem raw804 : primeBits 8192 6586368 sieveRows flagsBase=bits804 := by decide +kernel
theorem tabs804 : tab804=bytePrefixes bits804 0 1024 := by decide +kernel
def leaf804 : CountRange 6586368 6594560 450297 450816 := by
  apply makeRange (bytes:=1024) (mask:=bits804) (tab:=tab804) _ tabs804 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6586368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw804
def bits805 : ℕ := eval% primeBits 8192 6594560 sieveRows flagsBase
def tab805 : ℕ := eval% bytePrefixes bits805 0 1024
theorem raw805 : primeBits 8192 6594560 sieveRows flagsBase=bits805 := by decide +kernel
theorem tabs805 : tab805=bytePrefixes bits805 0 1024 := by decide +kernel
def leaf805 : CountRange 6594560 6602752 450816 451338 := by
  apply makeRange (bytes:=1024) (mask:=bits805) (tab:=tab805) _ tabs805 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6594560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw805
def bits806 : ℕ := eval% primeBits 8192 6602752 sieveRows flagsBase
def tab806 : ℕ := eval% bytePrefixes bits806 0 1024
theorem raw806 : primeBits 8192 6602752 sieveRows flagsBase=bits806 := by decide +kernel
theorem tabs806 : tab806=bytePrefixes bits806 0 1024 := by decide +kernel
def leaf806 : CountRange 6602752 6610944 451338 451869 := by
  apply makeRange (bytes:=1024) (mask:=bits806) (tab:=tab806) _ tabs806 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6602752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw806
def bits807 : ℕ := eval% primeBits 8192 6610944 sieveRows flagsBase
def tab807 : ℕ := eval% bytePrefixes bits807 0 1024
theorem raw807 : primeBits 8192 6610944 sieveRows flagsBase=bits807 := by decide +kernel
theorem tabs807 : tab807=bytePrefixes bits807 0 1024 := by decide +kernel
def leaf807 : CountRange 6610944 6619136 451869 452412 := by
  apply makeRange (bytes:=1024) (mask:=bits807) (tab:=tab807) _ tabs807 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6610944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw807
def bits808 : ℕ := eval% primeBits 8192 6619136 sieveRows flagsBase
def tab808 : ℕ := eval% bytePrefixes bits808 0 1024
theorem raw808 : primeBits 8192 6619136 sieveRows flagsBase=bits808 := by decide +kernel
theorem tabs808 : tab808=bytePrefixes bits808 0 1024 := by decide +kernel
def leaf808 : CountRange 6619136 6627328 452412 452906 := by
  apply makeRange (bytes:=1024) (mask:=bits808) (tab:=tab808) _ tabs808 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6619136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw808
def bits809 : ℕ := eval% primeBits 8192 6627328 sieveRows flagsBase
def tab809 : ℕ := eval% bytePrefixes bits809 0 1024
theorem raw809 : primeBits 8192 6627328 sieveRows flagsBase=bits809 := by decide +kernel
theorem tabs809 : tab809=bytePrefixes bits809 0 1024 := by decide +kernel
def leaf809 : CountRange 6627328 6635520 452906 453415 := by
  apply makeRange (bytes:=1024) (mask:=bits809) (tab:=tab809) _ tabs809 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6627328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw809
def bits810 : ℕ := eval% primeBits 8192 6635520 sieveRows flagsBase
def tab810 : ℕ := eval% bytePrefixes bits810 0 1024
theorem raw810 : primeBits 8192 6635520 sieveRows flagsBase=bits810 := by decide +kernel
theorem tabs810 : tab810=bytePrefixes bits810 0 1024 := by decide +kernel
def leaf810 : CountRange 6635520 6643712 453415 453943 := by
  apply makeRange (bytes:=1024) (mask:=bits810) (tab:=tab810) _ tabs810 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6635520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw810
def bits811 : ℕ := eval% primeBits 8192 6643712 sieveRows flagsBase
def tab811 : ℕ := eval% bytePrefixes bits811 0 1024
theorem raw811 : primeBits 8192 6643712 sieveRows flagsBase=bits811 := by decide +kernel
theorem tabs811 : tab811=bytePrefixes bits811 0 1024 := by decide +kernel
def leaf811 : CountRange 6643712 6651904 453943 454451 := by
  apply makeRange (bytes:=1024) (mask:=bits811) (tab:=tab811) _ tabs811 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6643712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw811
def bits812 : ℕ := eval% primeBits 8192 6651904 sieveRows flagsBase
def tab812 : ℕ := eval% bytePrefixes bits812 0 1024
theorem raw812 : primeBits 8192 6651904 sieveRows flagsBase=bits812 := by decide +kernel
theorem tabs812 : tab812=bytePrefixes bits812 0 1024 := by decide +kernel
def leaf812 : CountRange 6651904 6660096 454451 454955 := by
  apply makeRange (bytes:=1024) (mask:=bits812) (tab:=tab812) _ tabs812 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6651904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw812
def bits813 : ℕ := eval% primeBits 8192 6660096 sieveRows flagsBase
def tab813 : ℕ := eval% bytePrefixes bits813 0 1024
theorem raw813 : primeBits 8192 6660096 sieveRows flagsBase=bits813 := by decide +kernel
theorem tabs813 : tab813=bytePrefixes bits813 0 1024 := by decide +kernel
def leaf813 : CountRange 6660096 6668288 454955 455486 := by
  apply makeRange (bytes:=1024) (mask:=bits813) (tab:=tab813) _ tabs813 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6660096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw813
def bits814 : ℕ := eval% primeBits 8192 6668288 sieveRows flagsBase
def tab814 : ℕ := eval% bytePrefixes bits814 0 1024
theorem raw814 : primeBits 8192 6668288 sieveRows flagsBase=bits814 := by decide +kernel
theorem tabs814 : tab814=bytePrefixes bits814 0 1024 := by decide +kernel
def leaf814 : CountRange 6668288 6676480 455486 456009 := by
  apply makeRange (bytes:=1024) (mask:=bits814) (tab:=tab814) _ tabs814 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6668288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw814
def bits815 : ℕ := eval% primeBits 8192 6676480 sieveRows flagsBase
def tab815 : ℕ := eval% bytePrefixes bits815 0 1024
theorem raw815 : primeBits 8192 6676480 sieveRows flagsBase=bits815 := by decide +kernel
theorem tabs815 : tab815=bytePrefixes bits815 0 1024 := by decide +kernel
def leaf815 : CountRange 6676480 6684672 456009 456517 := by
  apply makeRange (bytes:=1024) (mask:=bits815) (tab:=tab815) _ tabs815 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6676480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw815
def bits816 : ℕ := eval% primeBits 8192 6684672 sieveRows flagsBase
def tab816 : ℕ := eval% bytePrefixes bits816 0 1024
theorem raw816 : primeBits 8192 6684672 sieveRows flagsBase=bits816 := by decide +kernel
theorem tabs816 : tab816=bytePrefixes bits816 0 1024 := by decide +kernel
def leaf816 : CountRange 6684672 6692864 456517 457041 := by
  apply makeRange (bytes:=1024) (mask:=bits816) (tab:=tab816) _ tabs816 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6684672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw816
def bits817 : ℕ := eval% primeBits 8192 6692864 sieveRows flagsBase
def tab817 : ℕ := eval% bytePrefixes bits817 0 1024
theorem raw817 : primeBits 8192 6692864 sieveRows flagsBase=bits817 := by decide +kernel
theorem tabs817 : tab817=bytePrefixes bits817 0 1024 := by decide +kernel
def leaf817 : CountRange 6692864 6701056 457041 457564 := by
  apply makeRange (bytes:=1024) (mask:=bits817) (tab:=tab817) _ tabs817 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6692864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw817
def bits818 : ℕ := eval% primeBits 8192 6701056 sieveRows flagsBase
def tab818 : ℕ := eval% bytePrefixes bits818 0 1024
theorem raw818 : primeBits 8192 6701056 sieveRows flagsBase=bits818 := by decide +kernel
theorem tabs818 : tab818=bytePrefixes bits818 0 1024 := by decide +kernel
def leaf818 : CountRange 6701056 6709248 457564 458102 := by
  apply makeRange (bytes:=1024) (mask:=bits818) (tab:=tab818) _ tabs818 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6701056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw818
def bits819 : ℕ := eval% primeBits 8192 6709248 sieveRows flagsBase
def tab819 : ℕ := eval% bytePrefixes bits819 0 1024
theorem raw819 : primeBits 8192 6709248 sieveRows flagsBase=bits819 := by decide +kernel
theorem tabs819 : tab819=bytePrefixes bits819 0 1024 := by decide +kernel
def leaf819 : CountRange 6709248 6717440 458102 458636 := by
  apply makeRange (bytes:=1024) (mask:=bits819) (tab:=tab819) _ tabs819 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6709248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw819
def bits820 : ℕ := eval% primeBits 8192 6717440 sieveRows flagsBase
def tab820 : ℕ := eval% bytePrefixes bits820 0 1024
theorem raw820 : primeBits 8192 6717440 sieveRows flagsBase=bits820 := by decide +kernel
theorem tabs820 : tab820=bytePrefixes bits820 0 1024 := by decide +kernel
def leaf820 : CountRange 6717440 6725632 458636 459166 := by
  apply makeRange (bytes:=1024) (mask:=bits820) (tab:=tab820) _ tabs820 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6717440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw820
def bits821 : ℕ := eval% primeBits 8192 6725632 sieveRows flagsBase
def tab821 : ℕ := eval% bytePrefixes bits821 0 1024
theorem raw821 : primeBits 8192 6725632 sieveRows flagsBase=bits821 := by decide +kernel
theorem tabs821 : tab821=bytePrefixes bits821 0 1024 := by decide +kernel
def leaf821 : CountRange 6725632 6733824 459166 459679 := by
  apply makeRange (bytes:=1024) (mask:=bits821) (tab:=tab821) _ tabs821 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6725632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw821
def bits822 : ℕ := eval% primeBits 8192 6733824 sieveRows flagsBase
def tab822 : ℕ := eval% bytePrefixes bits822 0 1024
theorem raw822 : primeBits 8192 6733824 sieveRows flagsBase=bits822 := by decide +kernel
theorem tabs822 : tab822=bytePrefixes bits822 0 1024 := by decide +kernel
def leaf822 : CountRange 6733824 6742016 459679 460196 := by
  apply makeRange (bytes:=1024) (mask:=bits822) (tab:=tab822) _ tabs822 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6733824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw822
def bits823 : ℕ := eval% primeBits 8192 6742016 sieveRows flagsBase
def tab823 : ℕ := eval% bytePrefixes bits823 0 1024
theorem raw823 : primeBits 8192 6742016 sieveRows flagsBase=bits823 := by decide +kernel
theorem tabs823 : tab823=bytePrefixes bits823 0 1024 := by decide +kernel
def leaf823 : CountRange 6742016 6750208 460196 460717 := by
  apply makeRange (bytes:=1024) (mask:=bits823) (tab:=tab823) _ tabs823 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6742016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw823
def bits824 : ℕ := eval% primeBits 8192 6750208 sieveRows flagsBase
def tab824 : ℕ := eval% bytePrefixes bits824 0 1024
theorem raw824 : primeBits 8192 6750208 sieveRows flagsBase=bits824 := by decide +kernel
theorem tabs824 : tab824=bytePrefixes bits824 0 1024 := by decide +kernel
def leaf824 : CountRange 6750208 6758400 460717 461257 := by
  apply makeRange (bytes:=1024) (mask:=bits824) (tab:=tab824) _ tabs824 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6750208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw824
def bits825 : ℕ := eval% primeBits 8192 6758400 sieveRows flagsBase
def tab825 : ℕ := eval% bytePrefixes bits825 0 1024
theorem raw825 : primeBits 8192 6758400 sieveRows flagsBase=bits825 := by decide +kernel
theorem tabs825 : tab825=bytePrefixes bits825 0 1024 := by decide +kernel
def leaf825 : CountRange 6758400 6766592 461257 461774 := by
  apply makeRange (bytes:=1024) (mask:=bits825) (tab:=tab825) _ tabs825 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6758400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw825
def bits826 : ℕ := eval% primeBits 8192 6766592 sieveRows flagsBase
def tab826 : ℕ := eval% bytePrefixes bits826 0 1024
theorem raw826 : primeBits 8192 6766592 sieveRows flagsBase=bits826 := by decide +kernel
theorem tabs826 : tab826=bytePrefixes bits826 0 1024 := by decide +kernel
def leaf826 : CountRange 6766592 6774784 461774 462287 := by
  apply makeRange (bytes:=1024) (mask:=bits826) (tab:=tab826) _ tabs826 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6766592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw826
def bits827 : ℕ := eval% primeBits 8192 6774784 sieveRows flagsBase
def tab827 : ℕ := eval% bytePrefixes bits827 0 1024
theorem raw827 : primeBits 8192 6774784 sieveRows flagsBase=bits827 := by decide +kernel
theorem tabs827 : tab827=bytePrefixes bits827 0 1024 := by decide +kernel
def leaf827 : CountRange 6774784 6782976 462287 462805 := by
  apply makeRange (bytes:=1024) (mask:=bits827) (tab:=tab827) _ tabs827 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6774784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw827
def bits828 : ℕ := eval% primeBits 8192 6782976 sieveRows flagsBase
def tab828 : ℕ := eval% bytePrefixes bits828 0 1024
theorem raw828 : primeBits 8192 6782976 sieveRows flagsBase=bits828 := by decide +kernel
theorem tabs828 : tab828=bytePrefixes bits828 0 1024 := by decide +kernel
def leaf828 : CountRange 6782976 6791168 462805 463306 := by
  apply makeRange (bytes:=1024) (mask:=bits828) (tab:=tab828) _ tabs828 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6782976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw828
def bits829 : ℕ := eval% primeBits 8192 6791168 sieveRows flagsBase
def tab829 : ℕ := eval% bytePrefixes bits829 0 1024
theorem raw829 : primeBits 8192 6791168 sieveRows flagsBase=bits829 := by decide +kernel
theorem tabs829 : tab829=bytePrefixes bits829 0 1024 := by decide +kernel
def leaf829 : CountRange 6791168 6799360 463306 463830 := by
  apply makeRange (bytes:=1024) (mask:=bits829) (tab:=tab829) _ tabs829 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6791168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw829
def bits830 : ℕ := eval% primeBits 8192 6799360 sieveRows flagsBase
def tab830 : ℕ := eval% bytePrefixes bits830 0 1024
theorem raw830 : primeBits 8192 6799360 sieveRows flagsBase=bits830 := by decide +kernel
theorem tabs830 : tab830=bytePrefixes bits830 0 1024 := by decide +kernel
def leaf830 : CountRange 6799360 6807552 463830 464358 := by
  apply makeRange (bytes:=1024) (mask:=bits830) (tab:=tab830) _ tabs830 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6799360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw830
def bits831 : ℕ := eval% primeBits 8192 6807552 sieveRows flagsBase
def tab831 : ℕ := eval% bytePrefixes bits831 0 1024
theorem raw831 : primeBits 8192 6807552 sieveRows flagsBase=bits831 := by decide +kernel
theorem tabs831 : tab831=bytePrefixes bits831 0 1024 := by decide +kernel
def leaf831 : CountRange 6807552 6815744 464358 464881 := by
  apply makeRange (bytes:=1024) (mask:=bits831) (tab:=tab831) _ tabs831 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6807552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw831
def group25 : CountRange 6553600 6815744 448182 464881 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf800 leaf801) (joinRange leaf802 leaf803)) (joinRange (joinRange leaf804 leaf805) (joinRange leaf806 leaf807))) (joinRange (joinRange (joinRange leaf808 leaf809) (joinRange leaf810 leaf811)) (joinRange (joinRange leaf812 leaf813) (joinRange leaf814 leaf815)))) (joinRange (joinRange (joinRange (joinRange leaf816 leaf817) (joinRange leaf818 leaf819)) (joinRange (joinRange leaf820 leaf821) (joinRange leaf822 leaf823))) (joinRange (joinRange (joinRange leaf824 leaf825) (joinRange leaf826 leaf827)) (joinRange (joinRange leaf828 leaf829) (joinRange leaf830 leaf831)))))
end FiroozCount.R11
