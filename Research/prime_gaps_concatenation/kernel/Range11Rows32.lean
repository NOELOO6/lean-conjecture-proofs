import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1024 : ℕ := eval% primeBits 8192 8388608 sieveRows flagsBase
def tab1024 : ℕ := eval% bytePrefixes bits1024 0 1024
theorem raw1024 : primeBits 8192 8388608 sieveRows flagsBase=bits1024 := by decide +kernel
theorem tabs1024 : tab1024=bytePrefixes bits1024 0 1024 := by decide +kernel
def leaf1024 : CountRange 8388608 8396800 564163 564678 := by
  apply makeRange (bytes:=1024) (mask:=bits1024) (tab:=tab1024) _ tabs1024 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8388608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1024
def bits1025 : ℕ := eval% primeBits 8192 8396800 sieveRows flagsBase
def tab1025 : ℕ := eval% bytePrefixes bits1025 0 1024
theorem raw1025 : primeBits 8192 8396800 sieveRows flagsBase=bits1025 := by decide +kernel
theorem tabs1025 : tab1025=bytePrefixes bits1025 0 1024 := by decide +kernel
def leaf1025 : CountRange 8396800 8404992 564678 565183 := by
  apply makeRange (bytes:=1024) (mask:=bits1025) (tab:=tab1025) _ tabs1025 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8396800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1025
def bits1026 : ℕ := eval% primeBits 8192 8404992 sieveRows flagsBase
def tab1026 : ℕ := eval% bytePrefixes bits1026 0 1024
theorem raw1026 : primeBits 8192 8404992 sieveRows flagsBase=bits1026 := by decide +kernel
theorem tabs1026 : tab1026=bytePrefixes bits1026 0 1024 := by decide +kernel
def leaf1026 : CountRange 8404992 8413184 565183 565705 := by
  apply makeRange (bytes:=1024) (mask:=bits1026) (tab:=tab1026) _ tabs1026 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8404992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1026
def bits1027 : ℕ := eval% primeBits 8192 8413184 sieveRows flagsBase
def tab1027 : ℕ := eval% bytePrefixes bits1027 0 1024
theorem raw1027 : primeBits 8192 8413184 sieveRows flagsBase=bits1027 := by decide +kernel
theorem tabs1027 : tab1027=bytePrefixes bits1027 0 1024 := by decide +kernel
def leaf1027 : CountRange 8413184 8421376 565705 566214 := by
  apply makeRange (bytes:=1024) (mask:=bits1027) (tab:=tab1027) _ tabs1027 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8413184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1027
def bits1028 : ℕ := eval% primeBits 8192 8421376 sieveRows flagsBase
def tab1028 : ℕ := eval% bytePrefixes bits1028 0 1024
theorem raw1028 : primeBits 8192 8421376 sieveRows flagsBase=bits1028 := by decide +kernel
theorem tabs1028 : tab1028=bytePrefixes bits1028 0 1024 := by decide +kernel
def leaf1028 : CountRange 8421376 8429568 566214 566715 := by
  apply makeRange (bytes:=1024) (mask:=bits1028) (tab:=tab1028) _ tabs1028 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8421376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1028
def bits1029 : ℕ := eval% primeBits 8192 8429568 sieveRows flagsBase
def tab1029 : ℕ := eval% bytePrefixes bits1029 0 1024
theorem raw1029 : primeBits 8192 8429568 sieveRows flagsBase=bits1029 := by decide +kernel
theorem tabs1029 : tab1029=bytePrefixes bits1029 0 1024 := by decide +kernel
def leaf1029 : CountRange 8429568 8437760 566715 567228 := by
  apply makeRange (bytes:=1024) (mask:=bits1029) (tab:=tab1029) _ tabs1029 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8429568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1029
def bits1030 : ℕ := eval% primeBits 8192 8437760 sieveRows flagsBase
def tab1030 : ℕ := eval% bytePrefixes bits1030 0 1024
theorem raw1030 : primeBits 8192 8437760 sieveRows flagsBase=bits1030 := by decide +kernel
theorem tabs1030 : tab1030=bytePrefixes bits1030 0 1024 := by decide +kernel
def leaf1030 : CountRange 8437760 8445952 567228 567711 := by
  apply makeRange (bytes:=1024) (mask:=bits1030) (tab:=tab1030) _ tabs1030 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8437760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1030
