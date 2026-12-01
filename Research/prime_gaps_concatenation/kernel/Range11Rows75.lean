import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2400 : ℕ := eval% primeBits 8192 19660800 sieveRows flagsBase
def tab2400 : ℕ := eval% bytePrefixes bits2400 0 1024
theorem raw2400 : primeBits 8192 19660800 sieveRows flagsBase=bits2400 := by decide +kernel
theorem tabs2400 : tab2400=bytePrefixes bits2400 0 1024 := by decide +kernel
def leaf2400 : CountRange 19660800 19668992 1250343 1250843 := by
  apply makeRange (bytes:=1024) (mask:=bits2400) (tab:=tab2400) _ tabs2400 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19660800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2400
def bits2401 : ℕ := eval% primeBits 8192 19668992 sieveRows flagsBase
def tab2401 : ℕ := eval% bytePrefixes bits2401 0 1024
theorem raw2401 : primeBits 8192 19668992 sieveRows flagsBase=bits2401 := by decide +kernel
theorem tabs2401 : tab2401=bytePrefixes bits2401 0 1024 := by decide +kernel
def leaf2401 : CountRange 19668992 19677184 1250843 1251315 := by
  apply makeRange (bytes:=1024) (mask:=bits2401) (tab:=tab2401) _ tabs2401 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19668992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2401
def bits2402 : ℕ := eval% primeBits 8192 19677184 sieveRows flagsBase
def tab2402 : ℕ := eval% bytePrefixes bits2402 0 1024
theorem raw2402 : primeBits 8192 19677184 sieveRows flagsBase=bits2402 := by decide +kernel
theorem tabs2402 : tab2402=bytePrefixes bits2402 0 1024 := by decide +kernel
def leaf2402 : CountRange 19677184 19685376 1251315 1251801 := by
  apply makeRange (bytes:=1024) (mask:=bits2402) (tab:=tab2402) _ tabs2402 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19677184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2402
def bits2403 : ℕ := eval% primeBits 8192 19685376 sieveRows flagsBase
def tab2403 : ℕ := eval% bytePrefixes bits2403 0 1024
theorem raw2403 : primeBits 8192 19685376 sieveRows flagsBase=bits2403 := by decide +kernel
theorem tabs2403 : tab2403=bytePrefixes bits2403 0 1024 := by decide +kernel
def leaf2403 : CountRange 19685376 19693568 1251801 1252292 := by
  apply makeRange (bytes:=1024) (mask:=bits2403) (tab:=tab2403) _ tabs2403 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19685376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2403
def bits2404 : ℕ := eval% primeBits 8192 19693568 sieveRows flagsBase
def tab2404 : ℕ := eval% bytePrefixes bits2404 0 1024
theorem raw2404 : primeBits 8192 19693568 sieveRows flagsBase=bits2404 := by decide +kernel
theorem tabs2404 : tab2404=bytePrefixes bits2404 0 1024 := by decide +kernel
def leaf2404 : CountRange 19693568 19701760 1252292 1252796 := by
  apply makeRange (bytes:=1024) (mask:=bits2404) (tab:=tab2404) _ tabs2404 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19693568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2404
def bits2405 : ℕ := eval% primeBits 8192 19701760 sieveRows flagsBase
def tab2405 : ℕ := eval% bytePrefixes bits2405 0 1024
theorem raw2405 : primeBits 8192 19701760 sieveRows flagsBase=bits2405 := by decide +kernel
theorem tabs2405 : tab2405=bytePrefixes bits2405 0 1024 := by decide +kernel
def leaf2405 : CountRange 19701760 19709952 1252796 1253299 := by
  apply makeRange (bytes:=1024) (mask:=bits2405) (tab:=tab2405) _ tabs2405 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19701760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2405
def bits2406 : ℕ := eval% primeBits 8192 19709952 sieveRows flagsBase
def tab2406 : ℕ := eval% bytePrefixes bits2406 0 1024
theorem raw2406 : primeBits 8192 19709952 sieveRows flagsBase=bits2406 := by decide +kernel
theorem tabs2406 : tab2406=bytePrefixes bits2406 0 1024 := by decide +kernel
def leaf2406 : CountRange 19709952 19718144 1253299 1253785 := by
  apply makeRange (bytes:=1024) (mask:=bits2406) (tab:=tab2406) _ tabs2406 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19709952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2406
