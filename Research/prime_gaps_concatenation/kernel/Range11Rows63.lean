import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2016 : ℕ := eval% primeBits 8192 16515072 sieveRows flagsBase
def tab2016 : ℕ := eval% bytePrefixes bits2016 0 1024
theorem raw2016 : primeBits 8192 16515072 sieveRows flagsBase=bits2016 := by decide +kernel
theorem tabs2016 : tab2016=bytePrefixes bits2016 0 1024 := by decide +kernel
def leaf2016 : CountRange 16515072 16523264 1062101 1062577 := by
  apply makeRange (bytes:=1024) (mask:=bits2016) (tab:=tab2016) _ tabs2016 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16515072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2016
def bits2017 : ℕ := eval% primeBits 8192 16523264 sieveRows flagsBase
def tab2017 : ℕ := eval% bytePrefixes bits2017 0 1024
theorem raw2017 : primeBits 8192 16523264 sieveRows flagsBase=bits2017 := by decide +kernel
theorem tabs2017 : tab2017=bytePrefixes bits2017 0 1024 := by decide +kernel
def leaf2017 : CountRange 16523264 16531456 1062577 1063071 := by
  apply makeRange (bytes:=1024) (mask:=bits2017) (tab:=tab2017) _ tabs2017 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16523264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2017
def bits2018 : ℕ := eval% primeBits 8192 16531456 sieveRows flagsBase
def tab2018 : ℕ := eval% bytePrefixes bits2018 0 1024
theorem raw2018 : primeBits 8192 16531456 sieveRows flagsBase=bits2018 := by decide +kernel
theorem tabs2018 : tab2018=bytePrefixes bits2018 0 1024 := by decide +kernel
def leaf2018 : CountRange 16531456 16539648 1063071 1063558 := by
  apply makeRange (bytes:=1024) (mask:=bits2018) (tab:=tab2018) _ tabs2018 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16531456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2018
def bits2019 : ℕ := eval% primeBits 8192 16539648 sieveRows flagsBase
def tab2019 : ℕ := eval% bytePrefixes bits2019 0 1024
theorem raw2019 : primeBits 8192 16539648 sieveRows flagsBase=bits2019 := by decide +kernel
theorem tabs2019 : tab2019=bytePrefixes bits2019 0 1024 := by decide +kernel
def leaf2019 : CountRange 16539648 16547840 1063558 1064036 := by
  apply makeRange (bytes:=1024) (mask:=bits2019) (tab:=tab2019) _ tabs2019 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16539648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2019
def bits2020 : ℕ := eval% primeBits 8192 16547840 sieveRows flagsBase
def tab2020 : ℕ := eval% bytePrefixes bits2020 0 1024
theorem raw2020 : primeBits 8192 16547840 sieveRows flagsBase=bits2020 := by decide +kernel
theorem tabs2020 : tab2020=bytePrefixes bits2020 0 1024 := by decide +kernel
def leaf2020 : CountRange 16547840 16556032 1064036 1064517 := by
  apply makeRange (bytes:=1024) (mask:=bits2020) (tab:=tab2020) _ tabs2020 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16547840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2020
def bits2021 : ℕ := eval% primeBits 8192 16556032 sieveRows flagsBase
def tab2021 : ℕ := eval% bytePrefixes bits2021 0 1024
theorem raw2021 : primeBits 8192 16556032 sieveRows flagsBase=bits2021 := by decide +kernel
theorem tabs2021 : tab2021=bytePrefixes bits2021 0 1024 := by decide +kernel
def leaf2021 : CountRange 16556032 16564224 1064517 1065008 := by
  apply makeRange (bytes:=1024) (mask:=bits2021) (tab:=tab2021) _ tabs2021 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16556032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2021
def bits2022 : ℕ := eval% primeBits 8192 16564224 sieveRows flagsBase
def tab2022 : ℕ := eval% bytePrefixes bits2022 0 1024
theorem raw2022 : primeBits 8192 16564224 sieveRows flagsBase=bits2022 := by decide +kernel
theorem tabs2022 : tab2022=bytePrefixes bits2022 0 1024 := by decide +kernel
def leaf2022 : CountRange 16564224 16572416 1065008 1065502 := by
  apply makeRange (bytes:=1024) (mask:=bits2022) (tab:=tab2022) _ tabs2022 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16564224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2022