def bits1031 : ℕ := eval% primeBits 8192 8445952 sieveRows flagsBase
def tab1031 : ℕ := eval% bytePrefixes bits1031 0 1024
theorem raw1031 : primeBits 8192 8445952 sieveRows flagsBase=bits1031 := by decide +kernel
theorem tabs1031 : tab1031=bytePrefixes bits1031 0 1024 := by decide +kernel
def leaf1031 : CountRange 8445952 8454144 567711 568234 := by
  apply makeRange (bytes:=1024) (mask:=bits1031) (tab:=tab1031) _ tabs1031 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8445952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1031
def bits1032 : ℕ := eval% primeBits 8192 8454144 sieveRows flagsBase
def tab1032 : ℕ := eval% bytePrefixes bits1032 0 1024
theorem raw1032 : primeBits 8192 8454144 sieveRows flagsBase=bits1032 := by decide +kernel
theorem tabs1032 : tab1032=bytePrefixes bits1032 0 1024 := by decide +kernel
def leaf1032 : CountRange 8454144 8462336 568234 568755 := by
  apply makeRange (bytes:=1024) (mask:=bits1032) (tab:=tab1032) _ tabs1032 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8454144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1032
def bits1033 : ℕ := eval% primeBits 8192 8462336 sieveRows flagsBase
def tab1033 : ℕ := eval% bytePrefixes bits1033 0 1024
theorem raw1033 : primeBits 8192 8462336 sieveRows flagsBase=bits1033 := by decide +kernel
theorem tabs1033 : tab1033=bytePrefixes bits1033 0 1024 := by decide +kernel
def leaf1033 : CountRange 8462336 8470528 568755 569251 := by
  apply makeRange (bytes:=1024) (mask:=bits1033) (tab:=tab1033) _ tabs1033 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8462336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1033
def bits1034 : ℕ := eval% primeBits 8192 8470528 sieveRows flagsBase
def tab1034 : ℕ := eval% bytePrefixes bits1034 0 1024
theorem raw1034 : primeBits 8192 8470528 sieveRows flagsBase=bits1034 := by decide +kernel
theorem tabs1034 : tab1034=bytePrefixes bits1034 0 1024 := by decide +kernel
def leaf1034 : CountRange 8470528 8478720 569251 569770 := by
  apply makeRange (bytes:=1024) (mask:=bits1034) (tab:=tab1034) _ tabs1034 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8470528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1034
def bits1035 : ℕ := eval% primeBits 8192 8478720 sieveRows flagsBase
def tab1035 : ℕ := eval% bytePrefixes bits1035 0 1024
theorem raw1035 : primeBits 8192 8478720 sieveRows flagsBase=bits1035 := by decide +kernel
theorem tabs1035 : tab1035=bytePrefixes bits1035 0 1024 := by decide +kernel
def leaf1035 : CountRange 8478720 8486912 569770 570304 := by
  apply makeRange (bytes:=1024) (mask:=bits1035) (tab:=tab1035) _ tabs1035 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8478720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1035
def bits1036 : ℕ := eval% primeBits 8192 8486912 sieveRows flagsBase
def tab1036 : ℕ := eval% bytePrefixes bits1036 0 1024
theorem raw1036 : primeBits 8192 8486912 sieveRows flagsBase=bits1036 := by decide +kernel
theorem tabs1036 : tab1036=bytePrefixes bits1036 0 1024 := by decide +kernel
def leaf1036 : CountRange 8486912 8495104 570304 570823 := by
  apply makeRange (bytes:=1024) (mask:=bits1036) (tab:=tab1036) _ tabs1036 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8486912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1036
