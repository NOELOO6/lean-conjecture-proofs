import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits352 : ℕ := eval% primeBits 8192 2883584 sieveRows flagsBase
def tab352 : ℕ := eval% bytePrefixes bits352 0 1024
theorem raw352 : primeBits 8192 2883584 sieveRows flagsBase=bits352 := by decide +kernel
theorem tabs352 : tab352=bytePrefixes bits352 0 1024 := by decide +kernel
def leaf352 : CountRange 2883584 2891776 209014 209568 := by
  apply makeRange (bytes:=1024) (mask:=bits352) (tab:=tab352) _ tabs352 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2883584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw352
def bits353 : ℕ := eval% primeBits 8192 2891776 sieveRows flagsBase
def tab353 : ℕ := eval% bytePrefixes bits353 0 1024
theorem raw353 : primeBits 8192 2891776 sieveRows flagsBase=bits353 := by decide +kernel
theorem tabs353 : tab353=bytePrefixes bits353 0 1024 := by decide +kernel
def leaf353 : CountRange 2891776 2899968 209568 210106 := by
  apply makeRange (bytes:=1024) (mask:=bits353) (tab:=tab353) _ tabs353 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2891776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw353
def bits354 : ℕ := eval% primeBits 8192 2899968 sieveRows flagsBase
def tab354 : ℕ := eval% bytePrefixes bits354 0 1024
theorem raw354 : primeBits 8192 2899968 sieveRows flagsBase=bits354 := by decide +kernel
theorem tabs354 : tab354=bytePrefixes bits354 0 1024 := by decide +kernel
def leaf354 : CountRange 2899968 2908160 210106 210661 := by
  apply makeRange (bytes:=1024) (mask:=bits354) (tab:=tab354) _ tabs354 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2899968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw354
def bits355 : ℕ := eval% primeBits 8192 2908160 sieveRows flagsBase
def tab355 : ℕ := eval% bytePrefixes bits355 0 1024
theorem raw355 : primeBits 8192 2908160 sieveRows flagsBase=bits355 := by decide +kernel
theorem tabs355 : tab355=bytePrefixes bits355 0 1024 := by decide +kernel
def leaf355 : CountRange 2908160 2916352 210661 211205 := by
  apply makeRange (bytes:=1024) (mask:=bits355) (tab:=tab355) _ tabs355 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2908160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw355
def bits356 : ℕ := eval% primeBits 8192 2916352 sieveRows flagsBase
def tab356 : ℕ := eval% bytePrefixes bits356 0 1024
theorem raw356 : primeBits 8192 2916352 sieveRows flagsBase=bits356 := by decide +kernel
theorem tabs356 : tab356=bytePrefixes bits356 0 1024 := by decide +kernel
def leaf356 : CountRange 2916352 2924544 211205 211765 := by
  apply makeRange (bytes:=1024) (mask:=bits356) (tab:=tab356) _ tabs356 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2916352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw356
def bits357 : ℕ := eval% primeBits 8192 2924544 sieveRows flagsBase
def tab357 : ℕ := eval% bytePrefixes bits357 0 1024
theorem raw357 : primeBits 8192 2924544 sieveRows flagsBase=bits357 := by decide +kernel
theorem tabs357 : tab357=bytePrefixes bits357 0 1024 := by decide +kernel
def leaf357 : CountRange 2924544 2932736 211765 212305 := by
  apply makeRange (bytes:=1024) (mask:=bits357) (tab:=tab357) _ tabs357 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2924544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw357
def bits358 : ℕ := eval% primeBits 8192 2932736 sieveRows flagsBase
def tab358 : ℕ := eval% bytePrefixes bits358 0 1024
theorem raw358 : primeBits 8192 2932736 sieveRows flagsBase=bits358 := by decide +kernel
theorem tabs358 : tab358=bytePrefixes bits358 0 1024 := by decide +kernel
def leaf358 : CountRange 2932736 2940928 212305 212863 := by
  apply makeRange (bytes:=1024) (mask:=bits358) (tab:=tab358) _ tabs358 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2932736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw358
def bits359 : ℕ := eval% primeBits 8192 2940928 sieveRows flagsBase
def tab359 : ℕ := eval% bytePrefixes bits359 0 1024
theorem raw359 : primeBits 8192 2940928 sieveRows flagsBase=bits359 := by decide +kernel
theorem tabs359 : tab359=bytePrefixes bits359 0 1024 := by decide +kernel
def leaf359 : CountRange 2940928 2949120 212863 213390 := by
  apply makeRange (bytes:=1024) (mask:=bits359) (tab:=tab359) _ tabs359 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2940928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw359