def bits2023 : ℕ := eval% primeBits 8192 16572416 sieveRows flagsBase
def tab2023 : ℕ := eval% bytePrefixes bits2023 0 1024
theorem raw2023 : primeBits 8192 16572416 sieveRows flagsBase=bits2023 := by decide +kernel
theorem tabs2023 : tab2023=bytePrefixes bits2023 0 1024 := by decide +kernel
def leaf2023 : CountRange 16572416 16580608 1065502 1065980 := by
  apply makeRange (bytes:=1024) (mask:=bits2023) (tab:=tab2023) _ tabs2023 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16572416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2023
def bits2024 : ℕ := eval% primeBits 8192 16580608 sieveRows flagsBase
def tab2024 : ℕ := eval% bytePrefixes bits2024 0 1024
theorem raw2024 : primeBits 8192 16580608 sieveRows flagsBase=bits2024 := by decide +kernel
theorem tabs2024 : tab2024=bytePrefixes bits2024 0 1024 := by decide +kernel
def leaf2024 : CountRange 16580608 16588800 1065980 1066486 := by
  apply makeRange (bytes:=1024) (mask:=bits2024) (tab:=tab2024) _ tabs2024 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16580608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2024
def bits2025 : ℕ := eval% primeBits 8192 16588800 sieveRows flagsBase
def tab2025 : ℕ := eval% bytePrefixes bits2025 0 1024
theorem raw2025 : primeBits 8192 16588800 sieveRows flagsBase=bits2025 := by decide +kernel
theorem tabs2025 : tab2025=bytePrefixes bits2025 0 1024 := by decide +kernel
def leaf2025 : CountRange 16588800 16596992 1066486 1067001 := by
  apply makeRange (bytes:=1024) (mask:=bits2025) (tab:=tab2025) _ tabs2025 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16588800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2025
def bits2026 : ℕ := eval% primeBits 8192 16596992 sieveRows flagsBase
def tab2026 : ℕ := eval% bytePrefixes bits2026 0 1024
theorem raw2026 : primeBits 8192 16596992 sieveRows flagsBase=bits2026 := by decide +kernel
theorem tabs2026 : tab2026=bytePrefixes bits2026 0 1024 := by decide +kernel
def leaf2026 : CountRange 16596992 16605184 1067001 1067496 := by
  apply makeRange (bytes:=1024) (mask:=bits2026) (tab:=tab2026) _ tabs2026 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16596992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2026
def bits2027 : ℕ := eval% primeBits 8192 16605184 sieveRows flagsBase
def tab2027 : ℕ := eval% bytePrefixes bits2027 0 1024
theorem raw2027 : primeBits 8192 16605184 sieveRows flagsBase=bits2027 := by decide +kernel
theorem tabs2027 : tab2027=bytePrefixes bits2027 0 1024 := by decide +kernel
def leaf2027 : CountRange 16605184 16613376 1067496 1068000 := by
  apply makeRange (bytes:=1024) (mask:=bits2027) (tab:=tab2027) _ tabs2027 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16605184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2027
def bits2028 : ℕ := eval% primeBits 8192 16613376 sieveRows flagsBase
def tab2028 : ℕ := eval% bytePrefixes bits2028 0 1024
theorem raw2028 : primeBits 8192 16613376 sieveRows flagsBase=bits2028 := by decide +kernel
theorem tabs2028 : tab2028=bytePrefixes bits2028 0 1024 := by decide +kernel
def leaf2028 : CountRange 16613376 16621568 1068000 1068507 := by
  apply makeRange (bytes:=1024) (mask:=bits2028) (tab:=tab2028) _ tabs2028 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16613376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2028