def bits1037 : ℕ := eval% primeBits 8192 8495104 sieveRows flagsBase
def tab1037 : ℕ := eval% bytePrefixes bits1037 0 1024
theorem raw1037 : primeBits 8192 8495104 sieveRows flagsBase=bits1037 := by decide +kernel
theorem tabs1037 : tab1037=bytePrefixes bits1037 0 1024 := by decide +kernel
def leaf1037 : CountRange 8495104 8503296 570823 571334 := by
  apply makeRange (bytes:=1024) (mask:=bits1037) (tab:=tab1037) _ tabs1037 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8495104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1037
def bits1038 : ℕ := eval% primeBits 8192 8503296 sieveRows flagsBase
def tab1038 : ℕ := eval% bytePrefixes bits1038 0 1024
theorem raw1038 : primeBits 8192 8503296 sieveRows flagsBase=bits1038 := by decide +kernel
theorem tabs1038 : tab1038=bytePrefixes bits1038 0 1024 := by decide +kernel
def leaf1038 : CountRange 8503296 8511488 571334 571848 := by
  apply makeRange (bytes:=1024) (mask:=bits1038) (tab:=tab1038) _ tabs1038 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8503296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1038
def bits1039 : ℕ := eval% primeBits 8192 8511488 sieveRows flagsBase
def tab1039 : ℕ := eval% bytePrefixes bits1039 0 1024
theorem raw1039 : primeBits 8192 8511488 sieveRows flagsBase=bits1039 := by decide +kernel
theorem tabs1039 : tab1039=bytePrefixes bits1039 0 1024 := by decide +kernel
def leaf1039 : CountRange 8511488 8519680 571848 572365 := by
  apply makeRange (bytes:=1024) (mask:=bits1039) (tab:=tab1039) _ tabs1039 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8511488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1039
def bits1040 : ℕ := eval% primeBits 8192 8519680 sieveRows flagsBase
def tab1040 : ℕ := eval% bytePrefixes bits1040 0 1024
theorem raw1040 : primeBits 8192 8519680 sieveRows flagsBase=bits1040 := by decide +kernel
theorem tabs1040 : tab1040=bytePrefixes bits1040 0 1024 := by decide +kernel
def leaf1040 : CountRange 8519680 8527872 572365 572911 := by
  apply makeRange (bytes:=1024) (mask:=bits1040) (tab:=tab1040) _ tabs1040 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8519680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1040
def bits1041 : ℕ := eval% primeBits 8192 8527872 sieveRows flagsBase
def tab1041 : ℕ := eval% bytePrefixes bits1041 0 1024
theorem raw1041 : primeBits 8192 8527872 sieveRows flagsBase=bits1041 := by decide +kernel
theorem tabs1041 : tab1041=bytePrefixes bits1041 0 1024 := by decide +kernel
def leaf1041 : CountRange 8527872 8536064 572911 573414 := by
  apply makeRange (bytes:=1024) (mask:=bits1041) (tab:=tab1041) _ tabs1041 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8527872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1041
def bits1042 : ℕ := eval% primeBits 8192 8536064 sieveRows flagsBase
def tab1042 : ℕ := eval% bytePrefixes bits1042 0 1024
theorem raw1042 : primeBits 8192 8536064 sieveRows flagsBase=bits1042 := by decide +kernel
theorem tabs1042 : tab1042=bytePrefixes bits1042 0 1024 := by decide +kernel
def leaf1042 : CountRange 8536064 8544256 573414 573936 := by
  apply makeRange (bytes:=1024) (mask:=bits1042) (tab:=tab1042) _ tabs1042 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8536064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1042
def bits1043 : ℕ := eval% primeBits 8192 8544256 sieveRows flagsBase
def tab1043 : ℕ := eval% bytePrefixes bits1043 0 1024
theorem raw1043 : primeBits 8192 8544256 sieveRows flagsBase=bits1043 := by decide +kernel
theorem tabs1043 : tab1043=bytePrefixes bits1043 0 1024 := by decide +kernel
def leaf1043 : CountRange 8544256 8552448 573936 574442 := by
  apply makeRange (bytes:=1024) (mask:=bits1043) (tab:=tab1043) _ tabs1043 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8544256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1043
