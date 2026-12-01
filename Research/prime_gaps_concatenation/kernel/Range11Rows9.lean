import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits288 : ℕ := eval% primeBits 8192 2359296 sieveRows flagsBase
def tab288 : ℕ := eval% bytePrefixes bits288 0 1024
theorem raw288 : primeBits 8192 2359296 sieveRows flagsBase=bits288 := by decide +kernel
theorem tabs288 : tab288=bytePrefixes bits288 0 1024 := by decide +kernel
def leaf288 : CountRange 2359296 2367488 173514 174080 := by
  apply makeRange (bytes:=1024) (mask:=bits288) (tab:=tab288) _ tabs288 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2359296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw288
def bits289 : ℕ := eval% primeBits 8192 2367488 sieveRows flagsBase
def tab289 : ℕ := eval% bytePrefixes bits289 0 1024
theorem raw289 : primeBits 8192 2367488 sieveRows flagsBase=bits289 := by decide +kernel
theorem tabs289 : tab289=bytePrefixes bits289 0 1024 := by decide +kernel
def leaf289 : CountRange 2367488 2375680 174080 174621 := by
  apply makeRange (bytes:=1024) (mask:=bits289) (tab:=tab289) _ tabs289 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2367488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw289
def bits290 : ℕ := eval% primeBits 8192 2375680 sieveRows flagsBase
def tab290 : ℕ := eval% bytePrefixes bits290 0 1024
theorem raw290 : primeBits 8192 2375680 sieveRows flagsBase=bits290 := by decide +kernel
theorem tabs290 : tab290=bytePrefixes bits290 0 1024 := by decide +kernel
def leaf290 : CountRange 2375680 2383872 174621 175192 := by
  apply makeRange (bytes:=1024) (mask:=bits290) (tab:=tab290) _ tabs290 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2375680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw290
def bits291 : ℕ := eval% primeBits 8192 2383872 sieveRows flagsBase
def tab291 : ℕ := eval% bytePrefixes bits291 0 1024
theorem raw291 : primeBits 8192 2383872 sieveRows flagsBase=bits291 := by decide +kernel
theorem tabs291 : tab291=bytePrefixes bits291 0 1024 := by decide +kernel
def leaf291 : CountRange 2383872 2392064 175192 175761 := by
  apply makeRange (bytes:=1024) (mask:=bits291) (tab:=tab291) _ tabs291 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2383872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw291
def bits292 : ℕ := eval% primeBits 8192 2392064 sieveRows flagsBase
def tab292 : ℕ := eval% bytePrefixes bits292 0 1024
theorem raw292 : primeBits 8192 2392064 sieveRows flagsBase=bits292 := by decide +kernel
theorem tabs292 : tab292=bytePrefixes bits292 0 1024 := by decide +kernel
def leaf292 : CountRange 2392064 2400256 175761 176321 := by
  apply makeRange (bytes:=1024) (mask:=bits292) (tab:=tab292) _ tabs292 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2392064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw292
def bits293 : ℕ := eval% primeBits 8192 2400256 sieveRows flagsBase
def tab293 : ℕ := eval% bytePrefixes bits293 0 1024
theorem raw293 : primeBits 8192 2400256 sieveRows flagsBase=bits293 := by decide +kernel
theorem tabs293 : tab293=bytePrefixes bits293 0 1024 := by decide +kernel
def leaf293 : CountRange 2400256 2408448 176321 176861 := by
  apply makeRange (bytes:=1024) (mask:=bits293) (tab:=tab293) _ tabs293 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2400256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw293
def bits294 : ℕ := eval% primeBits 8192 2408448 sieveRows flagsBase
def tab294 : ℕ := eval% bytePrefixes bits294 0 1024
theorem raw294 : primeBits 8192 2408448 sieveRows flagsBase=bits294 := by decide +kernel
theorem tabs294 : tab294=bytePrefixes bits294 0 1024 := by decide +kernel
def leaf294 : CountRange 2408448 2416640 176861 177419 := by
  apply makeRange (bytes:=1024) (mask:=bits294) (tab:=tab294) _ tabs294 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2408448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw294
def bits295 : ℕ := eval% primeBits 8192 2416640 sieveRows flagsBase
def tab295 : ℕ := eval% bytePrefixes bits295 0 1024
theorem raw295 : primeBits 8192 2416640 sieveRows flagsBase=bits295 := by decide +kernel
theorem tabs295 : tab295=bytePrefixes bits295 0 1024 := by decide +kernel
def leaf295 : CountRange 2416640 2424832 177419 177974 := by
  apply makeRange (bytes:=1024) (mask:=bits295) (tab:=tab295) _ tabs295 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2416640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw295
