import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits256 : ℕ := eval% primeBits 8192 2097152 sieveRows flagsBase
def tab256 : ℕ := eval% bytePrefixes bits256 0 1024
theorem raw256 : primeBits 8192 2097152 sieveRows flagsBase=bits256 := by decide +kernel
theorem tabs256 : tab256=bytePrefixes bits256 0 1024 := by decide +kernel
def leaf256 : CountRange 2097152 2105344 155611 156180 := by
  apply makeRange (bytes:=1024) (mask:=bits256) (tab:=tab256) _ tabs256 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2097152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw256
def bits257 : ℕ := eval% primeBits 8192 2105344 sieveRows flagsBase
def tab257 : ℕ := eval% bytePrefixes bits257 0 1024
theorem raw257 : primeBits 8192 2105344 sieveRows flagsBase=bits257 := by decide +kernel
theorem tabs257 : tab257=bytePrefixes bits257 0 1024 := by decide +kernel
def leaf257 : CountRange 2105344 2113536 156180 156742 := by
  apply makeRange (bytes:=1024) (mask:=bits257) (tab:=tab257) _ tabs257 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2105344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw257
def bits258 : ℕ := eval% primeBits 8192 2113536 sieveRows flagsBase
def tab258 : ℕ := eval% bytePrefixes bits258 0 1024
theorem raw258 : primeBits 8192 2113536 sieveRows flagsBase=bits258 := by decide +kernel
theorem tabs258 : tab258=bytePrefixes bits258 0 1024 := by decide +kernel
def leaf258 : CountRange 2113536 2121728 156742 157299 := by
  apply makeRange (bytes:=1024) (mask:=bits258) (tab:=tab258) _ tabs258 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2113536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw258
def bits259 : ℕ := eval% primeBits 8192 2121728 sieveRows flagsBase
def tab259 : ℕ := eval% bytePrefixes bits259 0 1024
theorem raw259 : primeBits 8192 2121728 sieveRows flagsBase=bits259 := by decide +kernel
theorem tabs259 : tab259=bytePrefixes bits259 0 1024 := by decide +kernel
def leaf259 : CountRange 2121728 2129920 157299 157880 := by
  apply makeRange (bytes:=1024) (mask:=bits259) (tab:=tab259) _ tabs259 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2121728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw259
def bits260 : ℕ := eval% primeBits 8192 2129920 sieveRows flagsBase
def tab260 : ℕ := eval% bytePrefixes bits260 0 1024
theorem raw260 : primeBits 8192 2129920 sieveRows flagsBase=bits260 := by decide +kernel
theorem tabs260 : tab260=bytePrefixes bits260 0 1024 := by decide +kernel
def leaf260 : CountRange 2129920 2138112 157880 158433 := by
  apply makeRange (bytes:=1024) (mask:=bits260) (tab:=tab260) _ tabs260 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2129920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw260
def bits261 : ℕ := eval% primeBits 8192 2138112 sieveRows flagsBase
def tab261 : ℕ := eval% bytePrefixes bits261 0 1024
theorem raw261 : primeBits 8192 2138112 sieveRows flagsBase=bits261 := by decide +kernel
theorem tabs261 : tab261=bytePrefixes bits261 0 1024 := by decide +kernel
def leaf261 : CountRange 2138112 2146304 158433 159005 := by
  apply makeRange (bytes:=1024) (mask:=bits261) (tab:=tab261) _ tabs261 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2138112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw261
def bits262 : ℕ := eval% primeBits 8192 2146304 sieveRows flagsBase
def tab262 : ℕ := eval% bytePrefixes bits262 0 1024
theorem raw262 : primeBits 8192 2146304 sieveRows flagsBase=bits262 := by decide +kernel
theorem tabs262 : tab262=bytePrefixes bits262 0 1024 := by decide +kernel
def leaf262 : CountRange 2146304 2154496 159005 159557 := by
  apply makeRange (bytes:=1024) (mask:=bits262) (tab:=tab262) _ tabs262 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2146304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw262
def bits263 : ℕ := eval% primeBits 8192 2154496 sieveRows flagsBase
def tab263 : ℕ := eval% bytePrefixes bits263 0 1024
theorem raw263 : primeBits 8192 2154496 sieveRows flagsBase=bits263 := by decide +kernel
theorem tabs263 : tab263=bytePrefixes bits263 0 1024 := by decide +kernel
def leaf263 : CountRange 2154496 2162688 159557 160144 := by
  apply makeRange (bytes:=1024) (mask:=bits263) (tab:=tab263) _ tabs263 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2154496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw263
