import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits864 : ℕ := eval% primeBits 8192 7077888 sieveRows flagsBase
def tab864 : ℕ := eval% bytePrefixes bits864 0 1024
theorem raw864 : primeBits 8192 7077888 sieveRows flagsBase=bits864 := by decide +kernel
theorem tabs864 : tab864=bytePrefixes bits864 0 1024 := by decide +kernel
def leaf864 : CountRange 7077888 7086080 481615 482125 := by
  apply makeRange (bytes:=1024) (mask:=bits864) (tab:=tab864) _ tabs864 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7077888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw864
def bits865 : ℕ := eval% primeBits 8192 7086080 sieveRows flagsBase
def tab865 : ℕ := eval% bytePrefixes bits865 0 1024
theorem raw865 : primeBits 8192 7086080 sieveRows flagsBase=bits865 := by decide +kernel
theorem tabs865 : tab865=bytePrefixes bits865 0 1024 := by decide +kernel
def leaf865 : CountRange 7086080 7094272 482125 482659 := by
  apply makeRange (bytes:=1024) (mask:=bits865) (tab:=tab865) _ tabs865 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7086080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw865
def bits866 : ℕ := eval% primeBits 8192 7094272 sieveRows flagsBase
def tab866 : ℕ := eval% bytePrefixes bits866 0 1024
theorem raw866 : primeBits 8192 7094272 sieveRows flagsBase=bits866 := by decide +kernel
theorem tabs866 : tab866=bytePrefixes bits866 0 1024 := by decide +kernel
def leaf866 : CountRange 7094272 7102464 482659 483192 := by
  apply makeRange (bytes:=1024) (mask:=bits866) (tab:=tab866) _ tabs866 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7094272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw866
def bits867 : ℕ := eval% primeBits 8192 7102464 sieveRows flagsBase
def tab867 : ℕ := eval% bytePrefixes bits867 0 1024
theorem raw867 : primeBits 8192 7102464 sieveRows flagsBase=bits867 := by decide +kernel
theorem tabs867 : tab867=bytePrefixes bits867 0 1024 := by decide +kernel
def leaf867 : CountRange 7102464 7110656 483192 483715 := by
  apply makeRange (bytes:=1024) (mask:=bits867) (tab:=tab867) _ tabs867 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7102464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw867
def bits868 : ℕ := eval% primeBits 8192 7110656 sieveRows flagsBase
def tab868 : ℕ := eval% bytePrefixes bits868 0 1024
theorem raw868 : primeBits 8192 7110656 sieveRows flagsBase=bits868 := by decide +kernel
theorem tabs868 : tab868=bytePrefixes bits868 0 1024 := by decide +kernel
def leaf868 : CountRange 7110656 7118848 483715 484222 := by
  apply makeRange (bytes:=1024) (mask:=bits868) (tab:=tab868) _ tabs868 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7110656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw868
def bits869 : ℕ := eval% primeBits 8192 7118848 sieveRows flagsBase
def tab869 : ℕ := eval% bytePrefixes bits869 0 1024
theorem raw869 : primeBits 8192 7118848 sieveRows flagsBase=bits869 := by decide +kernel
theorem tabs869 : tab869=bytePrefixes bits869 0 1024 := by decide +kernel
def leaf869 : CountRange 7118848 7127040 484222 484731 := by
  apply makeRange (bytes:=1024) (mask:=bits869) (tab:=tab869) _ tabs869 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7118848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw869
def bits870 : ℕ := eval% primeBits 8192 7127040 sieveRows flagsBase
def tab870 : ℕ := eval% bytePrefixes bits870 0 1024
theorem raw870 : primeBits 8192 7127040 sieveRows flagsBase=bits870 := by decide +kernel
theorem tabs870 : tab870=bytePrefixes bits870 0 1024 := by decide +kernel
def leaf870 : CountRange 7127040 7135232 484731 485227 := by
  apply makeRange (bytes:=1024) (mask:=bits870) (tab:=tab870) _ tabs870 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7127040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw870
def bits871 : ℕ := eval% primeBits 8192 7135232 sieveRows flagsBase
def tab871 : ℕ := eval% bytePrefixes bits871 0 1024
theorem raw871 : primeBits 8192 7135232 sieveRows flagsBase=bits871 := by decide +kernel
theorem tabs871 : tab871=bytePrefixes bits871 0 1024 := by decide +kernel
def leaf871 : CountRange 7135232 7143424 485227 485755 := by
  apply makeRange (bytes:=1024) (mask:=bits871) (tab:=tab871) _ tabs871 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7135232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw871
