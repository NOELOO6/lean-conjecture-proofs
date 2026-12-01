import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1760 : ℕ := eval% primeBits 8192 14417920 sieveRows flagsBase
def tab1760 : ℕ := eval% bytePrefixes bits1760 0 1024
theorem raw1760 : primeBits 8192 14417920 sieveRows flagsBase=bits1760 := by decide +kernel
theorem tabs1760 : tab1760=bytePrefixes bits1760 0 1024 := by decide +kernel
def leaf1760 : CountRange 14417920 14426112 935512 936008 := by
  apply makeRange (bytes:=1024) (mask:=bits1760) (tab:=tab1760) _ tabs1760 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14417920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1760
def bits1761 : ℕ := eval% primeBits 8192 14426112 sieveRows flagsBase
def tab1761 : ℕ := eval% bytePrefixes bits1761 0 1024
theorem raw1761 : primeBits 8192 14426112 sieveRows flagsBase=bits1761 := by decide +kernel
theorem tabs1761 : tab1761=bytePrefixes bits1761 0 1024 := by decide +kernel
def leaf1761 : CountRange 14426112 14434304 936008 936493 := by
  apply makeRange (bytes:=1024) (mask:=bits1761) (tab:=tab1761) _ tabs1761 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14426112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1761
def bits1762 : ℕ := eval% primeBits 8192 14434304 sieveRows flagsBase
def tab1762 : ℕ := eval% bytePrefixes bits1762 0 1024
theorem raw1762 : primeBits 8192 14434304 sieveRows flagsBase=bits1762 := by decide +kernel
theorem tabs1762 : tab1762=bytePrefixes bits1762 0 1024 := by decide +kernel
def leaf1762 : CountRange 14434304 14442496 936493 936989 := by
  apply makeRange (bytes:=1024) (mask:=bits1762) (tab:=tab1762) _ tabs1762 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14434304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1762
def bits1763 : ℕ := eval% primeBits 8192 14442496 sieveRows flagsBase
def tab1763 : ℕ := eval% bytePrefixes bits1763 0 1024
theorem raw1763 : primeBits 8192 14442496 sieveRows flagsBase=bits1763 := by decide +kernel
theorem tabs1763 : tab1763=bytePrefixes bits1763 0 1024 := by decide +kernel
def leaf1763 : CountRange 14442496 14450688 936989 937486 := by
  apply makeRange (bytes:=1024) (mask:=bits1763) (tab:=tab1763) _ tabs1763 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14442496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1763
def bits1764 : ℕ := eval% primeBits 8192 14450688 sieveRows flagsBase
def tab1764 : ℕ := eval% bytePrefixes bits1764 0 1024
theorem raw1764 : primeBits 8192 14450688 sieveRows flagsBase=bits1764 := by decide +kernel
theorem tabs1764 : tab1764=bytePrefixes bits1764 0 1024 := by decide +kernel
def leaf1764 : CountRange 14450688 14458880 937486 937979 := by
  apply makeRange (bytes:=1024) (mask:=bits1764) (tab:=tab1764) _ tabs1764 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14450688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1764
def bits1765 : ℕ := eval% primeBits 8192 14458880 sieveRows flagsBase
def tab1765 : ℕ := eval% bytePrefixes bits1765 0 1024
theorem raw1765 : primeBits 8192 14458880 sieveRows flagsBase=bits1765 := by decide +kernel
theorem tabs1765 : tab1765=bytePrefixes bits1765 0 1024 := by decide +kernel
def leaf1765 : CountRange 14458880 14467072 937979 938465 := by
  apply makeRange (bytes:=1024) (mask:=bits1765) (tab:=tab1765) _ tabs1765 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14458880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1765
def bits1766 : ℕ := eval% primeBits 8192 14467072 sieveRows flagsBase
def tab1766 : ℕ := eval% bytePrefixes bits1766 0 1024
theorem raw1766 : primeBits 8192 14467072 sieveRows flagsBase=bits1766 := by decide +kernel
theorem tabs1766 : tab1766=bytePrefixes bits1766 0 1024 := by decide +kernel
def leaf1766 : CountRange 14467072 14475264 938465 938955 := by
  apply makeRange (bytes:=1024) (mask:=bits1766) (tab:=tab1766) _ tabs1766 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14467072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1766