def bits264 : ℕ := eval% primeBits 8192 2162688 sieveRows flagsBase
def tab264 : ℕ := eval% bytePrefixes bits264 0 1024
theorem raw264 : primeBits 8192 2162688 sieveRows flagsBase=bits264 := by decide +kernel
theorem tabs264 : tab264=bytePrefixes bits264 0 1024 := by decide +kernel
def leaf264 : CountRange 2162688 2170880 160144 160693 := by
  apply makeRange (bytes:=1024) (mask:=bits264) (tab:=tab264) _ tabs264 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2162688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw264
def bits265 : ℕ := eval% primeBits 8192 2170880 sieveRows flagsBase
def tab265 : ℕ := eval% bytePrefixes bits265 0 1024
theorem raw265 : primeBits 8192 2170880 sieveRows flagsBase=bits265 := by decide +kernel
theorem tabs265 : tab265=bytePrefixes bits265 0 1024 := by decide +kernel
def leaf265 : CountRange 2170880 2179072 160693 161261 := by
  apply makeRange (bytes:=1024) (mask:=bits265) (tab:=tab265) _ tabs265 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2170880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw265
def bits266 : ℕ := eval% primeBits 8192 2179072 sieveRows flagsBase
def tab266 : ℕ := eval% bytePrefixes bits266 0 1024
theorem raw266 : primeBits 8192 2179072 sieveRows flagsBase=bits266 := by decide +kernel
theorem tabs266 : tab266=bytePrefixes bits266 0 1024 := by decide +kernel
def leaf266 : CountRange 2179072 2187264 161261 161808 := by
  apply makeRange (bytes:=1024) (mask:=bits266) (tab:=tab266) _ tabs266 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2179072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw266
def bits267 : ℕ := eval% primeBits 8192 2187264 sieveRows flagsBase
def tab267 : ℕ := eval% bytePrefixes bits267 0 1024
theorem raw267 : primeBits 8192 2187264 sieveRows flagsBase=bits267 := by decide +kernel
theorem tabs267 : tab267=bytePrefixes bits267 0 1024 := by decide +kernel
def leaf267 : CountRange 2187264 2195456 161808 162373 := by
  apply makeRange (bytes:=1024) (mask:=bits267) (tab:=tab267) _ tabs267 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2187264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw267
def bits268 : ℕ := eval% primeBits 8192 2195456 sieveRows flagsBase
def tab268 : ℕ := eval% bytePrefixes bits268 0 1024
theorem raw268 : primeBits 8192 2195456 sieveRows flagsBase=bits268 := by decide +kernel
theorem tabs268 : tab268=bytePrefixes bits268 0 1024 := by decide +kernel
def leaf268 : CountRange 2195456 2203648 162373 162913 := by
  apply makeRange (bytes:=1024) (mask:=bits268) (tab:=tab268) _ tabs268 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2195456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw268
def bits269 : ℕ := eval% primeBits 8192 2203648 sieveRows flagsBase
def tab269 : ℕ := eval% bytePrefixes bits269 0 1024
theorem raw269 : primeBits 8192 2203648 sieveRows flagsBase=bits269 := by decide +kernel
theorem tabs269 : tab269=bytePrefixes bits269 0 1024 := by decide +kernel
def leaf269 : CountRange 2203648 2211840 162913 163488 := by
  apply makeRange (bytes:=1024) (mask:=bits269) (tab:=tab269) _ tabs269 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2203648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw269
def bits270 : ℕ := eval% primeBits 8192 2211840 sieveRows flagsBase
def tab270 : ℕ := eval% bytePrefixes bits270 0 1024
theorem raw270 : primeBits 8192 2211840 sieveRows flagsBase=bits270 := by decide +kernel
theorem tabs270 : tab270=bytePrefixes bits270 0 1024 := by decide +kernel
def leaf270 : CountRange 2211840 2220032 163488 164024 := by
  apply makeRange (bytes:=1024) (mask:=bits270) (tab:=tab270) _ tabs270 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2211840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw270
def bits271 : ℕ := eval% primeBits 8192 2220032 sieveRows flagsBase
def tab271 : ℕ := eval% bytePrefixes bits271 0 1024
theorem raw271 : primeBits 8192 2220032 sieveRows flagsBase=bits271 := by decide +kernel
theorem tabs271 : tab271=bytePrefixes bits271 0 1024 := by decide +kernel
def leaf271 : CountRange 2220032 2228224 164024 164598 := by
  apply makeRange (bytes:=1024) (mask:=bits271) (tab:=tab271) _ tabs271 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2220032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw271
def bits272 : ℕ := eval% primeBits 8192 2228224 sieveRows flagsBase
def tab272 : ℕ := eval% bytePrefixes bits272 0 1024
theorem raw272 : primeBits 8192 2228224 sieveRows flagsBase=bits272 := by decide +kernel
theorem tabs272 : tab272=bytePrefixes bits272 0 1024 := by decide +kernel
def leaf272 : CountRange 2228224 2236416 164598 165165 := by
  apply makeRange (bytes:=1024) (mask:=bits272) (tab:=tab272) _ tabs272 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2228224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw272