def bits1044 : ℕ := eval% primeBits 8192 8552448 sieveRows flagsBase
def tab1044 : ℕ := eval% bytePrefixes bits1044 0 1024
theorem raw1044 : primeBits 8192 8552448 sieveRows flagsBase=bits1044 := by decide +kernel
theorem tabs1044 : tab1044=bytePrefixes bits1044 0 1024 := by decide +kernel
def leaf1044 : CountRange 8552448 8560640 574442 574955 := by
  apply makeRange (bytes:=1024) (mask:=bits1044) (tab:=tab1044) _ tabs1044 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8552448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1044
def bits1045 : ℕ := eval% primeBits 8192 8560640 sieveRows flagsBase
def tab1045 : ℕ := eval% bytePrefixes bits1045 0 1024
theorem raw1045 : primeBits 8192 8560640 sieveRows flagsBase=bits1045 := by decide +kernel
theorem tabs1045 : tab1045=bytePrefixes bits1045 0 1024 := by decide +kernel
def leaf1045 : CountRange 8560640 8568832 574955 575460 := by
  apply makeRange (bytes:=1024) (mask:=bits1045) (tab:=tab1045) _ tabs1045 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8560640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1045
def bits1046 : ℕ := eval% primeBits 8192 8568832 sieveRows flagsBase
def tab1046 : ℕ := eval% bytePrefixes bits1046 0 1024
theorem raw1046 : primeBits 8192 8568832 sieveRows flagsBase=bits1046 := by decide +kernel
theorem tabs1046 : tab1046=bytePrefixes bits1046 0 1024 := by decide +kernel
def leaf1046 : CountRange 8568832 8577024 575460 576008 := by
  apply makeRange (bytes:=1024) (mask:=bits1046) (tab:=tab1046) _ tabs1046 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8568832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1046
def bits1047 : ℕ := eval% primeBits 8192 8577024 sieveRows flagsBase
def tab1047 : ℕ := eval% bytePrefixes bits1047 0 1024
theorem raw1047 : primeBits 8192 8577024 sieveRows flagsBase=bits1047 := by decide +kernel
theorem tabs1047 : tab1047=bytePrefixes bits1047 0 1024 := by decide +kernel
def leaf1047 : CountRange 8577024 8585216 576008 576520 := by
  apply makeRange (bytes:=1024) (mask:=bits1047) (tab:=tab1047) _ tabs1047 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8577024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1047
def bits1048 : ℕ := eval% primeBits 8192 8585216 sieveRows flagsBase
def tab1048 : ℕ := eval% bytePrefixes bits1048 0 1024
theorem raw1048 : primeBits 8192 8585216 sieveRows flagsBase=bits1048 := by decide +kernel
theorem tabs1048 : tab1048=bytePrefixes bits1048 0 1024 := by decide +kernel
def leaf1048 : CountRange 8585216 8593408 576520 577033 := by
  apply makeRange (bytes:=1024) (mask:=bits1048) (tab:=tab1048) _ tabs1048 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8585216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1048
def bits1049 : ℕ := eval% primeBits 8192 8593408 sieveRows flagsBase
def tab1049 : ℕ := eval% bytePrefixes bits1049 0 1024
theorem raw1049 : primeBits 8192 8593408 sieveRows flagsBase=bits1049 := by decide +kernel
theorem tabs1049 : tab1049=bytePrefixes bits1049 0 1024 := by decide +kernel
def leaf1049 : CountRange 8593408 8601600 577033 577541 := by
  apply makeRange (bytes:=1024) (mask:=bits1049) (tab:=tab1049) _ tabs1049 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8593408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1049
def bits1050 : ℕ := eval% primeBits 8192 8601600 sieveRows flagsBase
def tab1050 : ℕ := eval% bytePrefixes bits1050 0 1024
theorem raw1050 : primeBits 8192 8601600 sieveRows flagsBase=bits1050 := by decide +kernel
theorem tabs1050 : tab1050=bytePrefixes bits1050 0 1024 := by decide +kernel
def leaf1050 : CountRange 8601600 8609792 577541 578068 := by
  apply makeRange (bytes:=1024) (mask:=bits1050) (tab:=tab1050) _ tabs1050 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8601600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1050