def bits1767 : ℕ := eval% primeBits 8192 14475264 sieveRows flagsBase
def tab1767 : ℕ := eval% bytePrefixes bits1767 0 1024
theorem raw1767 : primeBits 8192 14475264 sieveRows flagsBase=bits1767 := by decide +kernel
theorem tabs1767 : tab1767=bytePrefixes bits1767 0 1024 := by decide +kernel
def leaf1767 : CountRange 14475264 14483456 938955 939486 := by
  apply makeRange (bytes:=1024) (mask:=bits1767) (tab:=tab1767) _ tabs1767 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14475264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1767
def bits1768 : ℕ := eval% primeBits 8192 14483456 sieveRows flagsBase
def tab1768 : ℕ := eval% bytePrefixes bits1768 0 1024
theorem raw1768 : primeBits 8192 14483456 sieveRows flagsBase=bits1768 := by decide +kernel
theorem tabs1768 : tab1768=bytePrefixes bits1768 0 1024 := by decide +kernel
def leaf1768 : CountRange 14483456 14491648 939486 939968 := by
  apply makeRange (bytes:=1024) (mask:=bits1768) (tab:=tab1768) _ tabs1768 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14483456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1768
def bits1769 : ℕ := eval% primeBits 8192 14491648 sieveRows flagsBase
def tab1769 : ℕ := eval% bytePrefixes bits1769 0 1024
theorem raw1769 : primeBits 8192 14491648 sieveRows flagsBase=bits1769 := by decide +kernel
theorem tabs1769 : tab1769=bytePrefixes bits1769 0 1024 := by decide +kernel
def leaf1769 : CountRange 14491648 14499840 939968 940447 := by
  apply makeRange (bytes:=1024) (mask:=bits1769) (tab:=tab1769) _ tabs1769 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14491648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1769
def bits1770 : ℕ := eval% primeBits 8192 14499840 sieveRows flagsBase
def tab1770 : ℕ := eval% bytePrefixes bits1770 0 1024
theorem raw1770 : primeBits 8192 14499840 sieveRows flagsBase=bits1770 := by decide +kernel
theorem tabs1770 : tab1770=bytePrefixes bits1770 0 1024 := by decide +kernel
def leaf1770 : CountRange 14499840 14508032 940447 940940 := by
  apply makeRange (bytes:=1024) (mask:=bits1770) (tab:=tab1770) _ tabs1770 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14499840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1770
def bits1771 : ℕ := eval% primeBits 8192 14508032 sieveRows flagsBase
def tab1771 : ℕ := eval% bytePrefixes bits1771 0 1024
theorem raw1771 : primeBits 8192 14508032 sieveRows flagsBase=bits1771 := by decide +kernel
theorem tabs1771 : tab1771=bytePrefixes bits1771 0 1024 := by decide +kernel
def leaf1771 : CountRange 14508032 14516224 940940 941434 := by
  apply makeRange (bytes:=1024) (mask:=bits1771) (tab:=tab1771) _ tabs1771 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14508032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1771
def bits1772 : ℕ := eval% primeBits 8192 14516224 sieveRows flagsBase
def tab1772 : ℕ := eval% bytePrefixes bits1772 0 1024
theorem raw1772 : primeBits 8192 14516224 sieveRows flagsBase=bits1772 := by decide +kernel
theorem tabs1772 : tab1772=bytePrefixes bits1772 0 1024 := by decide +kernel
def leaf1772 : CountRange 14516224 14524416 941434 941926 := by
  apply makeRange (bytes:=1024) (mask:=bits1772) (tab:=tab1772) _ tabs1772 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14516224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1772
