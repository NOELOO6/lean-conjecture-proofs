import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1696 : ℕ := eval% primeBits 8192 13893632 sieveRows flagsBase
def tab1696 : ℕ := eval% bytePrefixes bits1696 0 1024
theorem raw1696 : primeBits 8192 13893632 sieveRows flagsBase=bits1696 := by decide +kernel
theorem tabs1696 : tab1696=bytePrefixes bits1696 0 1024 := by decide +kernel
def leaf1696 : CountRange 13893632 13901824 903648 904169 := by
  apply makeRange (bytes:=1024) (mask:=bits1696) (tab:=tab1696) _ tabs1696 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13893632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1696
def bits1697 : ℕ := eval% primeBits 8192 13901824 sieveRows flagsBase
def tab1697 : ℕ := eval% bytePrefixes bits1697 0 1024
theorem raw1697 : primeBits 8192 13901824 sieveRows flagsBase=bits1697 := by decide +kernel
theorem tabs1697 : tab1697=bytePrefixes bits1697 0 1024 := by decide +kernel
def leaf1697 : CountRange 13901824 13910016 904169 904679 := by
  apply makeRange (bytes:=1024) (mask:=bits1697) (tab:=tab1697) _ tabs1697 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13901824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1697
def bits1698 : ℕ := eval% primeBits 8192 13910016 sieveRows flagsBase
def tab1698 : ℕ := eval% bytePrefixes bits1698 0 1024
theorem raw1698 : primeBits 8192 13910016 sieveRows flagsBase=bits1698 := by decide +kernel
theorem tabs1698 : tab1698=bytePrefixes bits1698 0 1024 := by decide +kernel
def leaf1698 : CountRange 13910016 13918208 904679 905172 := by
  apply makeRange (bytes:=1024) (mask:=bits1698) (tab:=tab1698) _ tabs1698 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13910016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1698
def bits1699 : ℕ := eval% primeBits 8192 13918208 sieveRows flagsBase
def tab1699 : ℕ := eval% bytePrefixes bits1699 0 1024
theorem raw1699 : primeBits 8192 13918208 sieveRows flagsBase=bits1699 := by decide +kernel
theorem tabs1699 : tab1699=bytePrefixes bits1699 0 1024 := by decide +kernel
def leaf1699 : CountRange 13918208 13926400 905172 905678 := by
  apply makeRange (bytes:=1024) (mask:=bits1699) (tab:=tab1699) _ tabs1699 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13918208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1699
def bits1700 : ℕ := eval% primeBits 8192 13926400 sieveRows flagsBase
def tab1700 : ℕ := eval% bytePrefixes bits1700 0 1024
theorem raw1700 : primeBits 8192 13926400 sieveRows flagsBase=bits1700 := by decide +kernel
theorem tabs1700 : tab1700=bytePrefixes bits1700 0 1024 := by decide +kernel
def leaf1700 : CountRange 13926400 13934592 905678 906175 := by
  apply makeRange (bytes:=1024) (mask:=bits1700) (tab:=tab1700) _ tabs1700 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13926400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1700
def bits1701 : ℕ := eval% primeBits 8192 13934592 sieveRows flagsBase
def tab1701 : ℕ := eval% bytePrefixes bits1701 0 1024
theorem raw1701 : primeBits 8192 13934592 sieveRows flagsBase=bits1701 := by decide +kernel
theorem tabs1701 : tab1701=bytePrefixes bits1701 0 1024 := by decide +kernel
def leaf1701 : CountRange 13934592 13942784 906175 906669 := by
  apply makeRange (bytes:=1024) (mask:=bits1701) (tab:=tab1701) _ tabs1701 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13934592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1701
def bits1702 : ℕ := eval% primeBits 8192 13942784 sieveRows flagsBase
def tab1702 : ℕ := eval% bytePrefixes bits1702 0 1024
theorem raw1702 : primeBits 8192 13942784 sieveRows flagsBase=bits1702 := by decide +kernel
theorem tabs1702 : tab1702=bytePrefixes bits1702 0 1024 := by decide +kernel
def leaf1702 : CountRange 13942784 13950976 906669 907161 := by
  apply makeRange (bytes:=1024) (mask:=bits1702) (tab:=tab1702) _ tabs1702 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13942784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1702