def bits2029 : ℕ := eval% primeBits 8192 16621568 sieveRows flagsBase
def tab2029 : ℕ := eval% bytePrefixes bits2029 0 1024
theorem raw2029 : primeBits 8192 16621568 sieveRows flagsBase=bits2029 := by decide +kernel
theorem tabs2029 : tab2029=bytePrefixes bits2029 0 1024 := by decide +kernel
def leaf2029 : CountRange 16621568 16629760 1068507 1068973 := by
  apply makeRange (bytes:=1024) (mask:=bits2029) (tab:=tab2029) _ tabs2029 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16621568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2029
def bits2030 : ℕ := eval% primeBits 8192 16629760 sieveRows flagsBase
def tab2030 : ℕ := eval% bytePrefixes bits2030 0 1024
theorem raw2030 : primeBits 8192 16629760 sieveRows flagsBase=bits2030 := by decide +kernel
theorem tabs2030 : tab2030=bytePrefixes bits2030 0 1024 := by decide +kernel
def leaf2030 : CountRange 16629760 16637952 1068973 1069467 := by
  apply makeRange (bytes:=1024) (mask:=bits2030) (tab:=tab2030) _ tabs2030 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16629760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2030
def bits2031 : ℕ := eval% primeBits 8192 16637952 sieveRows flagsBase
def tab2031 : ℕ := eval% bytePrefixes bits2031 0 1024
theorem raw2031 : primeBits 8192 16637952 sieveRows flagsBase=bits2031 := by decide +kernel
theorem tabs2031 : tab2031=bytePrefixes bits2031 0 1024 := by decide +kernel
def leaf2031 : CountRange 16637952 16646144 1069467 1069966 := by
  apply makeRange (bytes:=1024) (mask:=bits2031) (tab:=tab2031) _ tabs2031 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16637952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2031
def bits2032 : ℕ := eval% primeBits 8192 16646144 sieveRows flagsBase
def tab2032 : ℕ := eval% bytePrefixes bits2032 0 1024
theorem raw2032 : primeBits 8192 16646144 sieveRows flagsBase=bits2032 := by decide +kernel
theorem tabs2032 : tab2032=bytePrefixes bits2032 0 1024 := by decide +kernel
def leaf2032 : CountRange 16646144 16654336 1069966 1070472 := by
  apply makeRange (bytes:=1024) (mask:=bits2032) (tab:=tab2032) _ tabs2032 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16646144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2032
def bits2033 : ℕ := eval% primeBits 8192 16654336 sieveRows flagsBase
def tab2033 : ℕ := eval% bytePrefixes bits2033 0 1024
theorem raw2033 : primeBits 8192 16654336 sieveRows flagsBase=bits2033 := by decide +kernel
theorem tabs2033 : tab2033=bytePrefixes bits2033 0 1024 := by decide +kernel
def leaf2033 : CountRange 16654336 16662528 1070472 1070958 := by
  apply makeRange (bytes:=1024) (mask:=bits2033) (tab:=tab2033) _ tabs2033 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16654336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2033
def bits2034 : ℕ := eval% primeBits 8192 16662528 sieveRows flagsBase
def tab2034 : ℕ := eval% bytePrefixes bits2034 0 1024
theorem raw2034 : primeBits 8192 16662528 sieveRows flagsBase=bits2034 := by decide +kernel
theorem tabs2034 : tab2034=bytePrefixes bits2034 0 1024 := by decide +kernel
def leaf2034 : CountRange 16662528 16670720 1070958 1071453 := by
  apply makeRange (bytes:=1024) (mask:=bits2034) (tab:=tab2034) _ tabs2034 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16662528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2034
def bits2035 : ℕ := eval% primeBits 8192 16670720 sieveRows flagsBase
def tab2035 : ℕ := eval% bytePrefixes bits2035 0 1024
theorem raw2035 : primeBits 8192 16670720 sieveRows flagsBase=bits2035 := by decide +kernel
theorem tabs2035 : tab2035=bytePrefixes bits2035 0 1024 := by decide +kernel
def leaf2035 : CountRange 16670720 16678912 1071453 1071947 := by
  apply makeRange (bytes:=1024) (mask:=bits2035) (tab:=tab2035) _ tabs2035 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16670720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2035
