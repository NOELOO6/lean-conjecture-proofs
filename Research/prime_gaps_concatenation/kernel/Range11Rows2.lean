import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits64 : ℕ := eval% primeBits 8192 524288 sieveRows flagsBase
def tab64 : ℕ := eval% bytePrefixes bits64 0 1024
theorem raw64 : primeBits 8192 524288 sieveRows flagsBase=bits64 := by decide +kernel
theorem tabs64 : tab64=bytePrefixes bits64 0 1024 := by decide +kernel
def leaf64 : CountRange 524288 532480 43390 44011 := by
  apply makeRange (bytes:=1024) (mask:=bits64) (tab:=tab64) _ tabs64 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=524288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw64
def bits65 : ℕ := eval% primeBits 8192 532480 sieveRows flagsBase
def tab65 : ℕ := eval% bytePrefixes bits65 0 1024
theorem raw65 : primeBits 8192 532480 sieveRows flagsBase=bits65 := by decide +kernel
theorem tabs65 : tab65=bytePrefixes bits65 0 1024 := by decide +kernel
def leaf65 : CountRange 532480 540672 44011 44622 := by
  apply makeRange (bytes:=1024) (mask:=bits65) (tab:=tab65) _ tabs65 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=532480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw65
def bits66 : ℕ := eval% primeBits 8192 540672 sieveRows flagsBase
def tab66 : ℕ := eval% bytePrefixes bits66 0 1024
theorem raw66 : primeBits 8192 540672 sieveRows flagsBase=bits66 := by decide +kernel
theorem tabs66 : tab66=bytePrefixes bits66 0 1024 := by decide +kernel
def leaf66 : CountRange 540672 548864 44622 45235 := by
  apply makeRange (bytes:=1024) (mask:=bits66) (tab:=tab66) _ tabs66 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=540672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw66
def bits67 : ℕ := eval% primeBits 8192 548864 sieveRows flagsBase
def tab67 : ℕ := eval% bytePrefixes bits67 0 1024
theorem raw67 : primeBits 8192 548864 sieveRows flagsBase=bits67 := by decide +kernel
theorem tabs67 : tab67=bytePrefixes bits67 0 1024 := by decide +kernel
def leaf67 : CountRange 548864 557056 45235 45858 := by
  apply makeRange (bytes:=1024) (mask:=bits67) (tab:=tab67) _ tabs67 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=548864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw67
def bits68 : ℕ := eval% primeBits 8192 557056 sieveRows flagsBase
def tab68 : ℕ := eval% bytePrefixes bits68 0 1024
theorem raw68 : primeBits 8192 557056 sieveRows flagsBase=bits68 := by decide +kernel
theorem tabs68 : tab68=bytePrefixes bits68 0 1024 := by decide +kernel
def leaf68 : CountRange 557056 565248 45858 46463 := by
  apply makeRange (bytes:=1024) (mask:=bits68) (tab:=tab68) _ tabs68 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=557056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw68
def bits69 : ℕ := eval% primeBits 8192 565248 sieveRows flagsBase
def tab69 : ℕ := eval% bytePrefixes bits69 0 1024
theorem raw69 : primeBits 8192 565248 sieveRows flagsBase=bits69 := by decide +kernel
theorem tabs69 : tab69=bytePrefixes bits69 0 1024 := by decide +kernel
def leaf69 : CountRange 565248 573440 46463 47088 := by
  apply makeRange (bytes:=1024) (mask:=bits69) (tab:=tab69) _ tabs69 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=565248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw69
def bits70 : ℕ := eval% primeBits 8192 573440 sieveRows flagsBase
def tab70 : ℕ := eval% bytePrefixes bits70 0 1024
theorem raw70 : primeBits 8192 573440 sieveRows flagsBase=bits70 := by decide +kernel
theorem tabs70 : tab70=bytePrefixes bits70 0 1024 := by decide +kernel
def leaf70 : CountRange 573440 581632 47088 47711 := by
  apply makeRange (bytes:=1024) (mask:=bits70) (tab:=tab70) _ tabs70 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=573440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw70
def bits71 : ℕ := eval% primeBits 8192 581632 sieveRows flagsBase
def tab71 : ℕ := eval% bytePrefixes bits71 0 1024
theorem raw71 : primeBits 8192 581632 sieveRows flagsBase=bits71 := by decide +kernel
theorem tabs71 : tab71=bytePrefixes bits71 0 1024 := by decide +kernel
def leaf71 : CountRange 581632 589824 47711 48340 := by
  apply makeRange (bytes:=1024) (mask:=bits71) (tab:=tab71) _ tabs71 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=581632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw71
