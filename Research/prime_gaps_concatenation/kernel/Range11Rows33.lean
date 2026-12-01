import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1056 : ℕ := eval% primeBits 8192 8650752 sieveRows flagsBase
def tab1056 : ℕ := eval% bytePrefixes bits1056 0 1024
theorem raw1056 : primeBits 8192 8650752 sieveRows flagsBase=bits1056 := by decide +kernel
theorem tabs1056 : tab1056=bytePrefixes bits1056 0 1024 := by decide +kernel
def leaf1056 : CountRange 8650752 8658944 580619 581150 := by
  apply makeRange (bytes:=1024) (mask:=bits1056) (tab:=tab1056) _ tabs1056 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8650752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1056
def bits1057 : ℕ := eval% primeBits 8192 8658944 sieveRows flagsBase
def tab1057 : ℕ := eval% bytePrefixes bits1057 0 1024
theorem raw1057 : primeBits 8192 8658944 sieveRows flagsBase=bits1057 := by decide +kernel
theorem tabs1057 : tab1057=bytePrefixes bits1057 0 1024 := by decide +kernel
def leaf1057 : CountRange 8658944 8667136 581150 581656 := by
  apply makeRange (bytes:=1024) (mask:=bits1057) (tab:=tab1057) _ tabs1057 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8658944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1057
def bits1058 : ℕ := eval% primeBits 8192 8667136 sieveRows flagsBase
def tab1058 : ℕ := eval% bytePrefixes bits1058 0 1024
theorem raw1058 : primeBits 8192 8667136 sieveRows flagsBase=bits1058 := by decide +kernel
theorem tabs1058 : tab1058=bytePrefixes bits1058 0 1024 := by decide +kernel
def leaf1058 : CountRange 8667136 8675328 581656 582164 := by
  apply makeRange (bytes:=1024) (mask:=bits1058) (tab:=tab1058) _ tabs1058 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8667136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1058
def bits1059 : ℕ := eval% primeBits 8192 8675328 sieveRows flagsBase
def tab1059 : ℕ := eval% bytePrefixes bits1059 0 1024
theorem raw1059 : primeBits 8192 8675328 sieveRows flagsBase=bits1059 := by decide +kernel
theorem tabs1059 : tab1059=bytePrefixes bits1059 0 1024 := by decide +kernel
def leaf1059 : CountRange 8675328 8683520 582164 582667 := by
  apply makeRange (bytes:=1024) (mask:=bits1059) (tab:=tab1059) _ tabs1059 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8675328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1059
def bits1060 : ℕ := eval% primeBits 8192 8683520 sieveRows flagsBase
def tab1060 : ℕ := eval% bytePrefixes bits1060 0 1024
theorem raw1060 : primeBits 8192 8683520 sieveRows flagsBase=bits1060 := by decide +kernel
theorem tabs1060 : tab1060=bytePrefixes bits1060 0 1024 := by decide +kernel
def leaf1060 : CountRange 8683520 8691712 582667 583192 := by
  apply makeRange (bytes:=1024) (mask:=bits1060) (tab:=tab1060) _ tabs1060 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8683520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1060
def bits1061 : ℕ := eval% primeBits 8192 8691712 sieveRows flagsBase
def tab1061 : ℕ := eval% bytePrefixes bits1061 0 1024
theorem raw1061 : primeBits 8192 8691712 sieveRows flagsBase=bits1061 := by decide +kernel
theorem tabs1061 : tab1061=bytePrefixes bits1061 0 1024 := by decide +kernel
def leaf1061 : CountRange 8691712 8699904 583192 583706 := by
  apply makeRange (bytes:=1024) (mask:=bits1061) (tab:=tab1061) _ tabs1061 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8691712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1061
def bits1062 : ℕ := eval% primeBits 8192 8699904 sieveRows flagsBase
def tab1062 : ℕ := eval% bytePrefixes bits1062 0 1024
theorem raw1062 : primeBits 8192 8699904 sieveRows flagsBase=bits1062 := by decide +kernel
theorem tabs1062 : tab1062=bytePrefixes bits1062 0 1024 := by decide +kernel
def leaf1062 : CountRange 8699904 8708096 583706 584231 := by
  apply makeRange (bytes:=1024) (mask:=bits1062) (tab:=tab1062) _ tabs1062 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8699904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1062
