import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits32 : ℕ := eval% primeBits 8192 262144 sieveRows flagsBase
def tab32 : ℕ := eval% bytePrefixes bits32 0 1024
theorem raw32 : primeBits 8192 262144 sieveRows flagsBase=bits32 := by decide +kernel
theorem tabs32 : tab32=bytePrefixes bits32 0 1024 := by decide +kernel
def leaf32 : CountRange 262144 270336 23000 23672 := by
  apply makeRange (bytes:=1024) (mask:=bits32) (tab:=tab32) _ tabs32 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=262144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw32
def bits33 : ℕ := eval% primeBits 8192 270336 sieveRows flagsBase
def tab33 : ℕ := eval% bytePrefixes bits33 0 1024
theorem raw33 : primeBits 8192 270336 sieveRows flagsBase=bits33 := by decide +kernel
theorem tabs33 : tab33=bytePrefixes bits33 0 1024 := by decide +kernel
def leaf33 : CountRange 270336 278528 23672 24318 := by
  apply makeRange (bytes:=1024) (mask:=bits33) (tab:=tab33) _ tabs33 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=270336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw33
def bits34 : ℕ := eval% primeBits 8192 278528 sieveRows flagsBase
def tab34 : ℕ := eval% bytePrefixes bits34 0 1024
theorem raw34 : primeBits 8192 278528 sieveRows flagsBase=bits34 := by decide +kernel
theorem tabs34 : tab34=bytePrefixes bits34 0 1024 := by decide +kernel
def leaf34 : CountRange 278528 286720 24318 24973 := by
  apply makeRange (bytes:=1024) (mask:=bits34) (tab:=tab34) _ tabs34 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=278528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw34
def bits35 : ℕ := eval% primeBits 8192 286720 sieveRows flagsBase
def tab35 : ℕ := eval% bytePrefixes bits35 0 1024
theorem raw35 : primeBits 8192 286720 sieveRows flagsBase=bits35 := by decide +kernel
theorem tabs35 : tab35=bytePrefixes bits35 0 1024 := by decide +kernel
def leaf35 : CountRange 286720 294912 24973 25607 := by
  apply makeRange (bytes:=1024) (mask:=bits35) (tab:=tab35) _ tabs35 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=286720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw35
def bits36 : ℕ := eval% primeBits 8192 294912 sieveRows flagsBase
def tab36 : ℕ := eval% bytePrefixes bits36 0 1024
theorem raw36 : primeBits 8192 294912 sieveRows flagsBase=bits36 := by decide +kernel
theorem tabs36 : tab36=bytePrefixes bits36 0 1024 := by decide +kernel
def leaf36 : CountRange 294912 303104 25607 26248 := by
  apply makeRange (bytes:=1024) (mask:=bits36) (tab:=tab36) _ tabs36 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=294912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw36
def bits37 : ℕ := eval% primeBits 8192 303104 sieveRows flagsBase
def tab37 : ℕ := eval% bytePrefixes bits37 0 1024
theorem raw37 : primeBits 8192 303104 sieveRows flagsBase=bits37 := by decide +kernel
theorem tabs37 : tab37=bytePrefixes bits37 0 1024 := by decide +kernel
def leaf37 : CountRange 303104 311296 26248 26899 := by
  apply makeRange (bytes:=1024) (mask:=bits37) (tab:=tab37) _ tabs37 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=303104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw37
def bits38 : ℕ := eval% primeBits 8192 311296 sieveRows flagsBase
def tab38 : ℕ := eval% bytePrefixes bits38 0 1024
theorem raw38 : primeBits 8192 311296 sieveRows flagsBase=bits38 := by decide +kernel
theorem tabs38 : tab38=bytePrefixes bits38 0 1024 := by decide +kernel
def leaf38 : CountRange 311296 319488 26899 27566 := by
  apply makeRange (bytes:=1024) (mask:=bits38) (tab:=tab38) _ tabs38 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=311296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw38
def bits39 : ℕ := eval% primeBits 8192 319488 sieveRows flagsBase
def tab39 : ℕ := eval% bytePrefixes bits39 0 1024
theorem raw39 : primeBits 8192 319488 sieveRows flagsBase=bits39 := by decide +kernel
theorem tabs39 : tab39=bytePrefixes bits39 0 1024 := by decide +kernel
def leaf39 : CountRange 319488 327680 27566 28223 := by
  apply makeRange (bytes:=1024) (mask:=bits39) (tab:=tab39) _ tabs39 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=319488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw39