def bits1703 : ℕ := eval% primeBits 8192 13950976 sieveRows flagsBase
def tab1703 : ℕ := eval% bytePrefixes bits1703 0 1024
theorem raw1703 : primeBits 8192 13950976 sieveRows flagsBase=bits1703 := by decide +kernel
theorem tabs1703 : tab1703=bytePrefixes bits1703 0 1024 := by decide +kernel
def leaf1703 : CountRange 13950976 13959168 907161 907634 := by
  apply makeRange (bytes:=1024) (mask:=bits1703) (tab:=tab1703) _ tabs1703 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13950976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1703
def bits1704 : ℕ := eval% primeBits 8192 13959168 sieveRows flagsBase
def tab1704 : ℕ := eval% bytePrefixes bits1704 0 1024
theorem raw1704 : primeBits 8192 13959168 sieveRows flagsBase=bits1704 := by decide +kernel
theorem tabs1704 : tab1704=bytePrefixes bits1704 0 1024 := by decide +kernel
def leaf1704 : CountRange 13959168 13967360 907634 908123 := by
  apply makeRange (bytes:=1024) (mask:=bits1704) (tab:=tab1704) _ tabs1704 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13959168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1704
def bits1705 : ℕ := eval% primeBits 8192 13967360 sieveRows flagsBase
def tab1705 : ℕ := eval% bytePrefixes bits1705 0 1024
theorem raw1705 : primeBits 8192 13967360 sieveRows flagsBase=bits1705 := by decide +kernel
theorem tabs1705 : tab1705=bytePrefixes bits1705 0 1024 := by decide +kernel
def leaf1705 : CountRange 13967360 13975552 908123 908609 := by
  apply makeRange (bytes:=1024) (mask:=bits1705) (tab:=tab1705) _ tabs1705 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13967360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1705
def bits1706 : ℕ := eval% primeBits 8192 13975552 sieveRows flagsBase
def tab1706 : ℕ := eval% bytePrefixes bits1706 0 1024
theorem raw1706 : primeBits 8192 13975552 sieveRows flagsBase=bits1706 := by decide +kernel
theorem tabs1706 : tab1706=bytePrefixes bits1706 0 1024 := by decide +kernel
def leaf1706 : CountRange 13975552 13983744 908609 909112 := by
  apply makeRange (bytes:=1024) (mask:=bits1706) (tab:=tab1706) _ tabs1706 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13975552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1706
def bits1707 : ℕ := eval% primeBits 8192 13983744 sieveRows flagsBase
def tab1707 : ℕ := eval% bytePrefixes bits1707 0 1024
theorem raw1707 : primeBits 8192 13983744 sieveRows flagsBase=bits1707 := by decide +kernel
theorem tabs1707 : tab1707=bytePrefixes bits1707 0 1024 := by decide +kernel
def leaf1707 : CountRange 13983744 13991936 909112 909582 := by
  apply makeRange (bytes:=1024) (mask:=bits1707) (tab:=tab1707) _ tabs1707 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13983744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1707
def bits1708 : ℕ := eval% primeBits 8192 13991936 sieveRows flagsBase
def tab1708 : ℕ := eval% bytePrefixes bits1708 0 1024
theorem raw1708 : primeBits 8192 13991936 sieveRows flagsBase=bits1708 := by decide +kernel
theorem tabs1708 : tab1708=bytePrefixes bits1708 0 1024 := by decide +kernel
def leaf1708 : CountRange 13991936 14000128 909582 910084 := by
  apply makeRange (bytes:=1024) (mask:=bits1708) (tab:=tab1708) _ tabs1708 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13991936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1708