def bits1063 : ℕ := eval% primeBits 8192 8708096 sieveRows flagsBase
def tab1063 : ℕ := eval% bytePrefixes bits1063 0 1024
theorem raw1063 : primeBits 8192 8708096 sieveRows flagsBase=bits1063 := by decide +kernel
theorem tabs1063 : tab1063=bytePrefixes bits1063 0 1024 := by decide +kernel
def leaf1063 : CountRange 8708096 8716288 584231 584751 := by
  apply makeRange (bytes:=1024) (mask:=bits1063) (tab:=tab1063) _ tabs1063 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8708096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1063
def bits1064 : ℕ := eval% primeBits 8192 8716288 sieveRows flagsBase
def tab1064 : ℕ := eval% bytePrefixes bits1064 0 1024
theorem raw1064 : primeBits 8192 8716288 sieveRows flagsBase=bits1064 := by decide +kernel
theorem tabs1064 : tab1064=bytePrefixes bits1064 0 1024 := by decide +kernel
def leaf1064 : CountRange 8716288 8724480 584751 585267 := by
  apply makeRange (bytes:=1024) (mask:=bits1064) (tab:=tab1064) _ tabs1064 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8716288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1064
def bits1065 : ℕ := eval% primeBits 8192 8724480 sieveRows flagsBase
def tab1065 : ℕ := eval% bytePrefixes bits1065 0 1024
theorem raw1065 : primeBits 8192 8724480 sieveRows flagsBase=bits1065 := by decide +kernel
theorem tabs1065 : tab1065=bytePrefixes bits1065 0 1024 := by decide +kernel
def leaf1065 : CountRange 8724480 8732672 585267 585791 := by
  apply makeRange (bytes:=1024) (mask:=bits1065) (tab:=tab1065) _ tabs1065 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8724480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1065
def bits1066 : ℕ := eval% primeBits 8192 8732672 sieveRows flagsBase
def tab1066 : ℕ := eval% bytePrefixes bits1066 0 1024
theorem raw1066 : primeBits 8192 8732672 sieveRows flagsBase=bits1066 := by decide +kernel
theorem tabs1066 : tab1066=bytePrefixes bits1066 0 1024 := by decide +kernel
def leaf1066 : CountRange 8732672 8740864 585791 586294 := by
  apply makeRange (bytes:=1024) (mask:=bits1066) (tab:=tab1066) _ tabs1066 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8732672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1066
def bits1067 : ℕ := eval% primeBits 8192 8740864 sieveRows flagsBase
def tab1067 : ℕ := eval% bytePrefixes bits1067 0 1024
theorem raw1067 : primeBits 8192 8740864 sieveRows flagsBase=bits1067 := by decide +kernel
theorem tabs1067 : tab1067=bytePrefixes bits1067 0 1024 := by decide +kernel
def leaf1067 : CountRange 8740864 8749056 586294 586799 := by
  apply makeRange (bytes:=1024) (mask:=bits1067) (tab:=tab1067) _ tabs1067 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8740864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1067
def bits1068 : ℕ := eval% primeBits 8192 8749056 sieveRows flagsBase
def tab1068 : ℕ := eval% bytePrefixes bits1068 0 1024
theorem raw1068 : primeBits 8192 8749056 sieveRows flagsBase=bits1068 := by decide +kernel
theorem tabs1068 : tab1068=bytePrefixes bits1068 0 1024 := by decide +kernel
def leaf1068 : CountRange 8749056 8757248 586799 587312 := by
  apply makeRange (bytes:=1024) (mask:=bits1068) (tab:=tab1068) _ tabs1068 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8749056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1068