def bits40 : ℕ := eval% primeBits 8192 327680 sieveRows flagsBase
def tab40 : ℕ := eval% bytePrefixes bits40 0 1024
theorem raw40 : primeBits 8192 327680 sieveRows flagsBase=bits40 := by decide +kernel
theorem tabs40 : tab40=bytePrefixes bits40 0 1024 := by decide +kernel
def leaf40 : CountRange 327680 335872 28223 28865 := by
  apply makeRange (bytes:=1024) (mask:=bits40) (tab:=tab40) _ tabs40 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=327680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw40
def bits41 : ℕ := eval% primeBits 8192 335872 sieveRows flagsBase
def tab41 : ℕ := eval% bytePrefixes bits41 0 1024
theorem raw41 : primeBits 8192 335872 sieveRows flagsBase=bits41 := by decide +kernel
theorem tabs41 : tab41=bytePrefixes bits41 0 1024 := by decide +kernel
def leaf41 : CountRange 335872 344064 28865 29504 := by
  apply makeRange (bytes:=1024) (mask:=bits41) (tab:=tab41) _ tabs41 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=335872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw41
def bits42 : ℕ := eval% primeBits 8192 344064 sieveRows flagsBase
def tab42 : ℕ := eval% bytePrefixes bits42 0 1024
theorem raw42 : primeBits 8192 344064 sieveRows flagsBase=bits42 := by decide +kernel
theorem tabs42 : tab42=bytePrefixes bits42 0 1024 := by decide +kernel
def leaf42 : CountRange 344064 352256 29504 30152 := by
  apply makeRange (bytes:=1024) (mask:=bits42) (tab:=tab42) _ tabs42 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=344064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw42
def bits43 : ℕ := eval% primeBits 8192 352256 sieveRows flagsBase
def tab43 : ℕ := eval% bytePrefixes bits43 0 1024
theorem raw43 : primeBits 8192 352256 sieveRows flagsBase=bits43 := by decide +kernel
theorem tabs43 : tab43=bytePrefixes bits43 0 1024 := by decide +kernel
def leaf43 : CountRange 352256 360448 30152 30789 := by
  apply makeRange (bytes:=1024) (mask:=bits43) (tab:=tab43) _ tabs43 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=352256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw43
def bits44 : ℕ := eval% primeBits 8192 360448 sieveRows flagsBase
def tab44 : ℕ := eval% bytePrefixes bits44 0 1024
theorem raw44 : primeBits 8192 360448 sieveRows flagsBase=bits44 := by decide +kernel
theorem tabs44 : tab44=bytePrefixes bits44 0 1024 := by decide +kernel
def leaf44 : CountRange 360448 368640 30789 31431 := by
  apply makeRange (bytes:=1024) (mask:=bits44) (tab:=tab44) _ tabs44 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=360448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw44
def bits45 : ℕ := eval% primeBits 8192 368640 sieveRows flagsBase
def tab45 : ℕ := eval% bytePrefixes bits45 0 1024
theorem raw45 : primeBits 8192 368640 sieveRows flagsBase=bits45 := by decide +kernel
theorem tabs45 : tab45=bytePrefixes bits45 0 1024 := by decide +kernel
def leaf45 : CountRange 368640 376832 31431 32055 := by
  apply makeRange (bytes:=1024) (mask:=bits45) (tab:=tab45) _ tabs45 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=368640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw45
def bits46 : ℕ := eval% primeBits 8192 376832 sieveRows flagsBase
def tab46 : ℕ := eval% bytePrefixes bits46 0 1024
theorem raw46 : primeBits 8192 376832 sieveRows flagsBase=bits46 := by decide +kernel
theorem tabs46 : tab46=bytePrefixes bits46 0 1024 := by decide +kernel
def leaf46 : CountRange 376832 385024 32055 32683 := by
  apply makeRange (bytes:=1024) (mask:=bits46) (tab:=tab46) _ tabs46 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=376832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw46
def bits47 : ℕ := eval% primeBits 8192 385024 sieveRows flagsBase
def tab47 : ℕ := eval% bytePrefixes bits47 0 1024
theorem raw47 : primeBits 8192 385024 sieveRows flagsBase=bits47 := by decide +kernel
theorem tabs47 : tab47=bytePrefixes bits47 0 1024 := by decide +kernel
def leaf47 : CountRange 385024 393216 32683 33335 := by
  apply makeRange (bytes:=1024) (mask:=bits47) (tab:=tab47) _ tabs47 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=385024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw47
def bits48 : ℕ := eval% primeBits 8192 393216 sieveRows flagsBase
def tab48 : ℕ := eval% bytePrefixes bits48 0 1024
theorem raw48 : primeBits 8192 393216 sieveRows flagsBase=bits48 := by decide +kernel
theorem tabs48 : tab48=bytePrefixes bits48 0 1024 := by decide +kernel
def leaf48 : CountRange 393216 401408 33335 33961 := by
  apply makeRange (bytes:=1024) (mask:=bits48) (tab:=tab48) _ tabs48 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=393216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw48