def bits2036 : ℕ := eval% primeBits 8192 16678912 sieveRows flagsBase
def tab2036 : ℕ := eval% bytePrefixes bits2036 0 1024
theorem raw2036 : primeBits 8192 16678912 sieveRows flagsBase=bits2036 := by decide +kernel
theorem tabs2036 : tab2036=bytePrefixes bits2036 0 1024 := by decide +kernel
def leaf2036 : CountRange 16678912 16687104 1071947 1072437 := by
  apply makeRange (bytes:=1024) (mask:=bits2036) (tab:=tab2036) _ tabs2036 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16678912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2036
def bits2037 : ℕ := eval% primeBits 8192 16687104 sieveRows flagsBase
def tab2037 : ℕ := eval% bytePrefixes bits2037 0 1024
theorem raw2037 : primeBits 8192 16687104 sieveRows flagsBase=bits2037 := by decide +kernel
theorem tabs2037 : tab2037=bytePrefixes bits2037 0 1024 := by decide +kernel
def leaf2037 : CountRange 16687104 16695296 1072437 1072938 := by
  apply makeRange (bytes:=1024) (mask:=bits2037) (tab:=tab2037) _ tabs2037 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16687104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2037
def bits2038 : ℕ := eval% primeBits 8192 16695296 sieveRows flagsBase
def tab2038 : ℕ := eval% bytePrefixes bits2038 0 1024
theorem raw2038 : primeBits 8192 16695296 sieveRows flagsBase=bits2038 := by decide +kernel
theorem tabs2038 : tab2038=bytePrefixes bits2038 0 1024 := by decide +kernel
def leaf2038 : CountRange 16695296 16703488 1072938 1073410 := by
  apply makeRange (bytes:=1024) (mask:=bits2038) (tab:=tab2038) _ tabs2038 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16695296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2038
def bits2039 : ℕ := eval% primeBits 8192 16703488 sieveRows flagsBase
def tab2039 : ℕ := eval% bytePrefixes bits2039 0 1024
theorem raw2039 : primeBits 8192 16703488 sieveRows flagsBase=bits2039 := by decide +kernel
theorem tabs2039 : tab2039=bytePrefixes bits2039 0 1024 := by decide +kernel
def leaf2039 : CountRange 16703488 16711680 1073410 1073902 := by
  apply makeRange (bytes:=1024) (mask:=bits2039) (tab:=tab2039) _ tabs2039 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16703488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2039
def bits2040 : ℕ := eval% primeBits 8192 16711680 sieveRows flagsBase
def tab2040 : ℕ := eval% bytePrefixes bits2040 0 1024
theorem raw2040 : primeBits 8192 16711680 sieveRows flagsBase=bits2040 := by decide +kernel
theorem tabs2040 : tab2040=bytePrefixes bits2040 0 1024 := by decide +kernel
def leaf2040 : CountRange 16711680 16719872 1073902 1074395 := by
  apply makeRange (bytes:=1024) (mask:=bits2040) (tab:=tab2040) _ tabs2040 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16711680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2040
def bits2041 : ℕ := eval% primeBits 8192 16719872 sieveRows flagsBase
def tab2041 : ℕ := eval% bytePrefixes bits2041 0 1024
theorem raw2041 : primeBits 8192 16719872 sieveRows flagsBase=bits2041 := by decide +kernel
theorem tabs2041 : tab2041=bytePrefixes bits2041 0 1024 := by decide +kernel
def leaf2041 : CountRange 16719872 16728064 1074395 1074889 := by
  apply makeRange (bytes:=1024) (mask:=bits2041) (tab:=tab2041) _ tabs2041 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16719872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2041
def bits2042 : ℕ := eval% primeBits 8192 16728064 sieveRows flagsBase
def tab2042 : ℕ := eval% bytePrefixes bits2042 0 1024
theorem raw2042 : primeBits 8192 16728064 sieveRows flagsBase=bits2042 := by decide +kernel
theorem tabs2042 : tab2042=bytePrefixes bits2042 0 1024 := by decide +kernel
def leaf2042 : CountRange 16728064 16736256 1074889 1075397 := by
  apply makeRange (bytes:=1024) (mask:=bits2042) (tab:=tab2042) _ tabs2042 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16728064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2042