def bits2407 : ℕ := eval% primeBits 8192 19718144 sieveRows flagsBase
def tab2407 : ℕ := eval% bytePrefixes bits2407 0 1024
theorem raw2407 : primeBits 8192 19718144 sieveRows flagsBase=bits2407 := by decide +kernel
theorem tabs2407 : tab2407=bytePrefixes bits2407 0 1024 := by decide +kernel
def leaf2407 : CountRange 19718144 19726336 1253785 1254259 := by
  apply makeRange (bytes:=1024) (mask:=bits2407) (tab:=tab2407) _ tabs2407 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19718144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2407
def bits2408 : ℕ := eval% primeBits 8192 19726336 sieveRows flagsBase
def tab2408 : ℕ := eval% bytePrefixes bits2408 0 1024
theorem raw2408 : primeBits 8192 19726336 sieveRows flagsBase=bits2408 := by decide +kernel
theorem tabs2408 : tab2408=bytePrefixes bits2408 0 1024 := by decide +kernel
def leaf2408 : CountRange 19726336 19734528 1254259 1254735 := by
  apply makeRange (bytes:=1024) (mask:=bits2408) (tab:=tab2408) _ tabs2408 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19726336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2408
def bits2409 : ℕ := eval% primeBits 8192 19734528 sieveRows flagsBase
def tab2409 : ℕ := eval% bytePrefixes bits2409 0 1024
theorem raw2409 : primeBits 8192 19734528 sieveRows flagsBase=bits2409 := by decide +kernel
theorem tabs2409 : tab2409=bytePrefixes bits2409 0 1024 := by decide +kernel
def leaf2409 : CountRange 19734528 19742720 1254735 1255226 := by
  apply makeRange (bytes:=1024) (mask:=bits2409) (tab:=tab2409) _ tabs2409 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19734528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2409
def bits2410 : ℕ := eval% primeBits 8192 19742720 sieveRows flagsBase
def tab2410 : ℕ := eval% bytePrefixes bits2410 0 1024
theorem raw2410 : primeBits 8192 19742720 sieveRows flagsBase=bits2410 := by decide +kernel
theorem tabs2410 : tab2410=bytePrefixes bits2410 0 1024 := by decide +kernel
def leaf2410 : CountRange 19742720 19750912 1255226 1255728 := by
  apply makeRange (bytes:=1024) (mask:=bits2410) (tab:=tab2410) _ tabs2410 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19742720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2410
def bits2411 : ℕ := eval% primeBits 8192 19750912 sieveRows flagsBase
def tab2411 : ℕ := eval% bytePrefixes bits2411 0 1024
theorem raw2411 : primeBits 8192 19750912 sieveRows flagsBase=bits2411 := by decide +kernel
theorem tabs2411 : tab2411=bytePrefixes bits2411 0 1024 := by decide +kernel
def leaf2411 : CountRange 19750912 19759104 1255728 1256219 := by
  apply makeRange (bytes:=1024) (mask:=bits2411) (tab:=tab2411) _ tabs2411 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19750912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2411
def bits2412 : ℕ := eval% primeBits 8192 19759104 sieveRows flagsBase
def tab2412 : ℕ := eval% bytePrefixes bits2412 0 1024
theorem raw2412 : primeBits 8192 19759104 sieveRows flagsBase=bits2412 := by decide +kernel
theorem tabs2412 : tab2412=bytePrefixes bits2412 0 1024 := by decide +kernel
def leaf2412 : CountRange 19759104 19767296 1256219 1256717 := by
  apply makeRange (bytes:=1024) (mask:=bits2412) (tab:=tab2412) _ tabs2412 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19759104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2412