def bits1773 : ℕ := eval% primeBits 8192 14524416 sieveRows flagsBase
def tab1773 : ℕ := eval% bytePrefixes bits1773 0 1024
theorem raw1773 : primeBits 8192 14524416 sieveRows flagsBase=bits1773 := by decide +kernel
theorem tabs1773 : tab1773=bytePrefixes bits1773 0 1024 := by decide +kernel
def leaf1773 : CountRange 14524416 14532608 941926 942431 := by
  apply makeRange (bytes:=1024) (mask:=bits1773) (tab:=tab1773) _ tabs1773 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14524416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1773
def bits1774 : ℕ := eval% primeBits 8192 14532608 sieveRows flagsBase
def tab1774 : ℕ := eval% bytePrefixes bits1774 0 1024
theorem raw1774 : primeBits 8192 14532608 sieveRows flagsBase=bits1774 := by decide +kernel
theorem tabs1774 : tab1774=bytePrefixes bits1774 0 1024 := by decide +kernel
def leaf1774 : CountRange 14532608 14540800 942431 942929 := by
  apply makeRange (bytes:=1024) (mask:=bits1774) (tab:=tab1774) _ tabs1774 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14532608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1774
def bits1775 : ℕ := eval% primeBits 8192 14540800 sieveRows flagsBase
def tab1775 : ℕ := eval% bytePrefixes bits1775 0 1024
theorem raw1775 : primeBits 8192 14540800 sieveRows flagsBase=bits1775 := by decide +kernel
theorem tabs1775 : tab1775=bytePrefixes bits1775 0 1024 := by decide +kernel
def leaf1775 : CountRange 14540800 14548992 942929 943417 := by
  apply makeRange (bytes:=1024) (mask:=bits1775) (tab:=tab1775) _ tabs1775 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14540800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1775
def bits1776 : ℕ := eval% primeBits 8192 14548992 sieveRows flagsBase
def tab1776 : ℕ := eval% bytePrefixes bits1776 0 1024
theorem raw1776 : primeBits 8192 14548992 sieveRows flagsBase=bits1776 := by decide +kernel
theorem tabs1776 : tab1776=bytePrefixes bits1776 0 1024 := by decide +kernel
def leaf1776 : CountRange 14548992 14557184 943417 943928 := by
  apply makeRange (bytes:=1024) (mask:=bits1776) (tab:=tab1776) _ tabs1776 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14548992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1776
def bits1777 : ℕ := eval% primeBits 8192 14557184 sieveRows flagsBase
def tab1777 : ℕ := eval% bytePrefixes bits1777 0 1024
theorem raw1777 : primeBits 8192 14557184 sieveRows flagsBase=bits1777 := by decide +kernel
theorem tabs1777 : tab1777=bytePrefixes bits1777 0 1024 := by decide +kernel
def leaf1777 : CountRange 14557184 14565376 943928 944425 := by
  apply makeRange (bytes:=1024) (mask:=bits1777) (tab:=tab1777) _ tabs1777 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14557184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1777
def bits1778 : ℕ := eval% primeBits 8192 14565376 sieveRows flagsBase
def tab1778 : ℕ := eval% bytePrefixes bits1778 0 1024
theorem raw1778 : primeBits 8192 14565376 sieveRows flagsBase=bits1778 := by decide +kernel
theorem tabs1778 : tab1778=bytePrefixes bits1778 0 1024 := by decide +kernel
def leaf1778 : CountRange 14565376 14573568 944425 944926 := by
  apply makeRange (bytes:=1024) (mask:=bits1778) (tab:=tab1778) _ tabs1778 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14565376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1778
def bits1779 : ℕ := eval% primeBits 8192 14573568 sieveRows flagsBase
def tab1779 : ℕ := eval% bytePrefixes bits1779 0 1024
theorem raw1779 : primeBits 8192 14573568 sieveRows flagsBase=bits1779 := by decide +kernel
theorem tabs1779 : tab1779=bytePrefixes bits1779 0 1024 := by decide +kernel
def leaf1779 : CountRange 14573568 14581760 944926 945438 := by
  apply makeRange (bytes:=1024) (mask:=bits1779) (tab:=tab1779) _ tabs1779 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14573568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1779
