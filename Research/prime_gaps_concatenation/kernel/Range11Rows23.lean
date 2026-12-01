import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits736 : ℕ := eval% primeBits 8192 6029312 sieveRows flagsBase
def tab736 : ℕ := eval% bytePrefixes bits736 0 1024
theorem raw736 : primeBits 8192 6029312 sieveRows flagsBase=bits736 := by decide +kernel
theorem tabs736 : tab736=bytePrefixes bits736 0 1024 := by decide +kernel
def leaf736 : CountRange 6029312 6037504 414771 415251 := by
  apply makeRange (bytes:=1024) (mask:=bits736) (tab:=tab736) _ tabs736 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6029312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw736
def bits737 : ℕ := eval% primeBits 8192 6037504 sieveRows flagsBase
def tab737 : ℕ := eval% bytePrefixes bits737 0 1024
theorem raw737 : primeBits 8192 6037504 sieveRows flagsBase=bits737 := by decide +kernel
theorem tabs737 : tab737=bytePrefixes bits737 0 1024 := by decide +kernel
def leaf737 : CountRange 6037504 6045696 415251 415781 := by
  apply makeRange (bytes:=1024) (mask:=bits737) (tab:=tab737) _ tabs737 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6037504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw737
def bits738 : ℕ := eval% primeBits 8192 6045696 sieveRows flagsBase
def tab738 : ℕ := eval% bytePrefixes bits738 0 1024
theorem raw738 : primeBits 8192 6045696 sieveRows flagsBase=bits738 := by decide +kernel
theorem tabs738 : tab738=bytePrefixes bits738 0 1024 := by decide +kernel
def leaf738 : CountRange 6045696 6053888 415781 416304 := by
  apply makeRange (bytes:=1024) (mask:=bits738) (tab:=tab738) _ tabs738 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6045696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw738
def bits739 : ℕ := eval% primeBits 8192 6053888 sieveRows flagsBase
def tab739 : ℕ := eval% bytePrefixes bits739 0 1024
theorem raw739 : primeBits 8192 6053888 sieveRows flagsBase=bits739 := by decide +kernel
theorem tabs739 : tab739=bytePrefixes bits739 0 1024 := by decide +kernel
def leaf739 : CountRange 6053888 6062080 416304 416825 := by
  apply makeRange (bytes:=1024) (mask:=bits739) (tab:=tab739) _ tabs739 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6053888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw739
def bits740 : ℕ := eval% primeBits 8192 6062080 sieveRows flagsBase
def tab740 : ℕ := eval% bytePrefixes bits740 0 1024
theorem raw740 : primeBits 8192 6062080 sieveRows flagsBase=bits740 := by decide +kernel
theorem tabs740 : tab740=bytePrefixes bits740 0 1024 := by decide +kernel
def leaf740 : CountRange 6062080 6070272 416825 417339 := by
  apply makeRange (bytes:=1024) (mask:=bits740) (tab:=tab740) _ tabs740 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6062080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw740
def bits741 : ℕ := eval% primeBits 8192 6070272 sieveRows flagsBase
def tab741 : ℕ := eval% bytePrefixes bits741 0 1024
theorem raw741 : primeBits 8192 6070272 sieveRows flagsBase=bits741 := by decide +kernel
theorem tabs741 : tab741=bytePrefixes bits741 0 1024 := by decide +kernel
def leaf741 : CountRange 6070272 6078464 417339 417873 := by
  apply makeRange (bytes:=1024) (mask:=bits741) (tab:=tab741) _ tabs741 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6070272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw741
def bits742 : ℕ := eval% primeBits 8192 6078464 sieveRows flagsBase
def tab742 : ℕ := eval% bytePrefixes bits742 0 1024
theorem raw742 : primeBits 8192 6078464 sieveRows flagsBase=bits742 := by decide +kernel
theorem tabs742 : tab742=bytePrefixes bits742 0 1024 := by decide +kernel
def leaf742 : CountRange 6078464 6086656 417873 418370 := by
  apply makeRange (bytes:=1024) (mask:=bits742) (tab:=tab742) _ tabs742 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6078464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw742
def bits743 : ℕ := eval% primeBits 8192 6086656 sieveRows flagsBase
def tab743 : ℕ := eval% bytePrefixes bits743 0 1024
theorem raw743 : primeBits 8192 6086656 sieveRows flagsBase=bits743 := by decide +kernel
theorem tabs743 : tab743=bytePrefixes bits743 0 1024 := by decide +kernel
def leaf743 : CountRange 6086656 6094848 418370 418899 := by
  apply makeRange (bytes:=1024) (mask:=bits743) (tab:=tab743) _ tabs743 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6086656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw743