def bits49 : ℕ := eval% primeBits 8192 401408 sieveRows flagsBase
def tab49 : ℕ := eval% bytePrefixes bits49 0 1024
theorem raw49 : primeBits 8192 401408 sieveRows flagsBase=bits49 := by decide +kernel
theorem tabs49 : tab49=bytePrefixes bits49 0 1024 := by decide +kernel
def leaf49 : CountRange 401408 409600 33961 34579 := by
  apply makeRange (bytes:=1024) (mask:=bits49) (tab:=tab49) _ tabs49 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=401408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw49
def bits50 : ℕ := eval% primeBits 8192 409600 sieveRows flagsBase
def tab50 : ℕ := eval% bytePrefixes bits50 0 1024
theorem raw50 : primeBits 8192 409600 sieveRows flagsBase=bits50 := by decide +kernel
theorem tabs50 : tab50=bytePrefixes bits50 0 1024 := by decide +kernel
def leaf50 : CountRange 409600 417792 34579 35213 := by
  apply makeRange (bytes:=1024) (mask:=bits50) (tab:=tab50) _ tabs50 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=409600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw50
def bits51 : ℕ := eval% primeBits 8192 417792 sieveRows flagsBase
def tab51 : ℕ := eval% bytePrefixes bits51 0 1024
theorem raw51 : primeBits 8192 417792 sieveRows flagsBase=bits51 := by decide +kernel
theorem tabs51 : tab51=bytePrefixes bits51 0 1024 := by decide +kernel
def leaf51 : CountRange 417792 425984 35213 35851 := by
  apply makeRange (bytes:=1024) (mask:=bits51) (tab:=tab51) _ tabs51 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=417792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw51
def bits52 : ℕ := eval% primeBits 8192 425984 sieveRows flagsBase
def tab52 : ℕ := eval% bytePrefixes bits52 0 1024
theorem raw52 : primeBits 8192 425984 sieveRows flagsBase=bits52 := by decide +kernel
theorem tabs52 : tab52=bytePrefixes bits52 0 1024 := by decide +kernel
def leaf52 : CountRange 425984 434176 35851 36493 := by
  apply makeRange (bytes:=1024) (mask:=bits52) (tab:=tab52) _ tabs52 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=425984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw52
def bits53 : ℕ := eval% primeBits 8192 434176 sieveRows flagsBase
def tab53 : ℕ := eval% bytePrefixes bits53 0 1024
theorem raw53 : primeBits 8192 434176 sieveRows flagsBase=bits53 := by decide +kernel
theorem tabs53 : tab53=bytePrefixes bits53 0 1024 := by decide +kernel
def leaf53 : CountRange 434176 442368 36493 37126 := by
  apply makeRange (bytes:=1024) (mask:=bits53) (tab:=tab53) _ tabs53 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=434176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw53
def bits54 : ℕ := eval% primeBits 8192 442368 sieveRows flagsBase
def tab54 : ℕ := eval% bytePrefixes bits54 0 1024
theorem raw54 : primeBits 8192 442368 sieveRows flagsBase=bits54 := by decide +kernel
theorem tabs54 : tab54=bytePrefixes bits54 0 1024 := by decide +kernel
def leaf54 : CountRange 442368 450560 37126 37757 := by
  apply makeRange (bytes:=1024) (mask:=bits54) (tab:=tab54) _ tabs54 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=442368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw54
def bits55 : ℕ := eval% primeBits 8192 450560 sieveRows flagsBase
def tab55 : ℕ := eval% bytePrefixes bits55 0 1024
theorem raw55 : primeBits 8192 450560 sieveRows flagsBase=bits55 := by decide +kernel
theorem tabs55 : tab55=bytePrefixes bits55 0 1024 := by decide +kernel
def leaf55 : CountRange 450560 458752 37757 38368 := by
  apply makeRange (bytes:=1024) (mask:=bits55) (tab:=tab55) _ tabs55 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=450560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw55
def bits56 : ℕ := eval% primeBits 8192 458752 sieveRows flagsBase
def tab56 : ℕ := eval% bytePrefixes bits56 0 1024
theorem raw56 : primeBits 8192 458752 sieveRows flagsBase=bits56 := by decide +kernel
theorem tabs56 : tab56=bytePrefixes bits56 0 1024 := by decide +kernel
def leaf56 : CountRange 458752 466944 38368 38980 := by
  apply makeRange (bytes:=1024) (mask:=bits56) (tab:=tab56) _ tabs56 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=458752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw56