def bits296 : ℕ := eval% primeBits 8192 2424832 sieveRows flagsBase
def tab296 : ℕ := eval% bytePrefixes bits296 0 1024
theorem raw296 : primeBits 8192 2424832 sieveRows flagsBase=bits296 := by decide +kernel
theorem tabs296 : tab296=bytePrefixes bits296 0 1024 := by decide +kernel
def leaf296 : CountRange 2424832 2433024 177974 178523 := by
  apply makeRange (bytes:=1024) (mask:=bits296) (tab:=tab296) _ tabs296 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2424832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw296
def bits297 : ℕ := eval% primeBits 8192 2433024 sieveRows flagsBase
def tab297 : ℕ := eval% bytePrefixes bits297 0 1024
theorem raw297 : primeBits 8192 2433024 sieveRows flagsBase=bits297 := by decide +kernel
theorem tabs297 : tab297=bytePrefixes bits297 0 1024 := by decide +kernel
def leaf297 : CountRange 2433024 2441216 178523 179082 := by
  apply makeRange (bytes:=1024) (mask:=bits297) (tab:=tab297) _ tabs297 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2433024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw297
def bits298 : ℕ := eval% primeBits 8192 2441216 sieveRows flagsBase
def tab298 : ℕ := eval% bytePrefixes bits298 0 1024
theorem raw298 : primeBits 8192 2441216 sieveRows flagsBase=bits298 := by decide +kernel
theorem tabs298 : tab298=bytePrefixes bits298 0 1024 := by decide +kernel
def leaf298 : CountRange 2441216 2449408 179082 179638 := by
  apply makeRange (bytes:=1024) (mask:=bits298) (tab:=tab298) _ tabs298 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2441216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw298
def bits299 : ℕ := eval% primeBits 8192 2449408 sieveRows flagsBase
def tab299 : ℕ := eval% bytePrefixes bits299 0 1024
theorem raw299 : primeBits 8192 2449408 sieveRows flagsBase=bits299 := by decide +kernel
theorem tabs299 : tab299=bytePrefixes bits299 0 1024 := by decide +kernel
def leaf299 : CountRange 2449408 2457600 179638 180197 := by
  apply makeRange (bytes:=1024) (mask:=bits299) (tab:=tab299) _ tabs299 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2449408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw299
def bits300 : ℕ := eval% primeBits 8192 2457600 sieveRows flagsBase
def tab300 : ℕ := eval% bytePrefixes bits300 0 1024
theorem raw300 : primeBits 8192 2457600 sieveRows flagsBase=bits300 := by decide +kernel
theorem tabs300 : tab300=bytePrefixes bits300 0 1024 := by decide +kernel
def leaf300 : CountRange 2457600 2465792 180197 180769 := by
  apply makeRange (bytes:=1024) (mask:=bits300) (tab:=tab300) _ tabs300 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2457600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw300
def bits301 : ℕ := eval% primeBits 8192 2465792 sieveRows flagsBase
def tab301 : ℕ := eval% bytePrefixes bits301 0 1024
theorem raw301 : primeBits 8192 2465792 sieveRows flagsBase=bits301 := by decide +kernel
theorem tabs301 : tab301=bytePrefixes bits301 0 1024 := by decide +kernel
def leaf301 : CountRange 2465792 2473984 180769 181311 := by
  apply makeRange (bytes:=1024) (mask:=bits301) (tab:=tab301) _ tabs301 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2465792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw301
def bits302 : ℕ := eval% primeBits 8192 2473984 sieveRows flagsBase
def tab302 : ℕ := eval% bytePrefixes bits302 0 1024
theorem raw302 : primeBits 8192 2473984 sieveRows flagsBase=bits302 := by decide +kernel
theorem tabs302 : tab302=bytePrefixes bits302 0 1024 := by decide +kernel
def leaf302 : CountRange 2473984 2482176 181311 181858 := by
  apply makeRange (bytes:=1024) (mask:=bits302) (tab:=tab302) _ tabs302 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2473984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw302
def bits303 : ℕ := eval% primeBits 8192 2482176 sieveRows flagsBase
def tab303 : ℕ := eval% bytePrefixes bits303 0 1024
theorem raw303 : primeBits 8192 2482176 sieveRows flagsBase=bits303 := by decide +kernel
theorem tabs303 : tab303=bytePrefixes bits303 0 1024 := by decide +kernel
def leaf303 : CountRange 2482176 2490368 181858 182420 := by
  apply makeRange (bytes:=1024) (mask:=bits303) (tab:=tab303) _ tabs303 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2482176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw303
def bits304 : ℕ := eval% primeBits 8192 2490368 sieveRows flagsBase
def tab304 : ℕ := eval% bytePrefixes bits304 0 1024
theorem raw304 : primeBits 8192 2490368 sieveRows flagsBase=bits304 := by decide +kernel
theorem tabs304 : tab304=bytePrefixes bits304 0 1024 := by decide +kernel
def leaf304 : CountRange 2490368 2498560 182420 182973 := by
  apply makeRange (bytes:=1024) (mask:=bits304) (tab:=tab304) _ tabs304 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2490368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw304
