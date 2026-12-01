import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits992 : ℕ := eval% primeBits 8192 8126464 sieveRows flagsBase
def tab992 : ℕ := eval% bytePrefixes bits992 0 1024
theorem raw992 : primeBits 8192 8126464 sieveRows flagsBase=bits992 := by decide +kernel
theorem tabs992 : tab992=bytePrefixes bits992 0 1024 := by decide +kernel
def leaf992 : CountRange 8126464 8134656 547712 548208 := by
  apply makeRange (bytes:=1024) (mask:=bits992) (tab:=tab992) _ tabs992 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8126464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw992
def bits993 : ℕ := eval% primeBits 8192 8134656 sieveRows flagsBase
def tab993 : ℕ := eval% bytePrefixes bits993 0 1024
theorem raw993 : primeBits 8192 8134656 sieveRows flagsBase=bits993 := by decide +kernel
theorem tabs993 : tab993=bytePrefixes bits993 0 1024 := by decide +kernel
def leaf993 : CountRange 8134656 8142848 548208 548711 := by
  apply makeRange (bytes:=1024) (mask:=bits993) (tab:=tab993) _ tabs993 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8134656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw993
def bits994 : ℕ := eval% primeBits 8192 8142848 sieveRows flagsBase
def tab994 : ℕ := eval% bytePrefixes bits994 0 1024
theorem raw994 : primeBits 8192 8142848 sieveRows flagsBase=bits994 := by decide +kernel
theorem tabs994 : tab994=bytePrefixes bits994 0 1024 := by decide +kernel
def leaf994 : CountRange 8142848 8151040 548711 549221 := by
  apply makeRange (bytes:=1024) (mask:=bits994) (tab:=tab994) _ tabs994 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8142848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw994
def bits995 : ℕ := eval% primeBits 8192 8151040 sieveRows flagsBase
def tab995 : ℕ := eval% bytePrefixes bits995 0 1024
theorem raw995 : primeBits 8192 8151040 sieveRows flagsBase=bits995 := by decide +kernel
theorem tabs995 : tab995=bytePrefixes bits995 0 1024 := by decide +kernel
def leaf995 : CountRange 8151040 8159232 549221 549752 := by
  apply makeRange (bytes:=1024) (mask:=bits995) (tab:=tab995) _ tabs995 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8151040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw995
def bits996 : ℕ := eval% primeBits 8192 8159232 sieveRows flagsBase
def tab996 : ℕ := eval% bytePrefixes bits996 0 1024
theorem raw996 : primeBits 8192 8159232 sieveRows flagsBase=bits996 := by decide +kernel
theorem tabs996 : tab996=bytePrefixes bits996 0 1024 := by decide +kernel
def leaf996 : CountRange 8159232 8167424 549752 550276 := by
  apply makeRange (bytes:=1024) (mask:=bits996) (tab:=tab996) _ tabs996 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8159232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw996
def bits997 : ℕ := eval% primeBits 8192 8167424 sieveRows flagsBase
def tab997 : ℕ := eval% bytePrefixes bits997 0 1024
theorem raw997 : primeBits 8192 8167424 sieveRows flagsBase=bits997 := by decide +kernel
theorem tabs997 : tab997=bytePrefixes bits997 0 1024 := by decide +kernel
def leaf997 : CountRange 8167424 8175616 550276 550772 := by
  apply makeRange (bytes:=1024) (mask:=bits997) (tab:=tab997) _ tabs997 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8167424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw997
def bits998 : ℕ := eval% primeBits 8192 8175616 sieveRows flagsBase
def tab998 : ℕ := eval% bytePrefixes bits998 0 1024
theorem raw998 : primeBits 8192 8175616 sieveRows flagsBase=bits998 := by decide +kernel
theorem tabs998 : tab998=bytePrefixes bits998 0 1024 := by decide +kernel
def leaf998 : CountRange 8175616 8183808 550772 551311 := by
  apply makeRange (bytes:=1024) (mask:=bits998) (tab:=tab998) _ tabs998 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8175616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw998