def bits744 : ℕ := eval% primeBits 8192 6094848 sieveRows flagsBase
def tab744 : ℕ := eval% bytePrefixes bits744 0 1024
theorem raw744 : primeBits 8192 6094848 sieveRows flagsBase=bits744 := by decide +kernel
theorem tabs744 : tab744=bytePrefixes bits744 0 1024 := by decide +kernel
def leaf744 : CountRange 6094848 6103040 418899 419450 := by
  apply makeRange (bytes:=1024) (mask:=bits744) (tab:=tab744) _ tabs744 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6094848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw744
def bits745 : ℕ := eval% primeBits 8192 6103040 sieveRows flagsBase
def tab745 : ℕ := eval% bytePrefixes bits745 0 1024
theorem raw745 : primeBits 8192 6103040 sieveRows flagsBase=bits745 := by decide +kernel
theorem tabs745 : tab745=bytePrefixes bits745 0 1024 := by decide +kernel
def leaf745 : CountRange 6103040 6111232 419450 419976 := by
  apply makeRange (bytes:=1024) (mask:=bits745) (tab:=tab745) _ tabs745 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6103040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw745
def bits746 : ℕ := eval% primeBits 8192 6111232 sieveRows flagsBase
def tab746 : ℕ := eval% bytePrefixes bits746 0 1024
theorem raw746 : primeBits 8192 6111232 sieveRows flagsBase=bits746 := by decide +kernel
theorem tabs746 : tab746=bytePrefixes bits746 0 1024 := by decide +kernel
def leaf746 : CountRange 6111232 6119424 419976 420501 := by
  apply makeRange (bytes:=1024) (mask:=bits746) (tab:=tab746) _ tabs746 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6111232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw746
def bits747 : ℕ := eval% primeBits 8192 6119424 sieveRows flagsBase
def tab747 : ℕ := eval% bytePrefixes bits747 0 1024
theorem raw747 : primeBits 8192 6119424 sieveRows flagsBase=bits747 := by decide +kernel
theorem tabs747 : tab747=bytePrefixes bits747 0 1024 := by decide +kernel
def leaf747 : CountRange 6119424 6127616 420501 421016 := by
  apply makeRange (bytes:=1024) (mask:=bits747) (tab:=tab747) _ tabs747 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6119424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw747
def bits748 : ℕ := eval% primeBits 8192 6127616 sieveRows flagsBase
def tab748 : ℕ := eval% bytePrefixes bits748 0 1024
theorem raw748 : primeBits 8192 6127616 sieveRows flagsBase=bits748 := by decide +kernel
theorem tabs748 : tab748=bytePrefixes bits748 0 1024 := by decide +kernel
def leaf748 : CountRange 6127616 6135808 421016 421536 := by
  apply makeRange (bytes:=1024) (mask:=bits748) (tab:=tab748) _ tabs748 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6127616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw748
def bits749 : ℕ := eval% primeBits 8192 6135808 sieveRows flagsBase
def tab749 : ℕ := eval% bytePrefixes bits749 0 1024
theorem raw749 : primeBits 8192 6135808 sieveRows flagsBase=bits749 := by decide +kernel
theorem tabs749 : tab749=bytePrefixes bits749 0 1024 := by decide +kernel
def leaf749 : CountRange 6135808 6144000 421536 422062 := by
  apply makeRange (bytes:=1024) (mask:=bits749) (tab:=tab749) _ tabs749 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6135808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw749
def bits750 : ℕ := eval% primeBits 8192 6144000 sieveRows flagsBase
def tab750 : ℕ := eval% bytePrefixes bits750 0 1024
theorem raw750 : primeBits 8192 6144000 sieveRows flagsBase=bits750 := by decide +kernel
theorem tabs750 : tab750=bytePrefixes bits750 0 1024 := by decide +kernel
def leaf750 : CountRange 6144000 6152192 422062 422592 := by
  apply makeRange (bytes:=1024) (mask:=bits750) (tab:=tab750) _ tabs750 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6144000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw750
def bits751 : ℕ := eval% primeBits 8192 6152192 sieveRows flagsBase
def tab751 : ℕ := eval% bytePrefixes bits751 0 1024
theorem raw751 : primeBits 8192 6152192 sieveRows flagsBase=bits751 := by decide +kernel
theorem tabs751 : tab751=bytePrefixes bits751 0 1024 := by decide +kernel
def leaf751 : CountRange 6152192 6160384 422592 423119 := by
  apply makeRange (bytes:=1024) (mask:=bits751) (tab:=tab751) _ tabs751 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6152192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw751
def bits752 : ℕ := eval% primeBits 8192 6160384 sieveRows flagsBase
def tab752 : ℕ := eval% bytePrefixes bits752 0 1024
theorem raw752 : primeBits 8192 6160384 sieveRows flagsBase=bits752 := by decide +kernel
theorem tabs752 : tab752=bytePrefixes bits752 0 1024 := by decide +kernel
def leaf752 : CountRange 6160384 6168576 423119 423652 := by
  apply makeRange (bytes:=1024) (mask:=bits752) (tab:=tab752) _ tabs752 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6160384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw752