def bits273 : ℕ := eval% primeBits 8192 2236416 sieveRows flagsBase
def tab273 : ℕ := eval% bytePrefixes bits273 0 1024
theorem raw273 : primeBits 8192 2236416 sieveRows flagsBase=bits273 := by decide +kernel
theorem tabs273 : tab273=bytePrefixes bits273 0 1024 := by decide +kernel
def leaf273 : CountRange 2236416 2244608 165165 165704 := by
  apply makeRange (bytes:=1024) (mask:=bits273) (tab:=tab273) _ tabs273 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2236416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw273
def bits274 : ℕ := eval% primeBits 8192 2244608 sieveRows flagsBase
def tab274 : ℕ := eval% bytePrefixes bits274 0 1024
theorem raw274 : primeBits 8192 2244608 sieveRows flagsBase=bits274 := by decide +kernel
theorem tabs274 : tab274=bytePrefixes bits274 0 1024 := by decide +kernel
def leaf274 : CountRange 2244608 2252800 165704 166256 := by
  apply makeRange (bytes:=1024) (mask:=bits274) (tab:=tab274) _ tabs274 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2244608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw274
def bits275 : ℕ := eval% primeBits 8192 2252800 sieveRows flagsBase
def tab275 : ℕ := eval% bytePrefixes bits275 0 1024
theorem raw275 : primeBits 8192 2252800 sieveRows flagsBase=bits275 := by decide +kernel
theorem tabs275 : tab275=bytePrefixes bits275 0 1024 := by decide +kernel
def leaf275 : CountRange 2252800 2260992 166256 166849 := by
  apply makeRange (bytes:=1024) (mask:=bits275) (tab:=tab275) _ tabs275 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2252800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw275
def bits276 : ℕ := eval% primeBits 8192 2260992 sieveRows flagsBase
def tab276 : ℕ := eval% bytePrefixes bits276 0 1024
theorem raw276 : primeBits 8192 2260992 sieveRows flagsBase=bits276 := by decide +kernel
theorem tabs276 : tab276=bytePrefixes bits276 0 1024 := by decide +kernel
def leaf276 : CountRange 2260992 2269184 166849 167414 := by
  apply makeRange (bytes:=1024) (mask:=bits276) (tab:=tab276) _ tabs276 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2260992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw276
def bits277 : ℕ := eval% primeBits 8192 2269184 sieveRows flagsBase
def tab277 : ℕ := eval% bytePrefixes bits277 0 1024
theorem raw277 : primeBits 8192 2269184 sieveRows flagsBase=bits277 := by decide +kernel
theorem tabs277 : tab277=bytePrefixes bits277 0 1024 := by decide +kernel
def leaf277 : CountRange 2269184 2277376 167414 167986 := by
  apply makeRange (bytes:=1024) (mask:=bits277) (tab:=tab277) _ tabs277 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2269184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw277
def bits278 : ℕ := eval% primeBits 8192 2277376 sieveRows flagsBase
def tab278 : ℕ := eval% bytePrefixes bits278 0 1024
theorem raw278 : primeBits 8192 2277376 sieveRows flagsBase=bits278 := by decide +kernel
theorem tabs278 : tab278=bytePrefixes bits278 0 1024 := by decide +kernel
def leaf278 : CountRange 2277376 2285568 167986 168521 := by
  apply makeRange (bytes:=1024) (mask:=bits278) (tab:=tab278) _ tabs278 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2277376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw278
def bits279 : ℕ := eval% primeBits 8192 2285568 sieveRows flagsBase
def tab279 : ℕ := eval% bytePrefixes bits279 0 1024
theorem raw279 : primeBits 8192 2285568 sieveRows flagsBase=bits279 := by decide +kernel
theorem tabs279 : tab279=bytePrefixes bits279 0 1024 := by decide +kernel
def leaf279 : CountRange 2285568 2293760 168521 169084 := by
  apply makeRange (bytes:=1024) (mask:=bits279) (tab:=tab279) _ tabs279 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2285568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw279
def bits280 : ℕ := eval% primeBits 8192 2293760 sieveRows flagsBase
def tab280 : ℕ := eval% bytePrefixes bits280 0 1024
theorem raw280 : primeBits 8192 2293760 sieveRows flagsBase=bits280 := by decide +kernel
theorem tabs280 : tab280=bytePrefixes bits280 0 1024 := by decide +kernel
def leaf280 : CountRange 2293760 2301952 169084 169656 := by
  apply makeRange (bytes:=1024) (mask:=bits280) (tab:=tab280) _ tabs280 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2293760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw280