def bits999 : ℕ := eval% primeBits 8192 8183808 sieveRows flagsBase
def tab999 : ℕ := eval% bytePrefixes bits999 0 1024
theorem raw999 : primeBits 8192 8183808 sieveRows flagsBase=bits999 := by decide +kernel
theorem tabs999 : tab999=bytePrefixes bits999 0 1024 := by decide +kernel
def leaf999 : CountRange 8183808 8192000 551311 551814 := by
  apply makeRange (bytes:=1024) (mask:=bits999) (tab:=tab999) _ tabs999 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8183808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw999
def bits1000 : ℕ := eval% primeBits 8192 8192000 sieveRows flagsBase
def tab1000 : ℕ := eval% bytePrefixes bits1000 0 1024
theorem raw1000 : primeBits 8192 8192000 sieveRows flagsBase=bits1000 := by decide +kernel
theorem tabs1000 : tab1000=bytePrefixes bits1000 0 1024 := by decide +kernel
def leaf1000 : CountRange 8192000 8200192 551814 552330 := by
  apply makeRange (bytes:=1024) (mask:=bits1000) (tab:=tab1000) _ tabs1000 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8192000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1000
def bits1001 : ℕ := eval% primeBits 8192 8200192 sieveRows flagsBase
def tab1001 : ℕ := eval% bytePrefixes bits1001 0 1024
theorem raw1001 : primeBits 8192 8200192 sieveRows flagsBase=bits1001 := by decide +kernel
theorem tabs1001 : tab1001=bytePrefixes bits1001 0 1024 := by decide +kernel
def leaf1001 : CountRange 8200192 8208384 552330 552858 := by
  apply makeRange (bytes:=1024) (mask:=bits1001) (tab:=tab1001) _ tabs1001 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8200192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1001
def bits1002 : ℕ := eval% primeBits 8192 8208384 sieveRows flagsBase
def tab1002 : ℕ := eval% bytePrefixes bits1002 0 1024
theorem raw1002 : primeBits 8192 8208384 sieveRows flagsBase=bits1002 := by decide +kernel
theorem tabs1002 : tab1002=bytePrefixes bits1002 0 1024 := by decide +kernel
def leaf1002 : CountRange 8208384 8216576 552858 553377 := by
  apply makeRange (bytes:=1024) (mask:=bits1002) (tab:=tab1002) _ tabs1002 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8208384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1002
def bits1003 : ℕ := eval% primeBits 8192 8216576 sieveRows flagsBase
def tab1003 : ℕ := eval% bytePrefixes bits1003 0 1024
theorem raw1003 : primeBits 8192 8216576 sieveRows flagsBase=bits1003 := by decide +kernel
theorem tabs1003 : tab1003=bytePrefixes bits1003 0 1024 := by decide +kernel
def leaf1003 : CountRange 8216576 8224768 553377 553883 := by
  apply makeRange (bytes:=1024) (mask:=bits1003) (tab:=tab1003) _ tabs1003 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8216576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1003
def bits1004 : ℕ := eval% primeBits 8192 8224768 sieveRows flagsBase
def tab1004 : ℕ := eval% bytePrefixes bits1004 0 1024
theorem raw1004 : primeBits 8192 8224768 sieveRows flagsBase=bits1004 := by decide +kernel
theorem tabs1004 : tab1004=bytePrefixes bits1004 0 1024 := by decide +kernel
def leaf1004 : CountRange 8224768 8232960 553883 554403 := by
  apply makeRange (bytes:=1024) (mask:=bits1004) (tab:=tab1004) _ tabs1004 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8224768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1004
def bits1005 : ℕ := eval% primeBits 8192 8232960 sieveRows flagsBase
def tab1005 : ℕ := eval% bytePrefixes bits1005 0 1024
theorem raw1005 : primeBits 8192 8232960 sieveRows flagsBase=bits1005 := by decide +kernel
theorem tabs1005 : tab1005=bytePrefixes bits1005 0 1024 := by decide +kernel
def leaf1005 : CountRange 8232960 8241152 554403 554925 := by
  apply makeRange (bytes:=1024) (mask:=bits1005) (tab:=tab1005) _ tabs1005 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8232960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1005