def bits57 : ℕ := eval% primeBits 8192 466944 sieveRows flagsBase
def tab57 : ℕ := eval% bytePrefixes bits57 0 1024
theorem raw57 : primeBits 8192 466944 sieveRows flagsBase=bits57 := by decide +kernel
theorem tabs57 : tab57=bytePrefixes bits57 0 1024 := by decide +kernel
def leaf57 : CountRange 466944 475136 38980 39627 := by
  apply makeRange (bytes:=1024) (mask:=bits57) (tab:=tab57) _ tabs57 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=466944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw57
def bits58 : ℕ := eval% primeBits 8192 475136 sieveRows flagsBase
def tab58 : ℕ := eval% bytePrefixes bits58 0 1024
theorem raw58 : primeBits 8192 475136 sieveRows flagsBase=bits58 := by decide +kernel
theorem tabs58 : tab58=bytePrefixes bits58 0 1024 := by decide +kernel
def leaf58 : CountRange 475136 483328 39627 40264 := by
  apply makeRange (bytes:=1024) (mask:=bits58) (tab:=tab58) _ tabs58 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=475136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw58
def bits59 : ℕ := eval% primeBits 8192 483328 sieveRows flagsBase
def tab59 : ℕ := eval% bytePrefixes bits59 0 1024
theorem raw59 : primeBits 8192 483328 sieveRows flagsBase=bits59 := by decide +kernel
theorem tabs59 : tab59=bytePrefixes bits59 0 1024 := by decide +kernel
def leaf59 : CountRange 483328 491520 40264 40883 := by
  apply makeRange (bytes:=1024) (mask:=bits59) (tab:=tab59) _ tabs59 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=483328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw59
def bits60 : ℕ := eval% primeBits 8192 491520 sieveRows flagsBase
def tab60 : ℕ := eval% bytePrefixes bits60 0 1024
theorem raw60 : primeBits 8192 491520 sieveRows flagsBase=bits60 := by decide +kernel
theorem tabs60 : tab60=bytePrefixes bits60 0 1024 := by decide +kernel
def leaf60 : CountRange 491520 499712 40883 41519 := by
  apply makeRange (bytes:=1024) (mask:=bits60) (tab:=tab60) _ tabs60 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=491520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw60
def bits61 : ℕ := eval% primeBits 8192 499712 sieveRows flagsBase
def tab61 : ℕ := eval% bytePrefixes bits61 0 1024
theorem raw61 : primeBits 8192 499712 sieveRows flagsBase=bits61 := by decide +kernel
theorem tabs61 : tab61=bytePrefixes bits61 0 1024 := by decide +kernel
def leaf61 : CountRange 499712 507904 41519 42132 := by
  apply makeRange (bytes:=1024) (mask:=bits61) (tab:=tab61) _ tabs61 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=499712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw61
def bits62 : ℕ := eval% primeBits 8192 507904 sieveRows flagsBase
def tab62 : ℕ := eval% bytePrefixes bits62 0 1024
theorem raw62 : primeBits 8192 507904 sieveRows flagsBase=bits62 := by decide +kernel
theorem tabs62 : tab62=bytePrefixes bits62 0 1024 := by decide +kernel
def leaf62 : CountRange 507904 516096 42132 42745 := by
  apply makeRange (bytes:=1024) (mask:=bits62) (tab:=tab62) _ tabs62 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=507904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw62
def bits63 : ℕ := eval% primeBits 8192 516096 sieveRows flagsBase
def tab63 : ℕ := eval% bytePrefixes bits63 0 1024
theorem raw63 : primeBits 8192 516096 sieveRows flagsBase=bits63 := by decide +kernel
theorem tabs63 : tab63=bytePrefixes bits63 0 1024 := by decide +kernel
def leaf63 : CountRange 516096 524288 42745 43390 := by
  apply makeRange (bytes:=1024) (mask:=bits63) (tab:=tab63) _ tabs63 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=516096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw63
def group1 : CountRange 262144 524288 23000 43390 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf32 leaf33) (joinRange leaf34 leaf35)) (joinRange (joinRange leaf36 leaf37) (joinRange leaf38 leaf39))) (joinRange (joinRange (joinRange leaf40 leaf41) (joinRange leaf42 leaf43)) (joinRange (joinRange leaf44 leaf45) (joinRange leaf46 leaf47)))) (joinRange (joinRange (joinRange (joinRange leaf48 leaf49) (joinRange leaf50 leaf51)) (joinRange (joinRange leaf52 leaf53) (joinRange leaf54 leaf55))) (joinRange (joinRange (joinRange leaf56 leaf57) (joinRange leaf58 leaf59)) (joinRange (joinRange leaf60 leaf61) (joinRange leaf62 leaf63)))))
end FiroozCount.R11