def bits753 : ℕ := eval% primeBits 8192 6168576 sieveRows flagsBase
def tab753 : ℕ := eval% bytePrefixes bits753 0 1024
theorem raw753 : primeBits 8192 6168576 sieveRows flagsBase=bits753 := by decide +kernel
theorem tabs753 : tab753=bytePrefixes bits753 0 1024 := by decide +kernel
def leaf753 : CountRange 6168576 6176768 423652 424172 := by
  apply makeRange (bytes:=1024) (mask:=bits753) (tab:=tab753) _ tabs753 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6168576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw753
def bits754 : ℕ := eval% primeBits 8192 6176768 sieveRows flagsBase
def tab754 : ℕ := eval% bytePrefixes bits754 0 1024
theorem raw754 : primeBits 8192 6176768 sieveRows flagsBase=bits754 := by decide +kernel
theorem tabs754 : tab754=bytePrefixes bits754 0 1024 := by decide +kernel
def leaf754 : CountRange 6176768 6184960 424172 424680 := by
  apply makeRange (bytes:=1024) (mask:=bits754) (tab:=tab754) _ tabs754 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6176768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw754
def bits755 : ℕ := eval% primeBits 8192 6184960 sieveRows flagsBase
def tab755 : ℕ := eval% bytePrefixes bits755 0 1024
theorem raw755 : primeBits 8192 6184960 sieveRows flagsBase=bits755 := by decide +kernel
theorem tabs755 : tab755=bytePrefixes bits755 0 1024 := by decide +kernel
def leaf755 : CountRange 6184960 6193152 424680 425185 := by
  apply makeRange (bytes:=1024) (mask:=bits755) (tab:=tab755) _ tabs755 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6184960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw755
def bits756 : ℕ := eval% primeBits 8192 6193152 sieveRows flagsBase
def tab756 : ℕ := eval% bytePrefixes bits756 0 1024
theorem raw756 : primeBits 8192 6193152 sieveRows flagsBase=bits756 := by decide +kernel
theorem tabs756 : tab756=bytePrefixes bits756 0 1024 := by decide +kernel
def leaf756 : CountRange 6193152 6201344 425185 425733 := by
  apply makeRange (bytes:=1024) (mask:=bits756) (tab:=tab756) _ tabs756 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6193152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw756
def bits757 : ℕ := eval% primeBits 8192 6201344 sieveRows flagsBase
def tab757 : ℕ := eval% bytePrefixes bits757 0 1024
theorem raw757 : primeBits 8192 6201344 sieveRows flagsBase=bits757 := by decide +kernel
theorem tabs757 : tab757=bytePrefixes bits757 0 1024 := by decide +kernel
def leaf757 : CountRange 6201344 6209536 425733 426258 := by
  apply makeRange (bytes:=1024) (mask:=bits757) (tab:=tab757) _ tabs757 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6201344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw757
def bits758 : ℕ := eval% primeBits 8192 6209536 sieveRows flagsBase
def tab758 : ℕ := eval% bytePrefixes bits758 0 1024
theorem raw758 : primeBits 8192 6209536 sieveRows flagsBase=bits758 := by decide +kernel
theorem tabs758 : tab758=bytePrefixes bits758 0 1024 := by decide +kernel
def leaf758 : CountRange 6209536 6217728 426258 426761 := by
  apply makeRange (bytes:=1024) (mask:=bits758) (tab:=tab758) _ tabs758 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6209536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw758
def bits759 : ℕ := eval% primeBits 8192 6217728 sieveRows flagsBase
def tab759 : ℕ := eval% bytePrefixes bits759 0 1024
theorem raw759 : primeBits 8192 6217728 sieveRows flagsBase=bits759 := by decide +kernel
theorem tabs759 : tab759=bytePrefixes bits759 0 1024 := by decide +kernel
def leaf759 : CountRange 6217728 6225920 426761 427276 := by
  apply makeRange (bytes:=1024) (mask:=bits759) (tab:=tab759) _ tabs759 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6217728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw759
def bits760 : ℕ := eval% primeBits 8192 6225920 sieveRows flagsBase
def tab760 : ℕ := eval% bytePrefixes bits760 0 1024
theorem raw760 : primeBits 8192 6225920 sieveRows flagsBase=bits760 := by decide +kernel
theorem tabs760 : tab760=bytePrefixes bits760 0 1024 := by decide +kernel
def leaf760 : CountRange 6225920 6234112 427276 427808 := by
  apply makeRange (bytes:=1024) (mask:=bits760) (tab:=tab760) _ tabs760 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6225920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw760