def bits1006 : ℕ := eval% primeBits 8192 8241152 sieveRows flagsBase
def tab1006 : ℕ := eval% bytePrefixes bits1006 0 1024
theorem raw1006 : primeBits 8192 8241152 sieveRows flagsBase=bits1006 := by decide +kernel
theorem tabs1006 : tab1006=bytePrefixes bits1006 0 1024 := by decide +kernel
def leaf1006 : CountRange 8241152 8249344 554925 555439 := by
  apply makeRange (bytes:=1024) (mask:=bits1006) (tab:=tab1006) _ tabs1006 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8241152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1006
def bits1007 : ℕ := eval% primeBits 8192 8249344 sieveRows flagsBase
def tab1007 : ℕ := eval% bytePrefixes bits1007 0 1024
theorem raw1007 : primeBits 8192 8249344 sieveRows flagsBase=bits1007 := by decide +kernel
theorem tabs1007 : tab1007=bytePrefixes bits1007 0 1024 := by decide +kernel
def leaf1007 : CountRange 8249344 8257536 555439 555941 := by
  apply makeRange (bytes:=1024) (mask:=bits1007) (tab:=tab1007) _ tabs1007 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8249344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1007
def bits1008 : ℕ := eval% primeBits 8192 8257536 sieveRows flagsBase
def tab1008 : ℕ := eval% bytePrefixes bits1008 0 1024
theorem raw1008 : primeBits 8192 8257536 sieveRows flagsBase=bits1008 := by decide +kernel
theorem tabs1008 : tab1008=bytePrefixes bits1008 0 1024 := by decide +kernel
def leaf1008 : CountRange 8257536 8265728 555941 556442 := by
  apply makeRange (bytes:=1024) (mask:=bits1008) (tab:=tab1008) _ tabs1008 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8257536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1008
def bits1009 : ℕ := eval% primeBits 8192 8265728 sieveRows flagsBase
def tab1009 : ℕ := eval% bytePrefixes bits1009 0 1024
theorem raw1009 : primeBits 8192 8265728 sieveRows flagsBase=bits1009 := by decide +kernel
theorem tabs1009 : tab1009=bytePrefixes bits1009 0 1024 := by decide +kernel
def leaf1009 : CountRange 8265728 8273920 556442 556957 := by
  apply makeRange (bytes:=1024) (mask:=bits1009) (tab:=tab1009) _ tabs1009 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8265728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1009
def bits1010 : ℕ := eval% primeBits 8192 8273920 sieveRows flagsBase
def tab1010 : ℕ := eval% bytePrefixes bits1010 0 1024
theorem raw1010 : primeBits 8192 8273920 sieveRows flagsBase=bits1010 := by decide +kernel
theorem tabs1010 : tab1010=bytePrefixes bits1010 0 1024 := by decide +kernel
def leaf1010 : CountRange 8273920 8282112 556957 557478 := by
  apply makeRange (bytes:=1024) (mask:=bits1010) (tab:=tab1010) _ tabs1010 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8273920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1010
def bits1011 : ℕ := eval% primeBits 8192 8282112 sieveRows flagsBase
def tab1011 : ℕ := eval% bytePrefixes bits1011 0 1024
theorem raw1011 : primeBits 8192 8282112 sieveRows flagsBase=bits1011 := by decide +kernel
theorem tabs1011 : tab1011=bytePrefixes bits1011 0 1024 := by decide +kernel
def leaf1011 : CountRange 8282112 8290304 557478 557991 := by
  apply makeRange (bytes:=1024) (mask:=bits1011) (tab:=tab1011) _ tabs1011 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8282112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1011