def bits360 : ℕ := eval% primeBits 8192 2949120 sieveRows flagsBase
def tab360 : ℕ := eval% bytePrefixes bits360 0 1024
theorem raw360 : primeBits 8192 2949120 sieveRows flagsBase=bits360 := by decide +kernel
theorem tabs360 : tab360=bytePrefixes bits360 0 1024 := by decide +kernel
def leaf360 : CountRange 2949120 2957312 213390 213929 := by
  apply makeRange (bytes:=1024) (mask:=bits360) (tab:=tab360) _ tabs360 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2949120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw360
def bits361 : ℕ := eval% primeBits 8192 2957312 sieveRows flagsBase
def tab361 : ℕ := eval% bytePrefixes bits361 0 1024
theorem raw361 : primeBits 8192 2957312 sieveRows flagsBase=bits361 := by decide +kernel
theorem tabs361 : tab361=bytePrefixes bits361 0 1024 := by decide +kernel
def leaf361 : CountRange 2957312 2965504 213929 214492 := by
  apply makeRange (bytes:=1024) (mask:=bits361) (tab:=tab361) _ tabs361 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2957312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw361
def bits362 : ℕ := eval% primeBits 8192 2965504 sieveRows flagsBase
def tab362 : ℕ := eval% bytePrefixes bits362 0 1024
theorem raw362 : primeBits 8192 2965504 sieveRows flagsBase=bits362 := by decide +kernel
theorem tabs362 : tab362=bytePrefixes bits362 0 1024 := by decide +kernel
def leaf362 : CountRange 2965504 2973696 214492 215042 := by
  apply makeRange (bytes:=1024) (mask:=bits362) (tab:=tab362) _ tabs362 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2965504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw362
def bits363 : ℕ := eval% primeBits 8192 2973696 sieveRows flagsBase
def tab363 : ℕ := eval% bytePrefixes bits363 0 1024
theorem raw363 : primeBits 8192 2973696 sieveRows flagsBase=bits363 := by decide +kernel
theorem tabs363 : tab363=bytePrefixes bits363 0 1024 := by decide +kernel
def leaf363 : CountRange 2973696 2981888 215042 215594 := by
  apply makeRange (bytes:=1024) (mask:=bits363) (tab:=tab363) _ tabs363 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2973696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw363
def bits364 : ℕ := eval% primeBits 8192 2981888 sieveRows flagsBase
def tab364 : ℕ := eval% bytePrefixes bits364 0 1024
theorem raw364 : primeBits 8192 2981888 sieveRows flagsBase=bits364 := by decide +kernel
theorem tabs364 : tab364=bytePrefixes bits364 0 1024 := by decide +kernel
def leaf364 : CountRange 2981888 2990080 215594 216137 := by
  apply makeRange (bytes:=1024) (mask:=bits364) (tab:=tab364) _ tabs364 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2981888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw364
def bits365 : ℕ := eval% primeBits 8192 2990080 sieveRows flagsBase
def tab365 : ℕ := eval% bytePrefixes bits365 0 1024
theorem raw365 : primeBits 8192 2990080 sieveRows flagsBase=bits365 := by decide +kernel
theorem tabs365 : tab365=bytePrefixes bits365 0 1024 := by decide +kernel
def leaf365 : CountRange 2990080 2998272 216137 216703 := by
  apply makeRange (bytes:=1024) (mask:=bits365) (tab:=tab365) _ tabs365 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2990080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw365
def bits366 : ℕ := eval% primeBits 8192 2998272 sieveRows flagsBase
def tab366 : ℕ := eval% bytePrefixes bits366 0 1024
theorem raw366 : primeBits 8192 2998272 sieveRows flagsBase=bits366 := by decide +kernel
theorem tabs366 : tab366=bytePrefixes bits366 0 1024 := by decide +kernel
def leaf366 : CountRange 2998272 3006464 216703 217250 := by
  apply makeRange (bytes:=1024) (mask:=bits366) (tab:=tab366) _ tabs366 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2998272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw366
def bits367 : ℕ := eval% primeBits 8192 3006464 sieveRows flagsBase
def tab367 : ℕ := eval% bytePrefixes bits367 0 1024
theorem raw367 : primeBits 8192 3006464 sieveRows flagsBase=bits367 := by decide +kernel
theorem tabs367 : tab367=bytePrefixes bits367 0 1024 := by decide +kernel
def leaf367 : CountRange 3006464 3014656 217250 217807 := by
  apply makeRange (bytes:=1024) (mask:=bits367) (tab:=tab367) _ tabs367 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3006464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw367
def bits368 : ℕ := eval% primeBits 8192 3014656 sieveRows flagsBase
def tab368 : ℕ := eval% bytePrefixes bits368 0 1024
theorem raw368 : primeBits 8192 3014656 sieveRows flagsBase=bits368 := by decide +kernel
theorem tabs368 : tab368=bytePrefixes bits368 0 1024 := by decide +kernel
def leaf368 : CountRange 3014656 3022848 217807 218336 := by
  apply makeRange (bytes:=1024) (mask:=bits368) (tab:=tab368) _ tabs368 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3014656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw368