def bits1051 : ℕ := eval% primeBits 8192 8609792 sieveRows flagsBase
def tab1051 : ℕ := eval% bytePrefixes bits1051 0 1024
theorem raw1051 : primeBits 8192 8609792 sieveRows flagsBase=bits1051 := by decide +kernel
theorem tabs1051 : tab1051=bytePrefixes bits1051 0 1024 := by decide +kernel
def leaf1051 : CountRange 8609792 8617984 578068 578580 := by
  apply makeRange (bytes:=1024) (mask:=bits1051) (tab:=tab1051) _ tabs1051 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8609792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1051
def bits1052 : ℕ := eval% primeBits 8192 8617984 sieveRows flagsBase
def tab1052 : ℕ := eval% bytePrefixes bits1052 0 1024
theorem raw1052 : primeBits 8192 8617984 sieveRows flagsBase=bits1052 := by decide +kernel
theorem tabs1052 : tab1052=bytePrefixes bits1052 0 1024 := by decide +kernel
def leaf1052 : CountRange 8617984 8626176 578580 579094 := by
  apply makeRange (bytes:=1024) (mask:=bits1052) (tab:=tab1052) _ tabs1052 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8617984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1052
def bits1053 : ℕ := eval% primeBits 8192 8626176 sieveRows flagsBase
def tab1053 : ℕ := eval% bytePrefixes bits1053 0 1024
theorem raw1053 : primeBits 8192 8626176 sieveRows flagsBase=bits1053 := by decide +kernel
theorem tabs1053 : tab1053=bytePrefixes bits1053 0 1024 := by decide +kernel
def leaf1053 : CountRange 8626176 8634368 579094 579591 := by
  apply makeRange (bytes:=1024) (mask:=bits1053) (tab:=tab1053) _ tabs1053 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8626176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1053
def bits1054 : ℕ := eval% primeBits 8192 8634368 sieveRows flagsBase
def tab1054 : ℕ := eval% bytePrefixes bits1054 0 1024
theorem raw1054 : primeBits 8192 8634368 sieveRows flagsBase=bits1054 := by decide +kernel
theorem tabs1054 : tab1054=bytePrefixes bits1054 0 1024 := by decide +kernel
def leaf1054 : CountRange 8634368 8642560 579591 580118 := by
  apply makeRange (bytes:=1024) (mask:=bits1054) (tab:=tab1054) _ tabs1054 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8634368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1054
def bits1055 : ℕ := eval% primeBits 8192 8642560 sieveRows flagsBase
def tab1055 : ℕ := eval% bytePrefixes bits1055 0 1024
theorem raw1055 : primeBits 8192 8642560 sieveRows flagsBase=bits1055 := by decide +kernel
theorem tabs1055 : tab1055=bytePrefixes bits1055 0 1024 := by decide +kernel
def leaf1055 : CountRange 8642560 8650752 580118 580619 := by
  apply makeRange (bytes:=1024) (mask:=bits1055) (tab:=tab1055) _ tabs1055 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8642560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1055
def group32 : CountRange 8388608 8650752 564163 580619 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1024 leaf1025) (joinRange leaf1026 leaf1027)) (joinRange (joinRange leaf1028 leaf1029) (joinRange leaf1030 leaf1031))) (joinRange (joinRange (joinRange leaf1032 leaf1033) (joinRange leaf1034 leaf1035)) (joinRange (joinRange leaf1036 leaf1037) (joinRange leaf1038 leaf1039)))) (joinRange (joinRange (joinRange (joinRange leaf1040 leaf1041) (joinRange leaf1042 leaf1043)) (joinRange (joinRange leaf1044 leaf1045) (joinRange leaf1046 leaf1047))) (joinRange (joinRange (joinRange leaf1048 leaf1049) (joinRange leaf1050 leaf1051)) (joinRange (joinRange leaf1052 leaf1053) (joinRange leaf1054 leaf1055)))))
end FiroozCount.R11