def bits872 : ℕ := eval% primeBits 8192 7143424 sieveRows flagsBase
def tab872 : ℕ := eval% bytePrefixes bits872 0 1024
theorem raw872 : primeBits 8192 7143424 sieveRows flagsBase=bits872 := by decide +kernel
theorem tabs872 : tab872=bytePrefixes bits872 0 1024 := by decide +kernel
def leaf872 : CountRange 7143424 7151616 485755 486268 := by
  apply makeRange (bytes:=1024) (mask:=bits872) (tab:=tab872) _ tabs872 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7143424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw872
def bits873 : ℕ := eval% primeBits 8192 7151616 sieveRows flagsBase
def tab873 : ℕ := eval% bytePrefixes bits873 0 1024
theorem raw873 : primeBits 8192 7151616 sieveRows flagsBase=bits873 := by decide +kernel
theorem tabs873 : tab873=bytePrefixes bits873 0 1024 := by decide +kernel
def leaf873 : CountRange 7151616 7159808 486268 486794 := by
  apply makeRange (bytes:=1024) (mask:=bits873) (tab:=tab873) _ tabs873 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7151616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw873
def bits874 : ℕ := eval% primeBits 8192 7159808 sieveRows flagsBase
def tab874 : ℕ := eval% bytePrefixes bits874 0 1024
theorem raw874 : primeBits 8192 7159808 sieveRows flagsBase=bits874 := by decide +kernel
theorem tabs874 : tab874=bytePrefixes bits874 0 1024 := by decide +kernel
def leaf874 : CountRange 7159808 7168000 486794 487304 := by
  apply makeRange (bytes:=1024) (mask:=bits874) (tab:=tab874) _ tabs874 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7159808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw874
def bits875 : ℕ := eval% primeBits 8192 7168000 sieveRows flagsBase
def tab875 : ℕ := eval% bytePrefixes bits875 0 1024
theorem raw875 : primeBits 8192 7168000 sieveRows flagsBase=bits875 := by decide +kernel
theorem tabs875 : tab875=bytePrefixes bits875 0 1024 := by decide +kernel
def leaf875 : CountRange 7168000 7176192 487304 487820 := by
  apply makeRange (bytes:=1024) (mask:=bits875) (tab:=tab875) _ tabs875 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7168000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw875
def bits876 : ℕ := eval% primeBits 8192 7176192 sieveRows flagsBase
def tab876 : ℕ := eval% bytePrefixes bits876 0 1024
theorem raw876 : primeBits 8192 7176192 sieveRows flagsBase=bits876 := by decide +kernel
theorem tabs876 : tab876=bytePrefixes bits876 0 1024 := by decide +kernel
def leaf876 : CountRange 7176192 7184384 487820 488325 := by
  apply makeRange (bytes:=1024) (mask:=bits876) (tab:=tab876) _ tabs876 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7176192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw876
def bits877 : ℕ := eval% primeBits 8192 7184384 sieveRows flagsBase
def tab877 : ℕ := eval% bytePrefixes bits877 0 1024
theorem raw877 : primeBits 8192 7184384 sieveRows flagsBase=bits877 := by decide +kernel
theorem tabs877 : tab877=bytePrefixes bits877 0 1024 := by decide +kernel
def leaf877 : CountRange 7184384 7192576 488325 488857 := by
  apply makeRange (bytes:=1024) (mask:=bits877) (tab:=tab877) _ tabs877 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7184384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw877
def bits878 : ℕ := eval% primeBits 8192 7192576 sieveRows flagsBase
def tab878 : ℕ := eval% bytePrefixes bits878 0 1024
theorem raw878 : primeBits 8192 7192576 sieveRows flagsBase=bits878 := by decide +kernel
theorem tabs878 : tab878=bytePrefixes bits878 0 1024 := by decide +kernel
def leaf878 : CountRange 7192576 7200768 488857 489376 := by
  apply makeRange (bytes:=1024) (mask:=bits878) (tab:=tab878) _ tabs878 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7192576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw878
def bits879 : ℕ := eval% primeBits 8192 7200768 sieveRows flagsBase
def tab879 : ℕ := eval% bytePrefixes bits879 0 1024
theorem raw879 : primeBits 8192 7200768 sieveRows flagsBase=bits879 := by decide +kernel
theorem tabs879 : tab879=bytePrefixes bits879 0 1024 := by decide +kernel
def leaf879 : CountRange 7200768 7208960 489376 489887 := by
  apply makeRange (bytes:=1024) (mask:=bits879) (tab:=tab879) _ tabs879 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7200768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw879
def bits880 : ℕ := eval% primeBits 8192 7208960 sieveRows flagsBase
def tab880 : ℕ := eval% bytePrefixes bits880 0 1024
theorem raw880 : primeBits 8192 7208960 sieveRows flagsBase=bits880 := by decide +kernel
theorem tabs880 : tab880=bytePrefixes bits880 0 1024 := by decide +kernel
def leaf880 : CountRange 7208960 7217152 489887 490407 := by
  apply makeRange (bytes:=1024) (mask:=bits880) (tab:=tab880) _ tabs880 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7208960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw880