def bits1069 : ℕ := eval% primeBits 8192 8757248 sieveRows flagsBase
def tab1069 : ℕ := eval% bytePrefixes bits1069 0 1024
theorem raw1069 : primeBits 8192 8757248 sieveRows flagsBase=bits1069 := by decide +kernel
theorem tabs1069 : tab1069=bytePrefixes bits1069 0 1024 := by decide +kernel
def leaf1069 : CountRange 8757248 8765440 587312 587845 := by
  apply makeRange (bytes:=1024) (mask:=bits1069) (tab:=tab1069) _ tabs1069 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8757248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1069
def bits1070 : ℕ := eval% primeBits 8192 8765440 sieveRows flagsBase
def tab1070 : ℕ := eval% bytePrefixes bits1070 0 1024
theorem raw1070 : primeBits 8192 8765440 sieveRows flagsBase=bits1070 := by decide +kernel
theorem tabs1070 : tab1070=bytePrefixes bits1070 0 1024 := by decide +kernel
def leaf1070 : CountRange 8765440 8773632 587845 588359 := by
  apply makeRange (bytes:=1024) (mask:=bits1070) (tab:=tab1070) _ tabs1070 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8765440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1070
def bits1071 : ℕ := eval% primeBits 8192 8773632 sieveRows flagsBase
def tab1071 : ℕ := eval% bytePrefixes bits1071 0 1024
theorem raw1071 : primeBits 8192 8773632 sieveRows flagsBase=bits1071 := by decide +kernel
theorem tabs1071 : tab1071=bytePrefixes bits1071 0 1024 := by decide +kernel
def leaf1071 : CountRange 8773632 8781824 588359 588867 := by
  apply makeRange (bytes:=1024) (mask:=bits1071) (tab:=tab1071) _ tabs1071 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8773632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1071
def bits1072 : ℕ := eval% primeBits 8192 8781824 sieveRows flagsBase
def tab1072 : ℕ := eval% bytePrefixes bits1072 0 1024
theorem raw1072 : primeBits 8192 8781824 sieveRows flagsBase=bits1072 := by decide +kernel
theorem tabs1072 : tab1072=bytePrefixes bits1072 0 1024 := by decide +kernel
def leaf1072 : CountRange 8781824 8790016 588867 589398 := by
  apply makeRange (bytes:=1024) (mask:=bits1072) (tab:=tab1072) _ tabs1072 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8781824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1072
def bits1073 : ℕ := eval% primeBits 8192 8790016 sieveRows flagsBase
def tab1073 : ℕ := eval% bytePrefixes bits1073 0 1024
theorem raw1073 : primeBits 8192 8790016 sieveRows flagsBase=bits1073 := by decide +kernel
theorem tabs1073 : tab1073=bytePrefixes bits1073 0 1024 := by decide +kernel
def leaf1073 : CountRange 8790016 8798208 589398 589896 := by
  apply makeRange (bytes:=1024) (mask:=bits1073) (tab:=tab1073) _ tabs1073 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8790016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1073
def bits1074 : ℕ := eval% primeBits 8192 8798208 sieveRows flagsBase
def tab1074 : ℕ := eval% bytePrefixes bits1074 0 1024
theorem raw1074 : primeBits 8192 8798208 sieveRows flagsBase=bits1074 := by decide +kernel
theorem tabs1074 : tab1074=bytePrefixes bits1074 0 1024 := by decide +kernel
def leaf1074 : CountRange 8798208 8806400 589896 590407 := by
  apply makeRange (bytes:=1024) (mask:=bits1074) (tab:=tab1074) _ tabs1074 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8798208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1074
def bits1075 : ℕ := eval% primeBits 8192 8806400 sieveRows flagsBase
def tab1075 : ℕ := eval% bytePrefixes bits1075 0 1024
theorem raw1075 : primeBits 8192 8806400 sieveRows flagsBase=bits1075 := by decide +kernel
theorem tabs1075 : tab1075=bytePrefixes bits1075 0 1024 := by decide +kernel
def leaf1075 : CountRange 8806400 8814592 590407 590909 := by
  apply makeRange (bytes:=1024) (mask:=bits1075) (tab:=tab1075) _ tabs1075 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8806400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1075