def bits2413 : ℕ := eval% primeBits 8192 19767296 sieveRows flagsBase
def tab2413 : ℕ := eval% bytePrefixes bits2413 0 1024
theorem raw2413 : primeBits 8192 19767296 sieveRows flagsBase=bits2413 := by decide +kernel
theorem tabs2413 : tab2413=bytePrefixes bits2413 0 1024 := by decide +kernel
def leaf2413 : CountRange 19767296 19775488 1256717 1257212 := by
  apply makeRange (bytes:=1024) (mask:=bits2413) (tab:=tab2413) _ tabs2413 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19767296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2413
def bits2414 : ℕ := eval% primeBits 8192 19775488 sieveRows flagsBase
def tab2414 : ℕ := eval% bytePrefixes bits2414 0 1024
theorem raw2414 : primeBits 8192 19775488 sieveRows flagsBase=bits2414 := by decide +kernel
theorem tabs2414 : tab2414=bytePrefixes bits2414 0 1024 := by decide +kernel
def leaf2414 : CountRange 19775488 19783680 1257212 1257681 := by
  apply makeRange (bytes:=1024) (mask:=bits2414) (tab:=tab2414) _ tabs2414 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19775488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2414
def bits2415 : ℕ := eval% primeBits 8192 19783680 sieveRows flagsBase
def tab2415 : ℕ := eval% bytePrefixes bits2415 0 1024
theorem raw2415 : primeBits 8192 19783680 sieveRows flagsBase=bits2415 := by decide +kernel
theorem tabs2415 : tab2415=bytePrefixes bits2415 0 1024 := by decide +kernel
def leaf2415 : CountRange 19783680 19791872 1257681 1258185 := by
  apply makeRange (bytes:=1024) (mask:=bits2415) (tab:=tab2415) _ tabs2415 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19783680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2415
def bits2416 : ℕ := eval% primeBits 8192 19791872 sieveRows flagsBase
def tab2416 : ℕ := eval% bytePrefixes bits2416 0 1024
theorem raw2416 : primeBits 8192 19791872 sieveRows flagsBase=bits2416 := by decide +kernel
theorem tabs2416 : tab2416=bytePrefixes bits2416 0 1024 := by decide +kernel
def leaf2416 : CountRange 19791872 19800064 1258185 1258685 := by
  apply makeRange (bytes:=1024) (mask:=bits2416) (tab:=tab2416) _ tabs2416 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19791872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2416
def bits2417 : ℕ := eval% primeBits 8192 19800064 sieveRows flagsBase
def tab2417 : ℕ := eval% bytePrefixes bits2417 0 1024
theorem raw2417 : primeBits 8192 19800064 sieveRows flagsBase=bits2417 := by decide +kernel
theorem tabs2417 : tab2417=bytePrefixes bits2417 0 1024 := by decide +kernel
def leaf2417 : CountRange 19800064 19808256 1258685 1259179 := by
  apply makeRange (bytes:=1024) (mask:=bits2417) (tab:=tab2417) _ tabs2417 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19800064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2417
def bits2418 : ℕ := eval% primeBits 8192 19808256 sieveRows flagsBase
def tab2418 : ℕ := eval% bytePrefixes bits2418 0 1024
theorem raw2418 : primeBits 8192 19808256 sieveRows flagsBase=bits2418 := by decide +kernel
theorem tabs2418 : tab2418=bytePrefixes bits2418 0 1024 := by decide +kernel
def leaf2418 : CountRange 19808256 19816448 1259179 1259661 := by
  apply makeRange (bytes:=1024) (mask:=bits2418) (tab:=tab2418) _ tabs2418 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19808256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2418
def bits2419 : ℕ := eval% primeBits 8192 19816448 sieveRows flagsBase
def tab2419 : ℕ := eval% bytePrefixes bits2419 0 1024
theorem raw2419 : primeBits 8192 19816448 sieveRows flagsBase=bits2419 := by decide +kernel
theorem tabs2419 : tab2419=bytePrefixes bits2419 0 1024 := by decide +kernel
def leaf2419 : CountRange 19816448 19824640 1259661 1260158 := by
  apply makeRange (bytes:=1024) (mask:=bits2419) (tab:=tab2419) _ tabs2419 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19816448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2419