def bits1780 : ℕ := eval% primeBits 8192 14581760 sieveRows flagsBase
def tab1780 : ℕ := eval% bytePrefixes bits1780 0 1024
theorem raw1780 : primeBits 8192 14581760 sieveRows flagsBase=bits1780 := by decide +kernel
theorem tabs1780 : tab1780=bytePrefixes bits1780 0 1024 := by decide +kernel
def leaf1780 : CountRange 14581760 14589952 945438 945928 := by
  apply makeRange (bytes:=1024) (mask:=bits1780) (tab:=tab1780) _ tabs1780 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14581760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1780
def bits1781 : ℕ := eval% primeBits 8192 14589952 sieveRows flagsBase
def tab1781 : ℕ := eval% bytePrefixes bits1781 0 1024
theorem raw1781 : primeBits 8192 14589952 sieveRows flagsBase=bits1781 := by decide +kernel
theorem tabs1781 : tab1781=bytePrefixes bits1781 0 1024 := by decide +kernel
def leaf1781 : CountRange 14589952 14598144 945928 946445 := by
  apply makeRange (bytes:=1024) (mask:=bits1781) (tab:=tab1781) _ tabs1781 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14589952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1781
def bits1782 : ℕ := eval% primeBits 8192 14598144 sieveRows flagsBase
def tab1782 : ℕ := eval% bytePrefixes bits1782 0 1024
theorem raw1782 : primeBits 8192 14598144 sieveRows flagsBase=bits1782 := by decide +kernel
theorem tabs1782 : tab1782=bytePrefixes bits1782 0 1024 := by decide +kernel
def leaf1782 : CountRange 14598144 14606336 946445 946919 := by
  apply makeRange (bytes:=1024) (mask:=bits1782) (tab:=tab1782) _ tabs1782 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14598144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1782
def bits1783 : ℕ := eval% primeBits 8192 14606336 sieveRows flagsBase
def tab1783 : ℕ := eval% bytePrefixes bits1783 0 1024
theorem raw1783 : primeBits 8192 14606336 sieveRows flagsBase=bits1783 := by decide +kernel
theorem tabs1783 : tab1783=bytePrefixes bits1783 0 1024 := by decide +kernel
def leaf1783 : CountRange 14606336 14614528 946919 947405 := by
  apply makeRange (bytes:=1024) (mask:=bits1783) (tab:=tab1783) _ tabs1783 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14606336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1783
def bits1784 : ℕ := eval% primeBits 8192 14614528 sieveRows flagsBase
def tab1784 : ℕ := eval% bytePrefixes bits1784 0 1024
theorem raw1784 : primeBits 8192 14614528 sieveRows flagsBase=bits1784 := by decide +kernel
theorem tabs1784 : tab1784=bytePrefixes bits1784 0 1024 := by decide +kernel
def leaf1784 : CountRange 14614528 14622720 947405 947885 := by
  apply makeRange (bytes:=1024) (mask:=bits1784) (tab:=tab1784) _ tabs1784 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14614528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1784
def bits1785 : ℕ := eval% primeBits 8192 14622720 sieveRows flagsBase
def tab1785 : ℕ := eval% bytePrefixes bits1785 0 1024
theorem raw1785 : primeBits 8192 14622720 sieveRows flagsBase=bits1785 := by decide +kernel
theorem tabs1785 : tab1785=bytePrefixes bits1785 0 1024 := by decide +kernel
def leaf1785 : CountRange 14622720 14630912 947885 948379 := by
  apply makeRange (bytes:=1024) (mask:=bits1785) (tab:=tab1785) _ tabs1785 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14622720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1785
def bits1786 : ℕ := eval% primeBits 8192 14630912 sieveRows flagsBase
def tab1786 : ℕ := eval% bytePrefixes bits1786 0 1024
theorem raw1786 : primeBits 8192 14630912 sieveRows flagsBase=bits1786 := by decide +kernel
theorem tabs1786 : tab1786=bytePrefixes bits1786 0 1024 := by decide +kernel
def leaf1786 : CountRange 14630912 14639104 948379 948880 := by
  apply makeRange (bytes:=1024) (mask:=bits1786) (tab:=tab1786) _ tabs1786 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14630912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1786