def bits281 : ℕ := eval% primeBits 8192 2301952 sieveRows flagsBase
def tab281 : ℕ := eval% bytePrefixes bits281 0 1024
theorem raw281 : primeBits 8192 2301952 sieveRows flagsBase=bits281 := by decide +kernel
theorem tabs281 : tab281=bytePrefixes bits281 0 1024 := by decide +kernel
def leaf281 : CountRange 2301952 2310144 169656 170208 := by
  apply makeRange (bytes:=1024) (mask:=bits281) (tab:=tab281) _ tabs281 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2301952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw281
def bits282 : ℕ := eval% primeBits 8192 2310144 sieveRows flagsBase
def tab282 : ℕ := eval% bytePrefixes bits282 0 1024
theorem raw282 : primeBits 8192 2310144 sieveRows flagsBase=bits282 := by decide +kernel
theorem tabs282 : tab282=bytePrefixes bits282 0 1024 := by decide +kernel
def leaf282 : CountRange 2310144 2318336 170208 170745 := by
  apply makeRange (bytes:=1024) (mask:=bits282) (tab:=tab282) _ tabs282 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2310144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw282
def bits283 : ℕ := eval% primeBits 8192 2318336 sieveRows flagsBase
def tab283 : ℕ := eval% bytePrefixes bits283 0 1024
theorem raw283 : primeBits 8192 2318336 sieveRows flagsBase=bits283 := by decide +kernel
theorem tabs283 : tab283=bytePrefixes bits283 0 1024 := by decide +kernel
def leaf283 : CountRange 2318336 2326528 170745 171292 := by
  apply makeRange (bytes:=1024) (mask:=bits283) (tab:=tab283) _ tabs283 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2318336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw283
def bits284 : ℕ := eval% primeBits 8192 2326528 sieveRows flagsBase
def tab284 : ℕ := eval% bytePrefixes bits284 0 1024
theorem raw284 : primeBits 8192 2326528 sieveRows flagsBase=bits284 := by decide +kernel
theorem tabs284 : tab284=bytePrefixes bits284 0 1024 := by decide +kernel
def leaf284 : CountRange 2326528 2334720 171292 171852 := by
  apply makeRange (bytes:=1024) (mask:=bits284) (tab:=tab284) _ tabs284 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2326528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw284
def bits285 : ℕ := eval% primeBits 8192 2334720 sieveRows flagsBase
def tab285 : ℕ := eval% bytePrefixes bits285 0 1024
theorem raw285 : primeBits 8192 2334720 sieveRows flagsBase=bits285 := by decide +kernel
theorem tabs285 : tab285=bytePrefixes bits285 0 1024 := by decide +kernel
def leaf285 : CountRange 2334720 2342912 171852 172410 := by
  apply makeRange (bytes:=1024) (mask:=bits285) (tab:=tab285) _ tabs285 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2334720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw285
def bits286 : ℕ := eval% primeBits 8192 2342912 sieveRows flagsBase
def tab286 : ℕ := eval% bytePrefixes bits286 0 1024
theorem raw286 : primeBits 8192 2342912 sieveRows flagsBase=bits286 := by decide +kernel
theorem tabs286 : tab286=bytePrefixes bits286 0 1024 := by decide +kernel
def leaf286 : CountRange 2342912 2351104 172410 172958 := by
  apply makeRange (bytes:=1024) (mask:=bits286) (tab:=tab286) _ tabs286 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2342912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw286
def bits287 : ℕ := eval% primeBits 8192 2351104 sieveRows flagsBase
def tab287 : ℕ := eval% bytePrefixes bits287 0 1024
theorem raw287 : primeBits 8192 2351104 sieveRows flagsBase=bits287 := by decide +kernel
theorem tabs287 : tab287=bytePrefixes bits287 0 1024 := by decide +kernel
def leaf287 : CountRange 2351104 2359296 172958 173514 := by
  apply makeRange (bytes:=1024) (mask:=bits287) (tab:=tab287) _ tabs287 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2351104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw287
def group8 : CountRange 2097152 2359296 155611 173514 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf256 leaf257) (joinRange leaf258 leaf259)) (joinRange (joinRange leaf260 leaf261) (joinRange leaf262 leaf263))) (joinRange (joinRange (joinRange leaf264 leaf265) (joinRange leaf266 leaf267)) (joinRange (joinRange leaf268 leaf269) (joinRange leaf270 leaf271)))) (joinRange (joinRange (joinRange (joinRange leaf272 leaf273) (joinRange leaf274 leaf275)) (joinRange (joinRange leaf276 leaf277) (joinRange leaf278 leaf279))) (joinRange (joinRange (joinRange leaf280 leaf281) (joinRange leaf282 leaf283)) (joinRange (joinRange leaf284 leaf285) (joinRange leaf286 leaf287)))))
end FiroozCount.R11