def bits2420 : ℕ := eval% primeBits 8192 19824640 sieveRows flagsBase
def tab2420 : ℕ := eval% bytePrefixes bits2420 0 1024
theorem raw2420 : primeBits 8192 19824640 sieveRows flagsBase=bits2420 := by decide +kernel
theorem tabs2420 : tab2420=bytePrefixes bits2420 0 1024 := by decide +kernel
def leaf2420 : CountRange 19824640 19832832 1260158 1260636 := by
  apply makeRange (bytes:=1024) (mask:=bits2420) (tab:=tab2420) _ tabs2420 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19824640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2420
def bits2421 : ℕ := eval% primeBits 8192 19832832 sieveRows flagsBase
def tab2421 : ℕ := eval% bytePrefixes bits2421 0 1024
theorem raw2421 : primeBits 8192 19832832 sieveRows flagsBase=bits2421 := by decide +kernel
theorem tabs2421 : tab2421=bytePrefixes bits2421 0 1024 := by decide +kernel
def leaf2421 : CountRange 19832832 19841024 1260636 1261100 := by
  apply makeRange (bytes:=1024) (mask:=bits2421) (tab:=tab2421) _ tabs2421 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19832832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2421
def bits2422 : ℕ := eval% primeBits 8192 19841024 sieveRows flagsBase
def tab2422 : ℕ := eval% bytePrefixes bits2422 0 1024
theorem raw2422 : primeBits 8192 19841024 sieveRows flagsBase=bits2422 := by decide +kernel
theorem tabs2422 : tab2422=bytePrefixes bits2422 0 1024 := by decide +kernel
def leaf2422 : CountRange 19841024 19849216 1261100 1261615 := by
  apply makeRange (bytes:=1024) (mask:=bits2422) (tab:=tab2422) _ tabs2422 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19841024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2422
def bits2423 : ℕ := eval% primeBits 8192 19849216 sieveRows flagsBase
def tab2423 : ℕ := eval% bytePrefixes bits2423 0 1024
theorem raw2423 : primeBits 8192 19849216 sieveRows flagsBase=bits2423 := by decide +kernel
theorem tabs2423 : tab2423=bytePrefixes bits2423 0 1024 := by decide +kernel
def leaf2423 : CountRange 19849216 19857408 1261615 1262111 := by
  apply makeRange (bytes:=1024) (mask:=bits2423) (tab:=tab2423) _ tabs2423 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19849216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2423
def bits2424 : ℕ := eval% primeBits 8192 19857408 sieveRows flagsBase
def tab2424 : ℕ := eval% bytePrefixes bits2424 0 1024
theorem raw2424 : primeBits 8192 19857408 sieveRows flagsBase=bits2424 := by decide +kernel
theorem tabs2424 : tab2424=bytePrefixes bits2424 0 1024 := by decide +kernel
def leaf2424 : CountRange 19857408 19865600 1262111 1262591 := by
  apply makeRange (bytes:=1024) (mask:=bits2424) (tab:=tab2424) _ tabs2424 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19857408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2424
def bits2425 : ℕ := eval% primeBits 8192 19865600 sieveRows flagsBase
def tab2425 : ℕ := eval% bytePrefixes bits2425 0 1024
theorem raw2425 : primeBits 8192 19865600 sieveRows flagsBase=bits2425 := by decide +kernel
theorem tabs2425 : tab2425=bytePrefixes bits2425 0 1024 := by decide +kernel
def leaf2425 : CountRange 19865600 19873792 1262591 1263077 := by
  apply makeRange (bytes:=1024) (mask:=bits2425) (tab:=tab2425) _ tabs2425 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19865600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2425
def bits2426 : ℕ := eval% primeBits 8192 19873792 sieveRows flagsBase
def tab2426 : ℕ := eval% bytePrefixes bits2426 0 1024
theorem raw2426 : primeBits 8192 19873792 sieveRows flagsBase=bits2426 := by decide +kernel
theorem tabs2426 : tab2426=bytePrefixes bits2426 0 1024 := by decide +kernel
def leaf2426 : CountRange 19873792 19881984 1263077 1263562 := by
  apply makeRange (bytes:=1024) (mask:=bits2426) (tab:=tab2426) _ tabs2426 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19873792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2426