def bits1076 : ℕ := eval% primeBits 8192 8814592 sieveRows flagsBase
def tab1076 : ℕ := eval% bytePrefixes bits1076 0 1024
theorem raw1076 : primeBits 8192 8814592 sieveRows flagsBase=bits1076 := by decide +kernel
theorem tabs1076 : tab1076=bytePrefixes bits1076 0 1024 := by decide +kernel
def leaf1076 : CountRange 8814592 8822784 590909 591404 := by
  apply makeRange (bytes:=1024) (mask:=bits1076) (tab:=tab1076) _ tabs1076 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8814592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1076
def bits1077 : ℕ := eval% primeBits 8192 8822784 sieveRows flagsBase
def tab1077 : ℕ := eval% bytePrefixes bits1077 0 1024
theorem raw1077 : primeBits 8192 8822784 sieveRows flagsBase=bits1077 := by decide +kernel
theorem tabs1077 : tab1077=bytePrefixes bits1077 0 1024 := by decide +kernel
def leaf1077 : CountRange 8822784 8830976 591404 591933 := by
  apply makeRange (bytes:=1024) (mask:=bits1077) (tab:=tab1077) _ tabs1077 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8822784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1077
def bits1078 : ℕ := eval% primeBits 8192 8830976 sieveRows flagsBase
def tab1078 : ℕ := eval% bytePrefixes bits1078 0 1024
theorem raw1078 : primeBits 8192 8830976 sieveRows flagsBase=bits1078 := by decide +kernel
theorem tabs1078 : tab1078=bytePrefixes bits1078 0 1024 := by decide +kernel
def leaf1078 : CountRange 8830976 8839168 591933 592429 := by
  apply makeRange (bytes:=1024) (mask:=bits1078) (tab:=tab1078) _ tabs1078 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8830976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1078
def bits1079 : ℕ := eval% primeBits 8192 8839168 sieveRows flagsBase
def tab1079 : ℕ := eval% bytePrefixes bits1079 0 1024
theorem raw1079 : primeBits 8192 8839168 sieveRows flagsBase=bits1079 := by decide +kernel
theorem tabs1079 : tab1079=bytePrefixes bits1079 0 1024 := by decide +kernel
def leaf1079 : CountRange 8839168 8847360 592429 592937 := by
  apply makeRange (bytes:=1024) (mask:=bits1079) (tab:=tab1079) _ tabs1079 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8839168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1079
def bits1080 : ℕ := eval% primeBits 8192 8847360 sieveRows flagsBase
def tab1080 : ℕ := eval% bytePrefixes bits1080 0 1024
theorem raw1080 : primeBits 8192 8847360 sieveRows flagsBase=bits1080 := by decide +kernel
theorem tabs1080 : tab1080=bytePrefixes bits1080 0 1024 := by decide +kernel
def leaf1080 : CountRange 8847360 8855552 592937 593466 := by
  apply makeRange (bytes:=1024) (mask:=bits1080) (tab:=tab1080) _ tabs1080 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8847360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1080
def bits1081 : ℕ := eval% primeBits 8192 8855552 sieveRows flagsBase
def tab1081 : ℕ := eval% bytePrefixes bits1081 0 1024
theorem raw1081 : primeBits 8192 8855552 sieveRows flagsBase=bits1081 := by decide +kernel
theorem tabs1081 : tab1081=bytePrefixes bits1081 0 1024 := by decide +kernel
def leaf1081 : CountRange 8855552 8863744 593466 593958 := by
  apply makeRange (bytes:=1024) (mask:=bits1081) (tab:=tab1081) _ tabs1081 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8855552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1081
def bits1082 : ℕ := eval% primeBits 8192 8863744 sieveRows flagsBase
def tab1082 : ℕ := eval% bytePrefixes bits1082 0 1024
theorem raw1082 : primeBits 8192 8863744 sieveRows flagsBase=bits1082 := by decide +kernel
theorem tabs1082 : tab1082=bytePrefixes bits1082 0 1024 := by decide +kernel
def leaf1082 : CountRange 8863744 8871936 593958 594454 := by
  apply makeRange (bytes:=1024) (mask:=bits1082) (tab:=tab1082) _ tabs1082 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8863744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1082