def bits72 : ℕ := eval% primeBits 8192 589824 sieveRows flagsBase
def tab72 : ℕ := eval% bytePrefixes bits72 0 1024
theorem raw72 : primeBits 8192 589824 sieveRows flagsBase=bits72 := by decide +kernel
theorem tabs72 : tab72=bytePrefixes bits72 0 1024 := by decide +kernel
def leaf72 : CountRange 589824 598016 48340 48954 := by
  apply makeRange (bytes:=1024) (mask:=bits72) (tab:=tab72) _ tabs72 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=589824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw72
def bits73 : ℕ := eval% primeBits 8192 598016 sieveRows flagsBase
def tab73 : ℕ := eval% bytePrefixes bits73 0 1024
theorem raw73 : primeBits 8192 598016 sieveRows flagsBase=bits73 := by decide +kernel
theorem tabs73 : tab73=bytePrefixes bits73 0 1024 := by decide +kernel
def leaf73 : CountRange 598016 606208 48954 49569 := by
  apply makeRange (bytes:=1024) (mask:=bits73) (tab:=tab73) _ tabs73 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=598016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw73
def bits74 : ℕ := eval% primeBits 8192 606208 sieveRows flagsBase
def tab74 : ℕ := eval% bytePrefixes bits74 0 1024
theorem raw74 : primeBits 8192 606208 sieveRows flagsBase=bits74 := by decide +kernel
theorem tabs74 : tab74=bytePrefixes bits74 0 1024 := by decide +kernel
def leaf74 : CountRange 606208 614400 49569 50185 := by
  apply makeRange (bytes:=1024) (mask:=bits74) (tab:=tab74) _ tabs74 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=606208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw74
def bits75 : ℕ := eval% primeBits 8192 614400 sieveRows flagsBase
def tab75 : ℕ := eval% bytePrefixes bits75 0 1024
theorem raw75 : primeBits 8192 614400 sieveRows flagsBase=bits75 := by decide +kernel
theorem tabs75 : tab75=bytePrefixes bits75 0 1024 := by decide +kernel
def leaf75 : CountRange 614400 622592 50185 50805 := by
  apply makeRange (bytes:=1024) (mask:=bits75) (tab:=tab75) _ tabs75 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=614400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw75
def bits76 : ℕ := eval% primeBits 8192 622592 sieveRows flagsBase
def tab76 : ℕ := eval% bytePrefixes bits76 0 1024
theorem raw76 : primeBits 8192 622592 sieveRows flagsBase=bits76 := by decide +kernel
theorem tabs76 : tab76=bytePrefixes bits76 0 1024 := by decide +kernel
def leaf76 : CountRange 622592 630784 50805 51392 := by
  apply makeRange (bytes:=1024) (mask:=bits76) (tab:=tab76) _ tabs76 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=622592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw76
def bits77 : ℕ := eval% primeBits 8192 630784 sieveRows flagsBase
def tab77 : ℕ := eval% bytePrefixes bits77 0 1024
theorem raw77 : primeBits 8192 630784 sieveRows flagsBase=bits77 := by decide +kernel
theorem tabs77 : tab77=bytePrefixes bits77 0 1024 := by decide +kernel
def leaf77 : CountRange 630784 638976 51392 51999 := by
  apply makeRange (bytes:=1024) (mask:=bits77) (tab:=tab77) _ tabs77 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=630784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw77
def bits78 : ℕ := eval% primeBits 8192 638976 sieveRows flagsBase
def tab78 : ℕ := eval% bytePrefixes bits78 0 1024
theorem raw78 : primeBits 8192 638976 sieveRows flagsBase=bits78 := by decide +kernel
theorem tabs78 : tab78=bytePrefixes bits78 0 1024 := by decide +kernel
def leaf78 : CountRange 638976 647168 51999 52609 := by
  apply makeRange (bytes:=1024) (mask:=bits78) (tab:=tab78) _ tabs78 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=638976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw78
def bits79 : ℕ := eval% primeBits 8192 647168 sieveRows flagsBase
def tab79 : ℕ := eval% bytePrefixes bits79 0 1024
theorem raw79 : primeBits 8192 647168 sieveRows flagsBase=bits79 := by decide +kernel
theorem tabs79 : tab79=bytePrefixes bits79 0 1024 := by decide +kernel
def leaf79 : CountRange 647168 655360 52609 53228 := by
  apply makeRange (bytes:=1024) (mask:=bits79) (tab:=tab79) _ tabs79 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=647168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw79
def bits80 : ℕ := eval% primeBits 8192 655360 sieveRows flagsBase
def tab80 : ℕ := eval% bytePrefixes bits80 0 1024
theorem raw80 : primeBits 8192 655360 sieveRows flagsBase=bits80 := by decide +kernel
theorem tabs80 : tab80=bytePrefixes bits80 0 1024 := by decide +kernel
def leaf80 : CountRange 655360 663552 53228 53828 := by
  apply makeRange (bytes:=1024) (mask:=bits80) (tab:=tab80) _ tabs80 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=655360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw80