def bits369 : ℕ := eval% primeBits 8192 3022848 sieveRows flagsBase
def tab369 : ℕ := eval% bytePrefixes bits369 0 1024
theorem raw369 : primeBits 8192 3022848 sieveRows flagsBase=bits369 := by decide +kernel
theorem tabs369 : tab369=bytePrefixes bits369 0 1024 := by decide +kernel
def leaf369 : CountRange 3022848 3031040 218336 218882 := by
  apply makeRange (bytes:=1024) (mask:=bits369) (tab:=tab369) _ tabs369 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3022848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw369
def bits370 : ℕ := eval% primeBits 8192 3031040 sieveRows flagsBase
def tab370 : ℕ := eval% bytePrefixes bits370 0 1024
theorem raw370 : primeBits 8192 3031040 sieveRows flagsBase=bits370 := by decide +kernel
theorem tabs370 : tab370=bytePrefixes bits370 0 1024 := by decide +kernel
def leaf370 : CountRange 3031040 3039232 218882 219420 := by
  apply makeRange (bytes:=1024) (mask:=bits370) (tab:=tab370) _ tabs370 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3031040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw370
def bits371 : ℕ := eval% primeBits 8192 3039232 sieveRows flagsBase
def tab371 : ℕ := eval% bytePrefixes bits371 0 1024
theorem raw371 : primeBits 8192 3039232 sieveRows flagsBase=bits371 := by decide +kernel
theorem tabs371 : tab371=bytePrefixes bits371 0 1024 := by decide +kernel
def leaf371 : CountRange 3039232 3047424 219420 219973 := by
  apply makeRange (bytes:=1024) (mask:=bits371) (tab:=tab371) _ tabs371 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3039232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw371
def bits372 : ℕ := eval% primeBits 8192 3047424 sieveRows flagsBase
def tab372 : ℕ := eval% bytePrefixes bits372 0 1024
theorem raw372 : primeBits 8192 3047424 sieveRows flagsBase=bits372 := by decide +kernel
theorem tabs372 : tab372=bytePrefixes bits372 0 1024 := by decide +kernel
def leaf372 : CountRange 3047424 3055616 219973 220508 := by
  apply makeRange (bytes:=1024) (mask:=bits372) (tab:=tab372) _ tabs372 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3047424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw372
def bits373 : ℕ := eval% primeBits 8192 3055616 sieveRows flagsBase
def tab373 : ℕ := eval% bytePrefixes bits373 0 1024
theorem raw373 : primeBits 8192 3055616 sieveRows flagsBase=bits373 := by decide +kernel
theorem tabs373 : tab373=bytePrefixes bits373 0 1024 := by decide +kernel
def leaf373 : CountRange 3055616 3063808 220508 221051 := by
  apply makeRange (bytes:=1024) (mask:=bits373) (tab:=tab373) _ tabs373 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3055616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw373
def bits374 : ℕ := eval% primeBits 8192 3063808 sieveRows flagsBase
def tab374 : ℕ := eval% bytePrefixes bits374 0 1024
theorem raw374 : primeBits 8192 3063808 sieveRows flagsBase=bits374 := by decide +kernel
theorem tabs374 : tab374=bytePrefixes bits374 0 1024 := by decide +kernel
def leaf374 : CountRange 3063808 3072000 221051 221603 := by
  apply makeRange (bytes:=1024) (mask:=bits374) (tab:=tab374) _ tabs374 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3063808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw374
def bits375 : ℕ := eval% primeBits 8192 3072000 sieveRows flagsBase
def tab375 : ℕ := eval% bytePrefixes bits375 0 1024
theorem raw375 : primeBits 8192 3072000 sieveRows flagsBase=bits375 := by decide +kernel
theorem tabs375 : tab375=bytePrefixes bits375 0 1024 := by decide +kernel
def leaf375 : CountRange 3072000 3080192 221603 222165 := by
  apply makeRange (bytes:=1024) (mask:=bits375) (tab:=tab375) _ tabs375 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3072000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw375
def bits376 : ℕ := eval% primeBits 8192 3080192 sieveRows flagsBase
def tab376 : ℕ := eval% bytePrefixes bits376 0 1024
theorem raw376 : primeBits 8192 3080192 sieveRows flagsBase=bits376 := by decide +kernel
theorem tabs376 : tab376=bytePrefixes bits376 0 1024 := by decide +kernel
def leaf376 : CountRange 3080192 3088384 222165 222722 := by
  apply makeRange (bytes:=1024) (mask:=bits376) (tab:=tab376) _ tabs376 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3080192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw376