def bits1083 : ℕ := eval% primeBits 8192 8871936 sieveRows flagsBase
def tab1083 : ℕ := eval% bytePrefixes bits1083 0 1024
theorem raw1083 : primeBits 8192 8871936 sieveRows flagsBase=bits1083 := by decide +kernel
theorem tabs1083 : tab1083=bytePrefixes bits1083 0 1024 := by decide +kernel
def leaf1083 : CountRange 8871936 8880128 594454 594980 := by
  apply makeRange (bytes:=1024) (mask:=bits1083) (tab:=tab1083) _ tabs1083 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8871936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1083
def bits1084 : ℕ := eval% primeBits 8192 8880128 sieveRows flagsBase
def tab1084 : ℕ := eval% bytePrefixes bits1084 0 1024
theorem raw1084 : primeBits 8192 8880128 sieveRows flagsBase=bits1084 := by decide +kernel
theorem tabs1084 : tab1084=bytePrefixes bits1084 0 1024 := by decide +kernel
def leaf1084 : CountRange 8880128 8888320 594980 595491 := by
  apply makeRange (bytes:=1024) (mask:=bits1084) (tab:=tab1084) _ tabs1084 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8880128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1084
def bits1085 : ℕ := eval% primeBits 8192 8888320 sieveRows flagsBase
def tab1085 : ℕ := eval% bytePrefixes bits1085 0 1024
theorem raw1085 : primeBits 8192 8888320 sieveRows flagsBase=bits1085 := by decide +kernel
theorem tabs1085 : tab1085=bytePrefixes bits1085 0 1024 := by decide +kernel
def leaf1085 : CountRange 8888320 8896512 595491 596002 := by
  apply makeRange (bytes:=1024) (mask:=bits1085) (tab:=tab1085) _ tabs1085 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8888320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1085
def bits1086 : ℕ := eval% primeBits 8192 8896512 sieveRows flagsBase
def tab1086 : ℕ := eval% bytePrefixes bits1086 0 1024
theorem raw1086 : primeBits 8192 8896512 sieveRows flagsBase=bits1086 := by decide +kernel
theorem tabs1086 : tab1086=bytePrefixes bits1086 0 1024 := by decide +kernel
def leaf1086 : CountRange 8896512 8904704 596002 596491 := by
  apply makeRange (bytes:=1024) (mask:=bits1086) (tab:=tab1086) _ tabs1086 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8896512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1086
def bits1087 : ℕ := eval% primeBits 8192 8904704 sieveRows flagsBase
def tab1087 : ℕ := eval% bytePrefixes bits1087 0 1024
theorem raw1087 : primeBits 8192 8904704 sieveRows flagsBase=bits1087 := by decide +kernel
theorem tabs1087 : tab1087=bytePrefixes bits1087 0 1024 := by decide +kernel
def leaf1087 : CountRange 8904704 8912896 596491 597016 := by
  apply makeRange (bytes:=1024) (mask:=bits1087) (tab:=tab1087) _ tabs1087 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8904704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1087
def group33 : CountRange 8650752 8912896 580619 597016 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1056 leaf1057) (joinRange leaf1058 leaf1059)) (joinRange (joinRange leaf1060 leaf1061) (joinRange leaf1062 leaf1063))) (joinRange (joinRange (joinRange leaf1064 leaf1065) (joinRange leaf1066 leaf1067)) (joinRange (joinRange leaf1068 leaf1069) (joinRange leaf1070 leaf1071)))) (joinRange (joinRange (joinRange (joinRange leaf1072 leaf1073) (joinRange leaf1074 leaf1075)) (joinRange (joinRange leaf1076 leaf1077) (joinRange leaf1078 leaf1079))) (joinRange (joinRange (joinRange leaf1080 leaf1081) (joinRange leaf1082 leaf1083)) (joinRange (joinRange leaf1084 leaf1085) (joinRange leaf1086 leaf1087)))))
end FiroozCount.R11