def bits881 : ℕ := eval% primeBits 8192 7217152 sieveRows flagsBase
def tab881 : ℕ := eval% bytePrefixes bits881 0 1024
theorem raw881 : primeBits 8192 7217152 sieveRows flagsBase=bits881 := by decide +kernel
theorem tabs881 : tab881=bytePrefixes bits881 0 1024 := by decide +kernel
def leaf881 : CountRange 7217152 7225344 490407 490926 := by
  apply makeRange (bytes:=1024) (mask:=bits881) (tab:=tab881) _ tabs881 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7217152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw881
def bits882 : ℕ := eval% primeBits 8192 7225344 sieveRows flagsBase
def tab882 : ℕ := eval% bytePrefixes bits882 0 1024
theorem raw882 : primeBits 8192 7225344 sieveRows flagsBase=bits882 := by decide +kernel
theorem tabs882 : tab882=bytePrefixes bits882 0 1024 := by decide +kernel
def leaf882 : CountRange 7225344 7233536 490926 491433 := by
  apply makeRange (bytes:=1024) (mask:=bits882) (tab:=tab882) _ tabs882 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7225344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw882
def bits883 : ℕ := eval% primeBits 8192 7233536 sieveRows flagsBase
def tab883 : ℕ := eval% bytePrefixes bits883 0 1024
theorem raw883 : primeBits 8192 7233536 sieveRows flagsBase=bits883 := by decide +kernel
theorem tabs883 : tab883=bytePrefixes bits883 0 1024 := by decide +kernel
def leaf883 : CountRange 7233536 7241728 491433 491960 := by
  apply makeRange (bytes:=1024) (mask:=bits883) (tab:=tab883) _ tabs883 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7233536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw883
def bits884 : ℕ := eval% primeBits 8192 7241728 sieveRows flagsBase
def tab884 : ℕ := eval% bytePrefixes bits884 0 1024
theorem raw884 : primeBits 8192 7241728 sieveRows flagsBase=bits884 := by decide +kernel
theorem tabs884 : tab884=bytePrefixes bits884 0 1024 := by decide +kernel
def leaf884 : CountRange 7241728 7249920 491960 492488 := by
  apply makeRange (bytes:=1024) (mask:=bits884) (tab:=tab884) _ tabs884 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7241728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw884
def bits885 : ℕ := eval% primeBits 8192 7249920 sieveRows flagsBase
def tab885 : ℕ := eval% bytePrefixes bits885 0 1024
theorem raw885 : primeBits 8192 7249920 sieveRows flagsBase=bits885 := by decide +kernel
theorem tabs885 : tab885=bytePrefixes bits885 0 1024 := by decide +kernel
def leaf885 : CountRange 7249920 7258112 492488 493002 := by
  apply makeRange (bytes:=1024) (mask:=bits885) (tab:=tab885) _ tabs885 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7249920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw885
def bits886 : ℕ := eval% primeBits 8192 7258112 sieveRows flagsBase
def tab886 : ℕ := eval% bytePrefixes bits886 0 1024
theorem raw886 : primeBits 8192 7258112 sieveRows flagsBase=bits886 := by decide +kernel
theorem tabs886 : tab886=bytePrefixes bits886 0 1024 := by decide +kernel
def leaf886 : CountRange 7258112 7266304 493002 493529 := by
  apply makeRange (bytes:=1024) (mask:=bits886) (tab:=tab886) _ tabs886 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7258112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw886
def bits887 : ℕ := eval% primeBits 8192 7266304 sieveRows flagsBase
def tab887 : ℕ := eval% bytePrefixes bits887 0 1024
theorem raw887 : primeBits 8192 7266304 sieveRows flagsBase=bits887 := by decide +kernel
theorem tabs887 : tab887=bytePrefixes bits887 0 1024 := by decide +kernel
def leaf887 : CountRange 7266304 7274496 493529 494051 := by
  apply makeRange (bytes:=1024) (mask:=bits887) (tab:=tab887) _ tabs887 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7266304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw887
def bits888 : ℕ := eval% primeBits 8192 7274496 sieveRows flagsBase
def tab888 : ℕ := eval% bytePrefixes bits888 0 1024
theorem raw888 : primeBits 8192 7274496 sieveRows flagsBase=bits888 := by decide +kernel
theorem tabs888 : tab888=bytePrefixes bits888 0 1024 := by decide +kernel
def leaf888 : CountRange 7274496 7282688 494051 494564 := by
  apply makeRange (bytes:=1024) (mask:=bits888) (tab:=tab888) _ tabs888 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7274496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw888