def bits81 : ℕ := eval% primeBits 8192 663552 sieveRows flagsBase
def tab81 : ℕ := eval% bytePrefixes bits81 0 1024
theorem raw81 : primeBits 8192 663552 sieveRows flagsBase=bits81 := by decide +kernel
theorem tabs81 : tab81=bytePrefixes bits81 0 1024 := by decide +kernel
def leaf81 : CountRange 663552 671744 53828 54439 := by
  apply makeRange (bytes:=1024) (mask:=bits81) (tab:=tab81) _ tabs81 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=663552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw81
def bits82 : ℕ := eval% primeBits 8192 671744 sieveRows flagsBase
def tab82 : ℕ := eval% bytePrefixes bits82 0 1024
theorem raw82 : primeBits 8192 671744 sieveRows flagsBase=bits82 := by decide +kernel
theorem tabs82 : tab82=bytePrefixes bits82 0 1024 := by decide +kernel
def leaf82 : CountRange 671744 679936 54439 55056 := by
  apply makeRange (bytes:=1024) (mask:=bits82) (tab:=tab82) _ tabs82 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=671744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw82
def bits83 : ℕ := eval% primeBits 8192 679936 sieveRows flagsBase
def tab83 : ℕ := eval% bytePrefixes bits83 0 1024
theorem raw83 : primeBits 8192 679936 sieveRows flagsBase=bits83 := by decide +kernel
theorem tabs83 : tab83=bytePrefixes bits83 0 1024 := by decide +kernel
def leaf83 : CountRange 679936 688128 55056 55672 := by
  apply makeRange (bytes:=1024) (mask:=bits83) (tab:=tab83) _ tabs83 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=679936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw83
def bits84 : ℕ := eval% primeBits 8192 688128 sieveRows flagsBase
def tab84 : ℕ := eval% bytePrefixes bits84 0 1024
theorem raw84 : primeBits 8192 688128 sieveRows flagsBase=bits84 := by decide +kernel
theorem tabs84 : tab84=bytePrefixes bits84 0 1024 := by decide +kernel
def leaf84 : CountRange 688128 696320 55672 56277 := by
  apply makeRange (bytes:=1024) (mask:=bits84) (tab:=tab84) _ tabs84 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=688128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw84
def bits85 : ℕ := eval% primeBits 8192 696320 sieveRows flagsBase
def tab85 : ℕ := eval% bytePrefixes bits85 0 1024
theorem raw85 : primeBits 8192 696320 sieveRows flagsBase=bits85 := by decide +kernel
theorem tabs85 : tab85=bytePrefixes bits85 0 1024 := by decide +kernel
def leaf85 : CountRange 696320 704512 56277 56884 := by
  apply makeRange (bytes:=1024) (mask:=bits85) (tab:=tab85) _ tabs85 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=696320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw85
def bits86 : ℕ := eval% primeBits 8192 704512 sieveRows flagsBase
def tab86 : ℕ := eval% bytePrefixes bits86 0 1024
theorem raw86 : primeBits 8192 704512 sieveRows flagsBase=bits86 := by decide +kernel
theorem tabs86 : tab86=bytePrefixes bits86 0 1024 := by decide +kernel
def leaf86 : CountRange 704512 712704 56884 57510 := by
  apply makeRange (bytes:=1024) (mask:=bits86) (tab:=tab86) _ tabs86 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=704512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw86
def bits87 : ℕ := eval% primeBits 8192 712704 sieveRows flagsBase
def tab87 : ℕ := eval% bytePrefixes bits87 0 1024
theorem raw87 : primeBits 8192 712704 sieveRows flagsBase=bits87 := by decide +kernel
theorem tabs87 : tab87=bytePrefixes bits87 0 1024 := by decide +kernel
def leaf87 : CountRange 712704 720896 57510 58096 := by
  apply makeRange (bytes:=1024) (mask:=bits87) (tab:=tab87) _ tabs87 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=712704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw87
def bits88 : ℕ := eval% primeBits 8192 720896 sieveRows flagsBase
def tab88 : ℕ := eval% bytePrefixes bits88 0 1024
theorem raw88 : primeBits 8192 720896 sieveRows flagsBase=bits88 := by decide +kernel
theorem tabs88 : tab88=bytePrefixes bits88 0 1024 := by decide +kernel
def leaf88 : CountRange 720896 729088 58096 58720 := by
  apply makeRange (bytes:=1024) (mask:=bits88) (tab:=tab88) _ tabs88 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=720896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw88