def bits761 : ℕ := eval% primeBits 8192 6234112 sieveRows flagsBase
def tab761 : ℕ := eval% bytePrefixes bits761 0 1024
theorem raw761 : primeBits 8192 6234112 sieveRows flagsBase=bits761 := by decide +kernel
theorem tabs761 : tab761=bytePrefixes bits761 0 1024 := by decide +kernel
def leaf761 : CountRange 6234112 6242304 427808 428335 := by
  apply makeRange (bytes:=1024) (mask:=bits761) (tab:=tab761) _ tabs761 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6234112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw761
def bits762 : ℕ := eval% primeBits 8192 6242304 sieveRows flagsBase
def tab762 : ℕ := eval% bytePrefixes bits762 0 1024
theorem raw762 : primeBits 8192 6242304 sieveRows flagsBase=bits762 := by decide +kernel
theorem tabs762 : tab762=bytePrefixes bits762 0 1024 := by decide +kernel
def leaf762 : CountRange 6242304 6250496 428335 428851 := by
  apply makeRange (bytes:=1024) (mask:=bits762) (tab:=tab762) _ tabs762 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6242304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw762
def bits763 : ℕ := eval% primeBits 8192 6250496 sieveRows flagsBase
def tab763 : ℕ := eval% bytePrefixes bits763 0 1024
theorem raw763 : primeBits 8192 6250496 sieveRows flagsBase=bits763 := by decide +kernel
theorem tabs763 : tab763=bytePrefixes bits763 0 1024 := by decide +kernel
def leaf763 : CountRange 6250496 6258688 428851 429386 := by
  apply makeRange (bytes:=1024) (mask:=bits763) (tab:=tab763) _ tabs763 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6250496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw763
def bits764 : ℕ := eval% primeBits 8192 6258688 sieveRows flagsBase
def tab764 : ℕ := eval% bytePrefixes bits764 0 1024
theorem raw764 : primeBits 8192 6258688 sieveRows flagsBase=bits764 := by decide +kernel
theorem tabs764 : tab764=bytePrefixes bits764 0 1024 := by decide +kernel
def leaf764 : CountRange 6258688 6266880 429386 429911 := by
  apply makeRange (bytes:=1024) (mask:=bits764) (tab:=tab764) _ tabs764 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6258688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw764
def bits765 : ℕ := eval% primeBits 8192 6266880 sieveRows flagsBase
def tab765 : ℕ := eval% bytePrefixes bits765 0 1024
theorem raw765 : primeBits 8192 6266880 sieveRows flagsBase=bits765 := by decide +kernel
theorem tabs765 : tab765=bytePrefixes bits765 0 1024 := by decide +kernel
def leaf765 : CountRange 6266880 6275072 429911 430437 := by
  apply makeRange (bytes:=1024) (mask:=bits765) (tab:=tab765) _ tabs765 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6266880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw765
def bits766 : ℕ := eval% primeBits 8192 6275072 sieveRows flagsBase
def tab766 : ℕ := eval% bytePrefixes bits766 0 1024
theorem raw766 : primeBits 8192 6275072 sieveRows flagsBase=bits766 := by decide +kernel
theorem tabs766 : tab766=bytePrefixes bits766 0 1024 := by decide +kernel
def leaf766 : CountRange 6275072 6283264 430437 430977 := by
  apply makeRange (bytes:=1024) (mask:=bits766) (tab:=tab766) _ tabs766 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6275072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw766
def bits767 : ℕ := eval% primeBits 8192 6283264 sieveRows flagsBase
def tab767 : ℕ := eval% bytePrefixes bits767 0 1024
theorem raw767 : primeBits 8192 6283264 sieveRows flagsBase=bits767 := by decide +kernel
theorem tabs767 : tab767=bytePrefixes bits767 0 1024 := by decide +kernel
def leaf767 : CountRange 6283264 6291456 430977 431502 := by
  apply makeRange (bytes:=1024) (mask:=bits767) (tab:=tab767) _ tabs767 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6283264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw767
def group23 : CountRange 6029312 6291456 414771 431502 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf736 leaf737) (joinRange leaf738 leaf739)) (joinRange (joinRange leaf740 leaf741) (joinRange leaf742 leaf743))) (joinRange (joinRange (joinRange leaf744 leaf745) (joinRange leaf746 leaf747)) (joinRange (joinRange leaf748 leaf749) (joinRange leaf750 leaf751)))) (joinRange (joinRange (joinRange (joinRange leaf752 leaf753) (joinRange leaf754 leaf755)) (joinRange (joinRange leaf756 leaf757) (joinRange leaf758 leaf759))) (joinRange (joinRange (joinRange leaf760 leaf761) (joinRange leaf762 leaf763)) (joinRange (joinRange leaf764 leaf765) (joinRange leaf766 leaf767)))))
end FiroozCount.R11