def bits1012 : ℕ := eval% primeBits 8192 8290304 sieveRows flagsBase
def tab1012 : ℕ := eval% bytePrefixes bits1012 0 1024
theorem raw1012 : primeBits 8192 8290304 sieveRows flagsBase=bits1012 := by decide +kernel
theorem tabs1012 : tab1012=bytePrefixes bits1012 0 1024 := by decide +kernel
def leaf1012 : CountRange 8290304 8298496 557991 558507 := by
  apply makeRange (bytes:=1024) (mask:=bits1012) (tab:=tab1012) _ tabs1012 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8290304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1012
def bits1013 : ℕ := eval% primeBits 8192 8298496 sieveRows flagsBase
def tab1013 : ℕ := eval% bytePrefixes bits1013 0 1024
theorem raw1013 : primeBits 8192 8298496 sieveRows flagsBase=bits1013 := by decide +kernel
theorem tabs1013 : tab1013=bytePrefixes bits1013 0 1024 := by decide +kernel
def leaf1013 : CountRange 8298496 8306688 558507 559035 := by
  apply makeRange (bytes:=1024) (mask:=bits1013) (tab:=tab1013) _ tabs1013 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8298496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1013
def bits1014 : ℕ := eval% primeBits 8192 8306688 sieveRows flagsBase
def tab1014 : ℕ := eval% bytePrefixes bits1014 0 1024
theorem raw1014 : primeBits 8192 8306688 sieveRows flagsBase=bits1014 := by decide +kernel
theorem tabs1014 : tab1014=bytePrefixes bits1014 0 1024 := by decide +kernel
def leaf1014 : CountRange 8306688 8314880 559035 559543 := by
  apply makeRange (bytes:=1024) (mask:=bits1014) (tab:=tab1014) _ tabs1014 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8306688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1014
def bits1015 : ℕ := eval% primeBits 8192 8314880 sieveRows flagsBase
def tab1015 : ℕ := eval% bytePrefixes bits1015 0 1024
theorem raw1015 : primeBits 8192 8314880 sieveRows flagsBase=bits1015 := by decide +kernel
theorem tabs1015 : tab1015=bytePrefixes bits1015 0 1024 := by decide +kernel
def leaf1015 : CountRange 8314880 8323072 559543 560059 := by
  apply makeRange (bytes:=1024) (mask:=bits1015) (tab:=tab1015) _ tabs1015 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8314880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1015
def bits1016 : ℕ := eval% primeBits 8192 8323072 sieveRows flagsBase
def tab1016 : ℕ := eval% bytePrefixes bits1016 0 1024
theorem raw1016 : primeBits 8192 8323072 sieveRows flagsBase=bits1016 := by decide +kernel
theorem tabs1016 : tab1016=bytePrefixes bits1016 0 1024 := by decide +kernel
def leaf1016 : CountRange 8323072 8331264 560059 560562 := by
  apply makeRange (bytes:=1024) (mask:=bits1016) (tab:=tab1016) _ tabs1016 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8323072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1016
def bits1017 : ℕ := eval% primeBits 8192 8331264 sieveRows flagsBase
def tab1017 : ℕ := eval% bytePrefixes bits1017 0 1024
theorem raw1017 : primeBits 8192 8331264 sieveRows flagsBase=bits1017 := by decide +kernel
theorem tabs1017 : tab1017=bytePrefixes bits1017 0 1024 := by decide +kernel
def leaf1017 : CountRange 8331264 8339456 560562 561070 := by
  apply makeRange (bytes:=1024) (mask:=bits1017) (tab:=tab1017) _ tabs1017 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8331264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1017
def bits1018 : ℕ := eval% primeBits 8192 8339456 sieveRows flagsBase
def tab1018 : ℕ := eval% bytePrefixes bits1018 0 1024
theorem raw1018 : primeBits 8192 8339456 sieveRows flagsBase=bits1018 := by decide +kernel
theorem tabs1018 : tab1018=bytePrefixes bits1018 0 1024 := by decide +kernel
def leaf1018 : CountRange 8339456 8347648 561070 561612 := by
  apply makeRange (bytes:=1024) (mask:=bits1018) (tab:=tab1018) _ tabs1018 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8339456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1018