def bits1709 : ℕ := eval% primeBits 8192 14000128 sieveRows flagsBase
def tab1709 : ℕ := eval% bytePrefixes bits1709 0 1024
theorem raw1709 : primeBits 8192 14000128 sieveRows flagsBase=bits1709 := by decide +kernel
theorem tabs1709 : tab1709=bytePrefixes bits1709 0 1024 := by decide +kernel
def leaf1709 : CountRange 14000128 14008320 910084 910568 := by
  apply makeRange (bytes:=1024) (mask:=bits1709) (tab:=tab1709) _ tabs1709 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14000128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1709
def bits1710 : ℕ := eval% primeBits 8192 14008320 sieveRows flagsBase
def tab1710 : ℕ := eval% bytePrefixes bits1710 0 1024
theorem raw1710 : primeBits 8192 14008320 sieveRows flagsBase=bits1710 := by decide +kernel
theorem tabs1710 : tab1710=bytePrefixes bits1710 0 1024 := by decide +kernel
def leaf1710 : CountRange 14008320 14016512 910568 911069 := by
  apply makeRange (bytes:=1024) (mask:=bits1710) (tab:=tab1710) _ tabs1710 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14008320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1710
def bits1711 : ℕ := eval% primeBits 8192 14016512 sieveRows flagsBase
def tab1711 : ℕ := eval% bytePrefixes bits1711 0 1024
theorem raw1711 : primeBits 8192 14016512 sieveRows flagsBase=bits1711 := by decide +kernel
theorem tabs1711 : tab1711=bytePrefixes bits1711 0 1024 := by decide +kernel
def leaf1711 : CountRange 14016512 14024704 911069 911572 := by
  apply makeRange (bytes:=1024) (mask:=bits1711) (tab:=tab1711) _ tabs1711 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14016512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1711
def bits1712 : ℕ := eval% primeBits 8192 14024704 sieveRows flagsBase
def tab1712 : ℕ := eval% bytePrefixes bits1712 0 1024
theorem raw1712 : primeBits 8192 14024704 sieveRows flagsBase=bits1712 := by decide +kernel
theorem tabs1712 : tab1712=bytePrefixes bits1712 0 1024 := by decide +kernel
def leaf1712 : CountRange 14024704 14032896 911572 912089 := by
  apply makeRange (bytes:=1024) (mask:=bits1712) (tab:=tab1712) _ tabs1712 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14024704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1712
def bits1713 : ℕ := eval% primeBits 8192 14032896 sieveRows flagsBase
def tab1713 : ℕ := eval% bytePrefixes bits1713 0 1024
theorem raw1713 : primeBits 8192 14032896 sieveRows flagsBase=bits1713 := by decide +kernel
theorem tabs1713 : tab1713=bytePrefixes bits1713 0 1024 := by decide +kernel
def leaf1713 : CountRange 14032896 14041088 912089 912579 := by
  apply makeRange (bytes:=1024) (mask:=bits1713) (tab:=tab1713) _ tabs1713 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14032896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1713
def bits1714 : ℕ := eval% primeBits 8192 14041088 sieveRows flagsBase
def tab1714 : ℕ := eval% bytePrefixes bits1714 0 1024
theorem raw1714 : primeBits 8192 14041088 sieveRows flagsBase=bits1714 := by decide +kernel
theorem tabs1714 : tab1714=bytePrefixes bits1714 0 1024 := by decide +kernel
def leaf1714 : CountRange 14041088 14049280 912579 913055 := by
  apply makeRange (bytes:=1024) (mask:=bits1714) (tab:=tab1714) _ tabs1714 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14041088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1714
def bits1715 : ℕ := eval% primeBits 8192 14049280 sieveRows flagsBase
def tab1715 : ℕ := eval% bytePrefixes bits1715 0 1024
theorem raw1715 : primeBits 8192 14049280 sieveRows flagsBase=bits1715 := by decide +kernel
theorem tabs1715 : tab1715=bytePrefixes bits1715 0 1024 := by decide +kernel
def leaf1715 : CountRange 14049280 14057472 913055 913538 := by
  apply makeRange (bytes:=1024) (mask:=bits1715) (tab:=tab1715) _ tabs1715 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14049280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1715