def bits89 : ℕ := eval% primeBits 8192 729088 sieveRows flagsBase
def tab89 : ℕ := eval% bytePrefixes bits89 0 1024
theorem raw89 : primeBits 8192 729088 sieveRows flagsBase=bits89 := by decide +kernel
theorem tabs89 : tab89=bytePrefixes bits89 0 1024 := by decide +kernel
def leaf89 : CountRange 729088 737280 58720 59323 := by
  apply makeRange (bytes:=1024) (mask:=bits89) (tab:=tab89) _ tabs89 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=729088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw89
def bits90 : ℕ := eval% primeBits 8192 737280 sieveRows flagsBase
def tab90 : ℕ := eval% bytePrefixes bits90 0 1024
theorem raw90 : primeBits 8192 737280 sieveRows flagsBase=bits90 := by decide +kernel
theorem tabs90 : tab90=bytePrefixes bits90 0 1024 := by decide +kernel
def leaf90 : CountRange 737280 745472 59323 59906 := by
  apply makeRange (bytes:=1024) (mask:=bits90) (tab:=tab90) _ tabs90 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=737280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw90
def bits91 : ℕ := eval% primeBits 8192 745472 sieveRows flagsBase
def tab91 : ℕ := eval% bytePrefixes bits91 0 1024
theorem raw91 : primeBits 8192 745472 sieveRows flagsBase=bits91 := by decide +kernel
theorem tabs91 : tab91=bytePrefixes bits91 0 1024 := by decide +kernel
def leaf91 : CountRange 745472 753664 59906 60509 := by
  apply makeRange (bytes:=1024) (mask:=bits91) (tab:=tab91) _ tabs91 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=745472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw91
def bits92 : ℕ := eval% primeBits 8192 753664 sieveRows flagsBase
def tab92 : ℕ := eval% bytePrefixes bits92 0 1024
theorem raw92 : primeBits 8192 753664 sieveRows flagsBase=bits92 := by decide +kernel
theorem tabs92 : tab92=bytePrefixes bits92 0 1024 := by decide +kernel
def leaf92 : CountRange 753664 761856 60509 61124 := by
  apply makeRange (bytes:=1024) (mask:=bits92) (tab:=tab92) _ tabs92 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=753664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw92
def bits93 : ℕ := eval% primeBits 8192 761856 sieveRows flagsBase
def tab93 : ℕ := eval% bytePrefixes bits93 0 1024
theorem raw93 : primeBits 8192 761856 sieveRows flagsBase=bits93 := by decide +kernel
theorem tabs93 : tab93=bytePrefixes bits93 0 1024 := by decide +kernel
def leaf93 : CountRange 761856 770048 61124 61737 := by
  apply makeRange (bytes:=1024) (mask:=bits93) (tab:=tab93) _ tabs93 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=761856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw93
def bits94 : ℕ := eval% primeBits 8192 770048 sieveRows flagsBase
def tab94 : ℕ := eval% bytePrefixes bits94 0 1024
theorem raw94 : primeBits 8192 770048 sieveRows flagsBase=bits94 := by decide +kernel
theorem tabs94 : tab94=bytePrefixes bits94 0 1024 := by decide +kernel
def leaf94 : CountRange 770048 778240 61737 62336 := by
  apply makeRange (bytes:=1024) (mask:=bits94) (tab:=tab94) _ tabs94 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=770048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw94
def bits95 : ℕ := eval% primeBits 8192 778240 sieveRows flagsBase
def tab95 : ℕ := eval% bytePrefixes bits95 0 1024
theorem raw95 : primeBits 8192 778240 sieveRows flagsBase=bits95 := by decide +kernel
theorem tabs95 : tab95=bytePrefixes bits95 0 1024 := by decide +kernel
def leaf95 : CountRange 778240 786432 62336 62946 := by
  apply makeRange (bytes:=1024) (mask:=bits95) (tab:=tab95) _ tabs95 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=778240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw95
def group2 : CountRange 524288 786432 43390 62946 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf64 leaf65) (joinRange leaf66 leaf67)) (joinRange (joinRange leaf68 leaf69) (joinRange leaf70 leaf71))) (joinRange (joinRange (joinRange leaf72 leaf73) (joinRange leaf74 leaf75)) (joinRange (joinRange leaf76 leaf77) (joinRange leaf78 leaf79)))) (joinRange (joinRange (joinRange (joinRange leaf80 leaf81) (joinRange leaf82 leaf83)) (joinRange (joinRange leaf84 leaf85) (joinRange leaf86 leaf87))) (joinRange (joinRange (joinRange leaf88 leaf89) (joinRange leaf90 leaf91)) (joinRange (joinRange leaf92 leaf93) (joinRange leaf94 leaf95)))))
end FiroozCount.R11