def bits305 : ℕ := eval% primeBits 8192 2498560 sieveRows flagsBase
def tab305 : ℕ := eval% bytePrefixes bits305 0 1024
theorem raw305 : primeBits 8192 2498560 sieveRows flagsBase=bits305 := by decide +kernel
theorem tabs305 : tab305=bytePrefixes bits305 0 1024 := by decide +kernel
def leaf305 : CountRange 2498560 2506752 182973 183536 := by
  apply makeRange (bytes:=1024) (mask:=bits305) (tab:=tab305) _ tabs305 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2498560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw305
def bits306 : ℕ := eval% primeBits 8192 2506752 sieveRows flagsBase
def tab306 : ℕ := eval% bytePrefixes bits306 0 1024
theorem raw306 : primeBits 8192 2506752 sieveRows flagsBase=bits306 := by decide +kernel
theorem tabs306 : tab306=bytePrefixes bits306 0 1024 := by decide +kernel
def leaf306 : CountRange 2506752 2514944 183536 184091 := by
  apply makeRange (bytes:=1024) (mask:=bits306) (tab:=tab306) _ tabs306 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2506752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw306
def bits307 : ℕ := eval% primeBits 8192 2514944 sieveRows flagsBase
def tab307 : ℕ := eval% bytePrefixes bits307 0 1024
theorem raw307 : primeBits 8192 2514944 sieveRows flagsBase=bits307 := by decide +kernel
theorem tabs307 : tab307=bytePrefixes bits307 0 1024 := by decide +kernel
def leaf307 : CountRange 2514944 2523136 184091 184634 := by
  apply makeRange (bytes:=1024) (mask:=bits307) (tab:=tab307) _ tabs307 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2514944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw307
def bits308 : ℕ := eval% primeBits 8192 2523136 sieveRows flagsBase
def tab308 : ℕ := eval% bytePrefixes bits308 0 1024
theorem raw308 : primeBits 8192 2523136 sieveRows flagsBase=bits308 := by decide +kernel
theorem tabs308 : tab308=bytePrefixes bits308 0 1024 := by decide +kernel
def leaf308 : CountRange 2523136 2531328 184634 185218 := by
  apply makeRange (bytes:=1024) (mask:=bits308) (tab:=tab308) _ tabs308 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2523136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw308
def bits309 : ℕ := eval% primeBits 8192 2531328 sieveRows flagsBase
def tab309 : ℕ := eval% bytePrefixes bits309 0 1024
theorem raw309 : primeBits 8192 2531328 sieveRows flagsBase=bits309 := by decide +kernel
theorem tabs309 : tab309=bytePrefixes bits309 0 1024 := by decide +kernel
def leaf309 : CountRange 2531328 2539520 185218 185766 := by
  apply makeRange (bytes:=1024) (mask:=bits309) (tab:=tab309) _ tabs309 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2531328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw309
def bits310 : ℕ := eval% primeBits 8192 2539520 sieveRows flagsBase
def tab310 : ℕ := eval% bytePrefixes bits310 0 1024
theorem raw310 : primeBits 8192 2539520 sieveRows flagsBase=bits310 := by decide +kernel
theorem tabs310 : tab310=bytePrefixes bits310 0 1024 := by decide +kernel
def leaf310 : CountRange 2539520 2547712 185766 186298 := by
  apply makeRange (bytes:=1024) (mask:=bits310) (tab:=tab310) _ tabs310 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2539520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw310
def bits311 : ℕ := eval% primeBits 8192 2547712 sieveRows flagsBase
def tab311 : ℕ := eval% bytePrefixes bits311 0 1024
theorem raw311 : primeBits 8192 2547712 sieveRows flagsBase=bits311 := by decide +kernel
theorem tabs311 : tab311=bytePrefixes bits311 0 1024 := by decide +kernel
def leaf311 : CountRange 2547712 2555904 186298 186866 := by
  apply makeRange (bytes:=1024) (mask:=bits311) (tab:=tab311) _ tabs311 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2547712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw311
def bits312 : ℕ := eval% primeBits 8192 2555904 sieveRows flagsBase
def tab312 : ℕ := eval% bytePrefixes bits312 0 1024
theorem raw312 : primeBits 8192 2555904 sieveRows flagsBase=bits312 := by decide +kernel
theorem tabs312 : tab312=bytePrefixes bits312 0 1024 := by decide +kernel
def leaf312 : CountRange 2555904 2564096 186866 187423 := by
  apply makeRange (bytes:=1024) (mask:=bits312) (tab:=tab312) _ tabs312 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2555904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw312