def bits1716 : ℕ := eval% primeBits 8192 14057472 sieveRows flagsBase
def tab1716 : ℕ := eval% bytePrefixes bits1716 0 1024
theorem raw1716 : primeBits 8192 14057472 sieveRows flagsBase=bits1716 := by decide +kernel
theorem tabs1716 : tab1716=bytePrefixes bits1716 0 1024 := by decide +kernel
def leaf1716 : CountRange 14057472 14065664 913538 914040 := by
  apply makeRange (bytes:=1024) (mask:=bits1716) (tab:=tab1716) _ tabs1716 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14057472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1716
def bits1717 : ℕ := eval% primeBits 8192 14065664 sieveRows flagsBase
def tab1717 : ℕ := eval% bytePrefixes bits1717 0 1024
theorem raw1717 : primeBits 8192 14065664 sieveRows flagsBase=bits1717 := by decide +kernel
theorem tabs1717 : tab1717=bytePrefixes bits1717 0 1024 := by decide +kernel
def leaf1717 : CountRange 14065664 14073856 914040 914551 := by
  apply makeRange (bytes:=1024) (mask:=bits1717) (tab:=tab1717) _ tabs1717 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14065664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1717
def bits1718 : ℕ := eval% primeBits 8192 14073856 sieveRows flagsBase
def tab1718 : ℕ := eval% bytePrefixes bits1718 0 1024
theorem raw1718 : primeBits 8192 14073856 sieveRows flagsBase=bits1718 := by decide +kernel
theorem tabs1718 : tab1718=bytePrefixes bits1718 0 1024 := by decide +kernel
def leaf1718 : CountRange 14073856 14082048 914551 915056 := by
  apply makeRange (bytes:=1024) (mask:=bits1718) (tab:=tab1718) _ tabs1718 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14073856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1718
def bits1719 : ℕ := eval% primeBits 8192 14082048 sieveRows flagsBase
def tab1719 : ℕ := eval% bytePrefixes bits1719 0 1024
theorem raw1719 : primeBits 8192 14082048 sieveRows flagsBase=bits1719 := by decide +kernel
theorem tabs1719 : tab1719=bytePrefixes bits1719 0 1024 := by decide +kernel
def leaf1719 : CountRange 14082048 14090240 915056 915556 := by
  apply makeRange (bytes:=1024) (mask:=bits1719) (tab:=tab1719) _ tabs1719 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14082048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1719
def bits1720 : ℕ := eval% primeBits 8192 14090240 sieveRows flagsBase
def tab1720 : ℕ := eval% bytePrefixes bits1720 0 1024
theorem raw1720 : primeBits 8192 14090240 sieveRows flagsBase=bits1720 := by decide +kernel
theorem tabs1720 : tab1720=bytePrefixes bits1720 0 1024 := by decide +kernel
def leaf1720 : CountRange 14090240 14098432 915556 916057 := by
  apply makeRange (bytes:=1024) (mask:=bits1720) (tab:=tab1720) _ tabs1720 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14090240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1720
def bits1721 : ℕ := eval% primeBits 8192 14098432 sieveRows flagsBase
def tab1721 : ℕ := eval% bytePrefixes bits1721 0 1024
theorem raw1721 : primeBits 8192 14098432 sieveRows flagsBase=bits1721 := by decide +kernel
theorem tabs1721 : tab1721=bytePrefixes bits1721 0 1024 := by decide +kernel
def leaf1721 : CountRange 14098432 14106624 916057 916544 := by
  apply makeRange (bytes:=1024) (mask:=bits1721) (tab:=tab1721) _ tabs1721 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14098432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1721
def bits1722 : ℕ := eval% primeBits 8192 14106624 sieveRows flagsBase
def tab1722 : ℕ := eval% bytePrefixes bits1722 0 1024
theorem raw1722 : primeBits 8192 14106624 sieveRows flagsBase=bits1722 := by decide +kernel
theorem tabs1722 : tab1722=bytePrefixes bits1722 0 1024 := by decide +kernel
def leaf1722 : CountRange 14106624 14114816 916544 917067 := by
  apply makeRange (bytes:=1024) (mask:=bits1722) (tab:=tab1722) _ tabs1722 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14106624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1722