def bits1019 : ℕ := eval% primeBits 8192 8347648 sieveRows flagsBase
def tab1019 : ℕ := eval% bytePrefixes bits1019 0 1024
theorem raw1019 : primeBits 8192 8347648 sieveRows flagsBase=bits1019 := by decide +kernel
theorem tabs1019 : tab1019=bytePrefixes bits1019 0 1024 := by decide +kernel
def leaf1019 : CountRange 8347648 8355840 561612 562129 := by
  apply makeRange (bytes:=1024) (mask:=bits1019) (tab:=tab1019) _ tabs1019 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8347648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1019
def bits1020 : ℕ := eval% primeBits 8192 8355840 sieveRows flagsBase
def tab1020 : ℕ := eval% bytePrefixes bits1020 0 1024
theorem raw1020 : primeBits 8192 8355840 sieveRows flagsBase=bits1020 := by decide +kernel
theorem tabs1020 : tab1020=bytePrefixes bits1020 0 1024 := by decide +kernel
def leaf1020 : CountRange 8355840 8364032 562129 562620 := by
  apply makeRange (bytes:=1024) (mask:=bits1020) (tab:=tab1020) _ tabs1020 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8355840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1020
def bits1021 : ℕ := eval% primeBits 8192 8364032 sieveRows flagsBase
def tab1021 : ℕ := eval% bytePrefixes bits1021 0 1024
theorem raw1021 : primeBits 8192 8364032 sieveRows flagsBase=bits1021 := by decide +kernel
theorem tabs1021 : tab1021=bytePrefixes bits1021 0 1024 := by decide +kernel
def leaf1021 : CountRange 8364032 8372224 562620 563125 := by
  apply makeRange (bytes:=1024) (mask:=bits1021) (tab:=tab1021) _ tabs1021 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8364032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1021
def bits1022 : ℕ := eval% primeBits 8192 8372224 sieveRows flagsBase
def tab1022 : ℕ := eval% bytePrefixes bits1022 0 1024
theorem raw1022 : primeBits 8192 8372224 sieveRows flagsBase=bits1022 := by decide +kernel
theorem tabs1022 : tab1022=bytePrefixes bits1022 0 1024 := by decide +kernel
def leaf1022 : CountRange 8372224 8380416 563125 563652 := by
  apply makeRange (bytes:=1024) (mask:=bits1022) (tab:=tab1022) _ tabs1022 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8372224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1022
def bits1023 : ℕ := eval% primeBits 8192 8380416 sieveRows flagsBase
def tab1023 : ℕ := eval% bytePrefixes bits1023 0 1024
theorem raw1023 : primeBits 8192 8380416 sieveRows flagsBase=bits1023 := by decide +kernel
theorem tabs1023 : tab1023=bytePrefixes bits1023 0 1024 := by decide +kernel
def leaf1023 : CountRange 8380416 8388608 563652 564163 := by
  apply makeRange (bytes:=1024) (mask:=bits1023) (tab:=tab1023) _ tabs1023 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8380416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1023
def group31 : CountRange 8126464 8388608 547712 564163 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf992 leaf993) (joinRange leaf994 leaf995)) (joinRange (joinRange leaf996 leaf997) (joinRange leaf998 leaf999))) (joinRange (joinRange (joinRange leaf1000 leaf1001) (joinRange leaf1002 leaf1003)) (joinRange (joinRange leaf1004 leaf1005) (joinRange leaf1006 leaf1007)))) (joinRange (joinRange (joinRange (joinRange leaf1008 leaf1009) (joinRange leaf1010 leaf1011)) (joinRange (joinRange leaf1012 leaf1013) (joinRange leaf1014 leaf1015))) (joinRange (joinRange (joinRange leaf1016 leaf1017) (joinRange leaf1018 leaf1019)) (joinRange (joinRange leaf1020 leaf1021) (joinRange leaf1022 leaf1023)))))
end FiroozCount.R11