def bits2427 : ℕ := eval% primeBits 8192 19881984 sieveRows flagsBase
def tab2427 : ℕ := eval% bytePrefixes bits2427 0 1024
theorem raw2427 : primeBits 8192 19881984 sieveRows flagsBase=bits2427 := by decide +kernel
theorem tabs2427 : tab2427=bytePrefixes bits2427 0 1024 := by decide +kernel
def leaf2427 : CountRange 19881984 19890176 1263562 1264063 := by
  apply makeRange (bytes:=1024) (mask:=bits2427) (tab:=tab2427) _ tabs2427 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19881984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2427
def bits2428 : ℕ := eval% primeBits 8192 19890176 sieveRows flagsBase
def tab2428 : ℕ := eval% bytePrefixes bits2428 0 1024
theorem raw2428 : primeBits 8192 19890176 sieveRows flagsBase=bits2428 := by decide +kernel
theorem tabs2428 : tab2428=bytePrefixes bits2428 0 1024 := by decide +kernel
def leaf2428 : CountRange 19890176 19898368 1264063 1264520 := by
  apply makeRange (bytes:=1024) (mask:=bits2428) (tab:=tab2428) _ tabs2428 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19890176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2428
def bits2429 : ℕ := eval% primeBits 8192 19898368 sieveRows flagsBase
def tab2429 : ℕ := eval% bytePrefixes bits2429 0 1024
theorem raw2429 : primeBits 8192 19898368 sieveRows flagsBase=bits2429 := by decide +kernel
theorem tabs2429 : tab2429=bytePrefixes bits2429 0 1024 := by decide +kernel
def leaf2429 : CountRange 19898368 19906560 1264520 1265007 := by
  apply makeRange (bytes:=1024) (mask:=bits2429) (tab:=tab2429) _ tabs2429 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19898368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2429
def bits2430 : ℕ := eval% primeBits 8192 19906560 sieveRows flagsBase
def tab2430 : ℕ := eval% bytePrefixes bits2430 0 1024
theorem raw2430 : primeBits 8192 19906560 sieveRows flagsBase=bits2430 := by decide +kernel
theorem tabs2430 : tab2430=bytePrefixes bits2430 0 1024 := by decide +kernel
def leaf2430 : CountRange 19906560 19914752 1265007 1265493 := by
  apply makeRange (bytes:=1024) (mask:=bits2430) (tab:=tab2430) _ tabs2430 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19906560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2430
def bits2431 : ℕ := eval% primeBits 8192 19914752 sieveRows flagsBase
def tab2431 : ℕ := eval% bytePrefixes bits2431 0 1024
theorem raw2431 : primeBits 8192 19914752 sieveRows flagsBase=bits2431 := by decide +kernel
theorem tabs2431 : tab2431=bytePrefixes bits2431 0 1024 := by decide +kernel
def leaf2431 : CountRange 19914752 19922944 1265493 1266011 := by
  apply makeRange (bytes:=1024) (mask:=bits2431) (tab:=tab2431) _ tabs2431 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19914752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2431
def group75 : CountRange 19660800 19922944 1250343 1266011 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2400 leaf2401) (joinRange leaf2402 leaf2403)) (joinRange (joinRange leaf2404 leaf2405) (joinRange leaf2406 leaf2407))) (joinRange (joinRange (joinRange leaf2408 leaf2409) (joinRange leaf2410 leaf2411)) (joinRange (joinRange leaf2412 leaf2413) (joinRange leaf2414 leaf2415)))) (joinRange (joinRange (joinRange (joinRange leaf2416 leaf2417) (joinRange leaf2418 leaf2419)) (joinRange (joinRange leaf2420 leaf2421) (joinRange leaf2422 leaf2423))) (joinRange (joinRange (joinRange leaf2424 leaf2425) (joinRange leaf2426 leaf2427)) (joinRange (joinRange leaf2428 leaf2429) (joinRange leaf2430 leaf2431)))))
end FiroozCount.R11