def bits1723 : ℕ := eval% primeBits 8192 14114816 sieveRows flagsBase
def tab1723 : ℕ := eval% bytePrefixes bits1723 0 1024
theorem raw1723 : primeBits 8192 14114816 sieveRows flagsBase=bits1723 := by decide +kernel
theorem tabs1723 : tab1723=bytePrefixes bits1723 0 1024 := by decide +kernel
def leaf1723 : CountRange 14114816 14123008 917067 917563 := by
  apply makeRange (bytes:=1024) (mask:=bits1723) (tab:=tab1723) _ tabs1723 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14114816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1723
def bits1724 : ℕ := eval% primeBits 8192 14123008 sieveRows flagsBase
def tab1724 : ℕ := eval% bytePrefixes bits1724 0 1024
theorem raw1724 : primeBits 8192 14123008 sieveRows flagsBase=bits1724 := by decide +kernel
theorem tabs1724 : tab1724=bytePrefixes bits1724 0 1024 := by decide +kernel
def leaf1724 : CountRange 14123008 14131200 917563 918057 := by
  apply makeRange (bytes:=1024) (mask:=bits1724) (tab:=tab1724) _ tabs1724 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14123008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1724
def bits1725 : ℕ := eval% primeBits 8192 14131200 sieveRows flagsBase
def tab1725 : ℕ := eval% bytePrefixes bits1725 0 1024
theorem raw1725 : primeBits 8192 14131200 sieveRows flagsBase=bits1725 := by decide +kernel
theorem tabs1725 : tab1725=bytePrefixes bits1725 0 1024 := by decide +kernel
def leaf1725 : CountRange 14131200 14139392 918057 918562 := by
  apply makeRange (bytes:=1024) (mask:=bits1725) (tab:=tab1725) _ tabs1725 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14131200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1725
def bits1726 : ℕ := eval% primeBits 8192 14139392 sieveRows flagsBase
def tab1726 : ℕ := eval% bytePrefixes bits1726 0 1024
theorem raw1726 : primeBits 8192 14139392 sieveRows flagsBase=bits1726 := by decide +kernel
theorem tabs1726 : tab1726=bytePrefixes bits1726 0 1024 := by decide +kernel
def leaf1726 : CountRange 14139392 14147584 918562 919055 := by
  apply makeRange (bytes:=1024) (mask:=bits1726) (tab:=tab1726) _ tabs1726 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14139392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1726
def bits1727 : ℕ := eval% primeBits 8192 14147584 sieveRows flagsBase
def tab1727 : ℕ := eval% bytePrefixes bits1727 0 1024
theorem raw1727 : primeBits 8192 14147584 sieveRows flagsBase=bits1727 := by decide +kernel
theorem tabs1727 : tab1727=bytePrefixes bits1727 0 1024 := by decide +kernel
def leaf1727 : CountRange 14147584 14155776 919055 919552 := by
  apply makeRange (bytes:=1024) (mask:=bits1727) (tab:=tab1727) _ tabs1727 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14147584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1727
def group53 : CountRange 13893632 14155776 903648 919552 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1696 leaf1697) (joinRange leaf1698 leaf1699)) (joinRange (joinRange leaf1700 leaf1701) (joinRange leaf1702 leaf1703))) (joinRange (joinRange (joinRange leaf1704 leaf1705) (joinRange leaf1706 leaf1707)) (joinRange (joinRange leaf1708 leaf1709) (joinRange leaf1710 leaf1711)))) (joinRange (joinRange (joinRange (joinRange leaf1712 leaf1713) (joinRange leaf1714 leaf1715)) (joinRange (joinRange leaf1716 leaf1717) (joinRange leaf1718 leaf1719))) (joinRange (joinRange (joinRange leaf1720 leaf1721) (joinRange leaf1722 leaf1723)) (joinRange (joinRange leaf1724 leaf1725) (joinRange leaf1726 leaf1727)))))
end FiroozCount.R11