def bits1787 : ℕ := eval% primeBits 8192 14639104 sieveRows flagsBase
def tab1787 : ℕ := eval% bytePrefixes bits1787 0 1024
theorem raw1787 : primeBits 8192 14639104 sieveRows flagsBase=bits1787 := by decide +kernel
theorem tabs1787 : tab1787=bytePrefixes bits1787 0 1024 := by decide +kernel
def leaf1787 : CountRange 14639104 14647296 948880 949355 := by
  apply makeRange (bytes:=1024) (mask:=bits1787) (tab:=tab1787) _ tabs1787 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14639104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1787
def bits1788 : ℕ := eval% primeBits 8192 14647296 sieveRows flagsBase
def tab1788 : ℕ := eval% bytePrefixes bits1788 0 1024
theorem raw1788 : primeBits 8192 14647296 sieveRows flagsBase=bits1788 := by decide +kernel
theorem tabs1788 : tab1788=bytePrefixes bits1788 0 1024 := by decide +kernel
def leaf1788 : CountRange 14647296 14655488 949355 949855 := by
  apply makeRange (bytes:=1024) (mask:=bits1788) (tab:=tab1788) _ tabs1788 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14647296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1788
def bits1789 : ℕ := eval% primeBits 8192 14655488 sieveRows flagsBase
def tab1789 : ℕ := eval% bytePrefixes bits1789 0 1024
theorem raw1789 : primeBits 8192 14655488 sieveRows flagsBase=bits1789 := by decide +kernel
theorem tabs1789 : tab1789=bytePrefixes bits1789 0 1024 := by decide +kernel
def leaf1789 : CountRange 14655488 14663680 949855 950348 := by
  apply makeRange (bytes:=1024) (mask:=bits1789) (tab:=tab1789) _ tabs1789 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14655488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1789
def bits1790 : ℕ := eval% primeBits 8192 14663680 sieveRows flagsBase
def tab1790 : ℕ := eval% bytePrefixes bits1790 0 1024
theorem raw1790 : primeBits 8192 14663680 sieveRows flagsBase=bits1790 := by decide +kernel
theorem tabs1790 : tab1790=bytePrefixes bits1790 0 1024 := by decide +kernel
def leaf1790 : CountRange 14663680 14671872 950348 950843 := by
  apply makeRange (bytes:=1024) (mask:=bits1790) (tab:=tab1790) _ tabs1790 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14663680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1790
def bits1791 : ℕ := eval% primeBits 8192 14671872 sieveRows flagsBase
def tab1791 : ℕ := eval% bytePrefixes bits1791 0 1024
theorem raw1791 : primeBits 8192 14671872 sieveRows flagsBase=bits1791 := by decide +kernel
theorem tabs1791 : tab1791=bytePrefixes bits1791 0 1024 := by decide +kernel
def leaf1791 : CountRange 14671872 14680064 950843 951351 := by
  apply makeRange (bytes:=1024) (mask:=bits1791) (tab:=tab1791) _ tabs1791 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14671872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1791
def group55 : CountRange 14417920 14680064 935512 951351 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1760 leaf1761) (joinRange leaf1762 leaf1763)) (joinRange (joinRange leaf1764 leaf1765) (joinRange leaf1766 leaf1767))) (joinRange (joinRange (joinRange leaf1768 leaf1769) (joinRange leaf1770 leaf1771)) (joinRange (joinRange leaf1772 leaf1773) (joinRange leaf1774 leaf1775)))) (joinRange (joinRange (joinRange (joinRange leaf1776 leaf1777) (joinRange leaf1778 leaf1779)) (joinRange (joinRange leaf1780 leaf1781) (joinRange leaf1782 leaf1783))) (joinRange (joinRange (joinRange leaf1784 leaf1785) (joinRange leaf1786 leaf1787)) (joinRange (joinRange leaf1788 leaf1789) (joinRange leaf1790 leaf1791)))))
end FiroozCount.R11