def bits889 : ℕ := eval% primeBits 8192 7282688 sieveRows flagsBase
def tab889 : ℕ := eval% bytePrefixes bits889 0 1024
theorem raw889 : primeBits 8192 7282688 sieveRows flagsBase=bits889 := by decide +kernel
theorem tabs889 : tab889=bytePrefixes bits889 0 1024 := by decide +kernel
def leaf889 : CountRange 7282688 7290880 494564 495089 := by
  apply makeRange (bytes:=1024) (mask:=bits889) (tab:=tab889) _ tabs889 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7282688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw889
def bits890 : ℕ := eval% primeBits 8192 7290880 sieveRows flagsBase
def tab890 : ℕ := eval% bytePrefixes bits890 0 1024
theorem raw890 : primeBits 8192 7290880 sieveRows flagsBase=bits890 := by decide +kernel
theorem tabs890 : tab890=bytePrefixes bits890 0 1024 := by decide +kernel
def leaf890 : CountRange 7290880 7299072 495089 495613 := by
  apply makeRange (bytes:=1024) (mask:=bits890) (tab:=tab890) _ tabs890 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7290880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw890
def bits891 : ℕ := eval% primeBits 8192 7299072 sieveRows flagsBase
def tab891 : ℕ := eval% bytePrefixes bits891 0 1024
theorem raw891 : primeBits 8192 7299072 sieveRows flagsBase=bits891 := by decide +kernel
theorem tabs891 : tab891=bytePrefixes bits891 0 1024 := by decide +kernel
def leaf891 : CountRange 7299072 7307264 495613 496118 := by
  apply makeRange (bytes:=1024) (mask:=bits891) (tab:=tab891) _ tabs891 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7299072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw891
def bits892 : ℕ := eval% primeBits 8192 7307264 sieveRows flagsBase
def tab892 : ℕ := eval% bytePrefixes bits892 0 1024
theorem raw892 : primeBits 8192 7307264 sieveRows flagsBase=bits892 := by decide +kernel
theorem tabs892 : tab892=bytePrefixes bits892 0 1024 := by decide +kernel
def leaf892 : CountRange 7307264 7315456 496118 496623 := by
  apply makeRange (bytes:=1024) (mask:=bits892) (tab:=tab892) _ tabs892 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7307264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw892
def bits893 : ℕ := eval% primeBits 8192 7315456 sieveRows flagsBase
def tab893 : ℕ := eval% bytePrefixes bits893 0 1024
theorem raw893 : primeBits 8192 7315456 sieveRows flagsBase=bits893 := by decide +kernel
theorem tabs893 : tab893=bytePrefixes bits893 0 1024 := by decide +kernel
def leaf893 : CountRange 7315456 7323648 496623 497156 := by
  apply makeRange (bytes:=1024) (mask:=bits893) (tab:=tab893) _ tabs893 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7315456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw893
def bits894 : ℕ := eval% primeBits 8192 7323648 sieveRows flagsBase
def tab894 : ℕ := eval% bytePrefixes bits894 0 1024
theorem raw894 : primeBits 8192 7323648 sieveRows flagsBase=bits894 := by decide +kernel
theorem tabs894 : tab894=bytePrefixes bits894 0 1024 := by decide +kernel
def leaf894 : CountRange 7323648 7331840 497156 497674 := by
  apply makeRange (bytes:=1024) (mask:=bits894) (tab:=tab894) _ tabs894 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7323648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw894
def bits895 : ℕ := eval% primeBits 8192 7331840 sieveRows flagsBase
def tab895 : ℕ := eval% bytePrefixes bits895 0 1024
theorem raw895 : primeBits 8192 7331840 sieveRows flagsBase=bits895 := by decide +kernel
theorem tabs895 : tab895=bytePrefixes bits895 0 1024 := by decide +kernel
def leaf895 : CountRange 7331840 7340032 497674 498177 := by
  apply makeRange (bytes:=1024) (mask:=bits895) (tab:=tab895) _ tabs895 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7331840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw895
def group27 : CountRange 7077888 7340032 481615 498177 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf864 leaf865) (joinRange leaf866 leaf867)) (joinRange (joinRange leaf868 leaf869) (joinRange leaf870 leaf871))) (joinRange (joinRange (joinRange leaf872 leaf873) (joinRange leaf874 leaf875)) (joinRange (joinRange leaf876 leaf877) (joinRange leaf878 leaf879)))) (joinRange (joinRange (joinRange (joinRange leaf880 leaf881) (joinRange leaf882 leaf883)) (joinRange (joinRange leaf884 leaf885) (joinRange leaf886 leaf887))) (joinRange (joinRange (joinRange leaf888 leaf889) (joinRange leaf890 leaf891)) (joinRange (joinRange leaf892 leaf893) (joinRange leaf894 leaf895)))))
end FiroozCount.R11