def bits2043 : ℕ := eval% primeBits 8192 16736256 sieveRows flagsBase
def tab2043 : ℕ := eval% bytePrefixes bits2043 0 1024
theorem raw2043 : primeBits 8192 16736256 sieveRows flagsBase=bits2043 := by decide +kernel
theorem tabs2043 : tab2043=bytePrefixes bits2043 0 1024 := by decide +kernel
def leaf2043 : CountRange 16736256 16744448 1075397 1075900 := by
  apply makeRange (bytes:=1024) (mask:=bits2043) (tab:=tab2043) _ tabs2043 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16736256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2043
def bits2044 : ℕ := eval% primeBits 8192 16744448 sieveRows flagsBase
def tab2044 : ℕ := eval% bytePrefixes bits2044 0 1024
theorem raw2044 : primeBits 8192 16744448 sieveRows flagsBase=bits2044 := by decide +kernel
theorem tabs2044 : tab2044=bytePrefixes bits2044 0 1024 := by decide +kernel
def leaf2044 : CountRange 16744448 16752640 1075900 1076377 := by
  apply makeRange (bytes:=1024) (mask:=bits2044) (tab:=tab2044) _ tabs2044 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16744448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2044
def bits2045 : ℕ := eval% primeBits 8192 16752640 sieveRows flagsBase
def tab2045 : ℕ := eval% bytePrefixes bits2045 0 1024
theorem raw2045 : primeBits 8192 16752640 sieveRows flagsBase=bits2045 := by decide +kernel
theorem tabs2045 : tab2045=bytePrefixes bits2045 0 1024 := by decide +kernel
def leaf2045 : CountRange 16752640 16760832 1076377 1076884 := by
  apply makeRange (bytes:=1024) (mask:=bits2045) (tab:=tab2045) _ tabs2045 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16752640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2045
def bits2046 : ℕ := eval% primeBits 8192 16760832 sieveRows flagsBase
def tab2046 : ℕ := eval% bytePrefixes bits2046 0 1024
theorem raw2046 : primeBits 8192 16760832 sieveRows flagsBase=bits2046 := by decide +kernel
theorem tabs2046 : tab2046=bytePrefixes bits2046 0 1024 := by decide +kernel
def leaf2046 : CountRange 16760832 16769024 1076884 1077371 := by
  apply makeRange (bytes:=1024) (mask:=bits2046) (tab:=tab2046) _ tabs2046 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16760832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2046
def bits2047 : ℕ := eval% primeBits 8192 16769024 sieveRows flagsBase
def tab2047 : ℕ := eval% bytePrefixes bits2047 0 1024
theorem raw2047 : primeBits 8192 16769024 sieveRows flagsBase=bits2047 := by decide +kernel
theorem tabs2047 : tab2047=bytePrefixes bits2047 0 1024 := by decide +kernel
def leaf2047 : CountRange 16769024 16777216 1077371 1077871 := by
  apply makeRange (bytes:=1024) (mask:=bits2047) (tab:=tab2047) _ tabs2047 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16769024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2047
def group63 : CountRange 16515072 16777216 1062101 1077871 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2016 leaf2017) (joinRange leaf2018 leaf2019)) (joinRange (joinRange leaf2020 leaf2021) (joinRange leaf2022 leaf2023))) (joinRange (joinRange (joinRange leaf2024 leaf2025) (joinRange leaf2026 leaf2027)) (joinRange (joinRange leaf2028 leaf2029) (joinRange leaf2030 leaf2031)))) (joinRange (joinRange (joinRange (joinRange leaf2032 leaf2033) (joinRange leaf2034 leaf2035)) (joinRange (joinRange leaf2036 leaf2037) (joinRange leaf2038 leaf2039))) (joinRange (joinRange (joinRange leaf2040 leaf2041) (joinRange leaf2042 leaf2043)) (joinRange (joinRange leaf2044 leaf2045) (joinRange leaf2046 leaf2047)))))
end FiroozCount.R11