def bits313 : ℕ := eval% primeBits 8192 2564096 sieveRows flagsBase
def tab313 : ℕ := eval% bytePrefixes bits313 0 1024
theorem raw313 : primeBits 8192 2564096 sieveRows flagsBase=bits313 := by decide +kernel
theorem tabs313 : tab313=bytePrefixes bits313 0 1024 := by decide +kernel
def leaf313 : CountRange 2564096 2572288 187423 187974 := by
  apply makeRange (bytes:=1024) (mask:=bits313) (tab:=tab313) _ tabs313 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2564096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw313
def bits314 : ℕ := eval% primeBits 8192 2572288 sieveRows flagsBase
def tab314 : ℕ := eval% bytePrefixes bits314 0 1024
theorem raw314 : primeBits 8192 2572288 sieveRows flagsBase=bits314 := by decide +kernel
theorem tabs314 : tab314=bytePrefixes bits314 0 1024 := by decide +kernel
def leaf314 : CountRange 2572288 2580480 187974 188538 := by
  apply makeRange (bytes:=1024) (mask:=bits314) (tab:=tab314) _ tabs314 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2572288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw314
def bits315 : ℕ := eval% primeBits 8192 2580480 sieveRows flagsBase
def tab315 : ℕ := eval% bytePrefixes bits315 0 1024
theorem raw315 : primeBits 8192 2580480 sieveRows flagsBase=bits315 := by decide +kernel
theorem tabs315 : tab315=bytePrefixes bits315 0 1024 := by decide +kernel
def leaf315 : CountRange 2580480 2588672 188538 189111 := by
  apply makeRange (bytes:=1024) (mask:=bits315) (tab:=tab315) _ tabs315 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2580480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw315
def bits316 : ℕ := eval% primeBits 8192 2588672 sieveRows flagsBase
def tab316 : ℕ := eval% bytePrefixes bits316 0 1024
theorem raw316 : primeBits 8192 2588672 sieveRows flagsBase=bits316 := by decide +kernel
theorem tabs316 : tab316=bytePrefixes bits316 0 1024 := by decide +kernel
def leaf316 : CountRange 2588672 2596864 189111 189665 := by
  apply makeRange (bytes:=1024) (mask:=bits316) (tab:=tab316) _ tabs316 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2588672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw316
def bits317 : ℕ := eval% primeBits 8192 2596864 sieveRows flagsBase
def tab317 : ℕ := eval% bytePrefixes bits317 0 1024
theorem raw317 : primeBits 8192 2596864 sieveRows flagsBase=bits317 := by decide +kernel
theorem tabs317 : tab317=bytePrefixes bits317 0 1024 := by decide +kernel
def leaf317 : CountRange 2596864 2605056 189665 190210 := by
  apply makeRange (bytes:=1024) (mask:=bits317) (tab:=tab317) _ tabs317 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2596864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw317
def bits318 : ℕ := eval% primeBits 8192 2605056 sieveRows flagsBase
def tab318 : ℕ := eval% bytePrefixes bits318 0 1024
theorem raw318 : primeBits 8192 2605056 sieveRows flagsBase=bits318 := by decide +kernel
theorem tabs318 : tab318=bytePrefixes bits318 0 1024 := by decide +kernel
def leaf318 : CountRange 2605056 2613248 190210 190757 := by
  apply makeRange (bytes:=1024) (mask:=bits318) (tab:=tab318) _ tabs318 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2605056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw318
def bits319 : ℕ := eval% primeBits 8192 2613248 sieveRows flagsBase
def tab319 : ℕ := eval% bytePrefixes bits319 0 1024
theorem raw319 : primeBits 8192 2613248 sieveRows flagsBase=bits319 := by decide +kernel
theorem tabs319 : tab319=bytePrefixes bits319 0 1024 := by decide +kernel
def leaf319 : CountRange 2613248 2621440 190757 191308 := by
  apply makeRange (bytes:=1024) (mask:=bits319) (tab:=tab319) _ tabs319 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2613248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw319
def group9 : CountRange 2359296 2621440 173514 191308 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf288 leaf289) (joinRange leaf290 leaf291)) (joinRange (joinRange leaf292 leaf293) (joinRange leaf294 leaf295))) (joinRange (joinRange (joinRange leaf296 leaf297) (joinRange leaf298 leaf299)) (joinRange (joinRange leaf300 leaf301) (joinRange leaf302 leaf303)))) (joinRange (joinRange (joinRange (joinRange leaf304 leaf305) (joinRange leaf306 leaf307)) (joinRange (joinRange leaf308 leaf309) (joinRange leaf310 leaf311))) (joinRange (joinRange (joinRange leaf312 leaf313) (joinRange leaf314 leaf315)) (joinRange (joinRange leaf316 leaf317) (joinRange leaf318 leaf319)))))
end FiroozCount.R11