def bits377 : ℕ := eval% primeBits 8192 3088384 sieveRows flagsBase
def tab377 : ℕ := eval% bytePrefixes bits377 0 1024
theorem raw377 : primeBits 8192 3088384 sieveRows flagsBase=bits377 := by decide +kernel
theorem tabs377 : tab377=bytePrefixes bits377 0 1024 := by decide +kernel
def leaf377 : CountRange 3088384 3096576 222722 223284 := by
  apply makeRange (bytes:=1024) (mask:=bits377) (tab:=tab377) _ tabs377 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3088384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw377
def bits378 : ℕ := eval% primeBits 8192 3096576 sieveRows flagsBase
def tab378 : ℕ := eval% bytePrefixes bits378 0 1024
theorem raw378 : primeBits 8192 3096576 sieveRows flagsBase=bits378 := by decide +kernel
theorem tabs378 : tab378=bytePrefixes bits378 0 1024 := by decide +kernel
def leaf378 : CountRange 3096576 3104768 223284 223811 := by
  apply makeRange (bytes:=1024) (mask:=bits378) (tab:=tab378) _ tabs378 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3096576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw378
def bits379 : ℕ := eval% primeBits 8192 3104768 sieveRows flagsBase
def tab379 : ℕ := eval% bytePrefixes bits379 0 1024
theorem raw379 : primeBits 8192 3104768 sieveRows flagsBase=bits379 := by decide +kernel
theorem tabs379 : tab379=bytePrefixes bits379 0 1024 := by decide +kernel
def leaf379 : CountRange 3104768 3112960 223811 224358 := by
  apply makeRange (bytes:=1024) (mask:=bits379) (tab:=tab379) _ tabs379 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3104768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw379
def bits380 : ℕ := eval% primeBits 8192 3112960 sieveRows flagsBase
def tab380 : ℕ := eval% bytePrefixes bits380 0 1024
theorem raw380 : primeBits 8192 3112960 sieveRows flagsBase=bits380 := by decide +kernel
theorem tabs380 : tab380=bytePrefixes bits380 0 1024 := by decide +kernel
def leaf380 : CountRange 3112960 3121152 224358 224923 := by
  apply makeRange (bytes:=1024) (mask:=bits380) (tab:=tab380) _ tabs380 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3112960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw380
def bits381 : ℕ := eval% primeBits 8192 3121152 sieveRows flagsBase
def tab381 : ℕ := eval% bytePrefixes bits381 0 1024
theorem raw381 : primeBits 8192 3121152 sieveRows flagsBase=bits381 := by decide +kernel
theorem tabs381 : tab381=bytePrefixes bits381 0 1024 := by decide +kernel
def leaf381 : CountRange 3121152 3129344 224923 225464 := by
  apply makeRange (bytes:=1024) (mask:=bits381) (tab:=tab381) _ tabs381 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3121152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw381
def bits382 : ℕ := eval% primeBits 8192 3129344 sieveRows flagsBase
def tab382 : ℕ := eval% bytePrefixes bits382 0 1024
theorem raw382 : primeBits 8192 3129344 sieveRows flagsBase=bits382 := by decide +kernel
theorem tabs382 : tab382=bytePrefixes bits382 0 1024 := by decide +kernel
def leaf382 : CountRange 3129344 3137536 225464 226007 := by
  apply makeRange (bytes:=1024) (mask:=bits382) (tab:=tab382) _ tabs382 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3129344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw382
def bits383 : ℕ := eval% primeBits 8192 3137536 sieveRows flagsBase
def tab383 : ℕ := eval% bytePrefixes bits383 0 1024
theorem raw383 : primeBits 8192 3137536 sieveRows flagsBase=bits383 := by decide +kernel
theorem tabs383 : tab383=bytePrefixes bits383 0 1024 := by decide +kernel
def leaf383 : CountRange 3137536 3145728 226007 226549 := by
  apply makeRange (bytes:=1024) (mask:=bits383) (tab:=tab383) _ tabs383 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3137536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw383
def group11 : CountRange 2883584 3145728 209014 226549 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf352 leaf353) (joinRange leaf354 leaf355)) (joinRange (joinRange leaf356 leaf357) (joinRange leaf358 leaf359))) (joinRange (joinRange (joinRange leaf360 leaf361) (joinRange leaf362 leaf363)) (joinRange (joinRange leaf364 leaf365) (joinRange leaf366 leaf367)))) (joinRange (joinRange (joinRange (joinRange leaf368 leaf369) (joinRange leaf370 leaf371)) (joinRange (joinRange leaf372 leaf373) (joinRange leaf374 leaf375))) (joinRange (joinRange (joinRange leaf376 leaf377) (joinRange leaf378 leaf379)) (joinRange (joinRange leaf380 leaf381) (joinRange leaf382 leaf383)))))
end FiroozCount.R11
