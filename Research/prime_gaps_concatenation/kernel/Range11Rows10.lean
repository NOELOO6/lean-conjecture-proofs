import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits320 : ℕ := eval% primeBits 8192 2621440 sieveRows flagsBase
def tab320 : ℕ := eval% bytePrefixes bits320 0 1024
theorem raw320 : primeBits 8192 2621440 sieveRows flagsBase=bits320 := by decide +kernel
theorem tabs320 : tab320=bytePrefixes bits320 0 1024 := by decide +kernel
def leaf320 : CountRange 2621440 2629632 191308 191854 := by
  apply makeRange (bytes:=1024) (mask:=bits320) (tab:=tab320) _ tabs320 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2621440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw320
def bits321 : ℕ := eval% primeBits 8192 2629632 sieveRows flagsBase
def tab321 : ℕ := eval% bytePrefixes bits321 0 1024
theorem raw321 : primeBits 8192 2629632 sieveRows flagsBase=bits321 := by decide +kernel
theorem tabs321 : tab321=bytePrefixes bits321 0 1024 := by decide +kernel
def leaf321 : CountRange 2629632 2637824 191854 192426 := by
  apply makeRange (bytes:=1024) (mask:=bits321) (tab:=tab321) _ tabs321 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2629632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw321
def bits322 : ℕ := eval% primeBits 8192 2637824 sieveRows flagsBase
def tab322 : ℕ := eval% bytePrefixes bits322 0 1024
theorem raw322 : primeBits 8192 2637824 sieveRows flagsBase=bits322 := by decide +kernel
theorem tabs322 : tab322=bytePrefixes bits322 0 1024 := by decide +kernel
def leaf322 : CountRange 2637824 2646016 192426 192993 := by
  apply makeRange (bytes:=1024) (mask:=bits322) (tab:=tab322) _ tabs322 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2637824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw322
def bits323 : ℕ := eval% primeBits 8192 2646016 sieveRows flagsBase
def tab323 : ℕ := eval% bytePrefixes bits323 0 1024
theorem raw323 : primeBits 8192 2646016 sieveRows flagsBase=bits323 := by decide +kernel
theorem tabs323 : tab323=bytePrefixes bits323 0 1024 := by decide +kernel
def leaf323 : CountRange 2646016 2654208 192993 193540 := by
  apply makeRange (bytes:=1024) (mask:=bits323) (tab:=tab323) _ tabs323 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2646016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw323
def bits324 : ℕ := eval% primeBits 8192 2654208 sieveRows flagsBase
def tab324 : ℕ := eval% bytePrefixes bits324 0 1024
theorem raw324 : primeBits 8192 2654208 sieveRows flagsBase=bits324 := by decide +kernel
theorem tabs324 : tab324=bytePrefixes bits324 0 1024 := by decide +kernel
def leaf324 : CountRange 2654208 2662400 193540 194105 := by
  apply makeRange (bytes:=1024) (mask:=bits324) (tab:=tab324) _ tabs324 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2654208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw324
def bits325 : ℕ := eval% primeBits 8192 2662400 sieveRows flagsBase
def tab325 : ℕ := eval% bytePrefixes bits325 0 1024
theorem raw325 : primeBits 8192 2662400 sieveRows flagsBase=bits325 := by decide +kernel
theorem tabs325 : tab325=bytePrefixes bits325 0 1024 := by decide +kernel
def leaf325 : CountRange 2662400 2670592 194105 194642 := by
  apply makeRange (bytes:=1024) (mask:=bits325) (tab:=tab325) _ tabs325 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2662400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw325
def bits326 : ℕ := eval% primeBits 8192 2670592 sieveRows flagsBase
def tab326 : ℕ := eval% bytePrefixes bits326 0 1024
theorem raw326 : primeBits 8192 2670592 sieveRows flagsBase=bits326 := by decide +kernel
theorem tabs326 : tab326=bytePrefixes bits326 0 1024 := by decide +kernel
def leaf326 : CountRange 2670592 2678784 194642 195190 := by
  apply makeRange (bytes:=1024) (mask:=bits326) (tab:=tab326) _ tabs326 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2670592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw326
def bits327 : ℕ := eval% primeBits 8192 2678784 sieveRows flagsBase
def tab327 : ℕ := eval% bytePrefixes bits327 0 1024
theorem raw327 : primeBits 8192 2678784 sieveRows flagsBase=bits327 := by decide +kernel
theorem tabs327 : tab327=bytePrefixes bits327 0 1024 := by decide +kernel
def leaf327 : CountRange 2678784 2686976 195190 195746 := by
  apply makeRange (bytes:=1024) (mask:=bits327) (tab:=tab327) _ tabs327 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2678784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw327
def bits328 : ℕ := eval% primeBits 8192 2686976 sieveRows flagsBase
def tab328 : ℕ := eval% bytePrefixes bits328 0 1024
theorem raw328 : primeBits 8192 2686976 sieveRows flagsBase=bits328 := by decide +kernel
theorem tabs328 : tab328=bytePrefixes bits328 0 1024 := by decide +kernel
def leaf328 : CountRange 2686976 2695168 195746 196314 := by
  apply makeRange (bytes:=1024) (mask:=bits328) (tab:=tab328) _ tabs328 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2686976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw328
def bits329 : ℕ := eval% primeBits 8192 2695168 sieveRows flagsBase
def tab329 : ℕ := eval% bytePrefixes bits329 0 1024
theorem raw329 : primeBits 8192 2695168 sieveRows flagsBase=bits329 := by decide +kernel
theorem tabs329 : tab329=bytePrefixes bits329 0 1024 := by decide +kernel
def leaf329 : CountRange 2695168 2703360 196314 196861 := by
  apply makeRange (bytes:=1024) (mask:=bits329) (tab:=tab329) _ tabs329 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2695168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw329
def bits330 : ℕ := eval% primeBits 8192 2703360 sieveRows flagsBase
def tab330 : ℕ := eval% bytePrefixes bits330 0 1024
theorem raw330 : primeBits 8192 2703360 sieveRows flagsBase=bits330 := by decide +kernel
theorem tabs330 : tab330=bytePrefixes bits330 0 1024 := by decide +kernel
def leaf330 : CountRange 2703360 2711552 196861 197428 := by
  apply makeRange (bytes:=1024) (mask:=bits330) (tab:=tab330) _ tabs330 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2703360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw330
def bits331 : ℕ := eval% primeBits 8192 2711552 sieveRows flagsBase
def tab331 : ℕ := eval% bytePrefixes bits331 0 1024
theorem raw331 : primeBits 8192 2711552 sieveRows flagsBase=bits331 := by decide +kernel
theorem tabs331 : tab331=bytePrefixes bits331 0 1024 := by decide +kernel
def leaf331 : CountRange 2711552 2719744 197428 198007 := by
  apply makeRange (bytes:=1024) (mask:=bits331) (tab:=tab331) _ tabs331 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2711552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw331
def bits332 : ℕ := eval% primeBits 8192 2719744 sieveRows flagsBase
def tab332 : ℕ := eval% bytePrefixes bits332 0 1024
theorem raw332 : primeBits 8192 2719744 sieveRows flagsBase=bits332 := by decide +kernel
theorem tabs332 : tab332=bytePrefixes bits332 0 1024 := by decide +kernel
def leaf332 : CountRange 2719744 2727936 198007 198520 := by
  apply makeRange (bytes:=1024) (mask:=bits332) (tab:=tab332) _ tabs332 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2719744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw332
def bits333 : ℕ := eval% primeBits 8192 2727936 sieveRows flagsBase
def tab333 : ℕ := eval% bytePrefixes bits333 0 1024
theorem raw333 : primeBits 8192 2727936 sieveRows flagsBase=bits333 := by decide +kernel
theorem tabs333 : tab333=bytePrefixes bits333 0 1024 := by decide +kernel
def leaf333 : CountRange 2727936 2736128 198520 199062 := by
  apply makeRange (bytes:=1024) (mask:=bits333) (tab:=tab333) _ tabs333 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2727936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw333
def bits334 : ℕ := eval% primeBits 8192 2736128 sieveRows flagsBase
def tab334 : ℕ := eval% bytePrefixes bits334 0 1024
theorem raw334 : primeBits 8192 2736128 sieveRows flagsBase=bits334 := by decide +kernel
theorem tabs334 : tab334=bytePrefixes bits334 0 1024 := by decide +kernel
def leaf334 : CountRange 2736128 2744320 199062 199622 := by
  apply makeRange (bytes:=1024) (mask:=bits334) (tab:=tab334) _ tabs334 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2736128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw334
def bits335 : ℕ := eval% primeBits 8192 2744320 sieveRows flagsBase
def tab335 : ℕ := eval% bytePrefixes bits335 0 1024
theorem raw335 : primeBits 8192 2744320 sieveRows flagsBase=bits335 := by decide +kernel
theorem tabs335 : tab335=bytePrefixes bits335 0 1024 := by decide +kernel
def leaf335 : CountRange 2744320 2752512 199622 200167 := by
  apply makeRange (bytes:=1024) (mask:=bits335) (tab:=tab335) _ tabs335 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2744320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw335
def bits336 : ℕ := eval% primeBits 8192 2752512 sieveRows flagsBase
def tab336 : ℕ := eval% bytePrefixes bits336 0 1024
theorem raw336 : primeBits 8192 2752512 sieveRows flagsBase=bits336 := by decide +kernel
theorem tabs336 : tab336=bytePrefixes bits336 0 1024 := by decide +kernel
def leaf336 : CountRange 2752512 2760704 200167 200712 := by
  apply makeRange (bytes:=1024) (mask:=bits336) (tab:=tab336) _ tabs336 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2752512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw336
def bits337 : ℕ := eval% primeBits 8192 2760704 sieveRows flagsBase
def tab337 : ℕ := eval% bytePrefixes bits337 0 1024
theorem raw337 : primeBits 8192 2760704 sieveRows flagsBase=bits337 := by decide +kernel
theorem tabs337 : tab337=bytePrefixes bits337 0 1024 := by decide +kernel
def leaf337 : CountRange 2760704 2768896 200712 201277 := by
  apply makeRange (bytes:=1024) (mask:=bits337) (tab:=tab337) _ tabs337 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2760704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw337
def bits338 : ℕ := eval% primeBits 8192 2768896 sieveRows flagsBase
def tab338 : ℕ := eval% bytePrefixes bits338 0 1024
theorem raw338 : primeBits 8192 2768896 sieveRows flagsBase=bits338 := by decide +kernel
theorem tabs338 : tab338=bytePrefixes bits338 0 1024 := by decide +kernel
def leaf338 : CountRange 2768896 2777088 201277 201819 := by
  apply makeRange (bytes:=1024) (mask:=bits338) (tab:=tab338) _ tabs338 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2768896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw338
def bits339 : ℕ := eval% primeBits 8192 2777088 sieveRows flagsBase
def tab339 : ℕ := eval% bytePrefixes bits339 0 1024
theorem raw339 : primeBits 8192 2777088 sieveRows flagsBase=bits339 := by decide +kernel
theorem tabs339 : tab339=bytePrefixes bits339 0 1024 := by decide +kernel
def leaf339 : CountRange 2777088 2785280 201819 202376 := by
  apply makeRange (bytes:=1024) (mask:=bits339) (tab:=tab339) _ tabs339 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2777088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw339
def bits340 : ℕ := eval% primeBits 8192 2785280 sieveRows flagsBase
def tab340 : ℕ := eval% bytePrefixes bits340 0 1024
theorem raw340 : primeBits 8192 2785280 sieveRows flagsBase=bits340 := by decide +kernel
theorem tabs340 : tab340=bytePrefixes bits340 0 1024 := by decide +kernel
def leaf340 : CountRange 2785280 2793472 202376 202918 := by
  apply makeRange (bytes:=1024) (mask:=bits340) (tab:=tab340) _ tabs340 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2785280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw340
def bits341 : ℕ := eval% primeBits 8192 2793472 sieveRows flagsBase
def tab341 : ℕ := eval% bytePrefixes bits341 0 1024
theorem raw341 : primeBits 8192 2793472 sieveRows flagsBase=bits341 := by decide +kernel
theorem tabs341 : tab341=bytePrefixes bits341 0 1024 := by decide +kernel
def leaf341 : CountRange 2793472 2801664 202918 203470 := by
  apply makeRange (bytes:=1024) (mask:=bits341) (tab:=tab341) _ tabs341 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2793472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw341
def bits342 : ℕ := eval% primeBits 8192 2801664 sieveRows flagsBase
def tab342 : ℕ := eval% bytePrefixes bits342 0 1024
theorem raw342 : primeBits 8192 2801664 sieveRows flagsBase=bits342 := by decide +kernel
theorem tabs342 : tab342=bytePrefixes bits342 0 1024 := by decide +kernel
def leaf342 : CountRange 2801664 2809856 203470 204045 := by
  apply makeRange (bytes:=1024) (mask:=bits342) (tab:=tab342) _ tabs342 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2801664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw342
def bits343 : ℕ := eval% primeBits 8192 2809856 sieveRows flagsBase
def tab343 : ℕ := eval% bytePrefixes bits343 0 1024
theorem raw343 : primeBits 8192 2809856 sieveRows flagsBase=bits343 := by decide +kernel
theorem tabs343 : tab343=bytePrefixes bits343 0 1024 := by decide +kernel
def leaf343 : CountRange 2809856 2818048 204045 204613 := by
  apply makeRange (bytes:=1024) (mask:=bits343) (tab:=tab343) _ tabs343 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2809856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw343
def bits344 : ℕ := eval% primeBits 8192 2818048 sieveRows flagsBase
def tab344 : ℕ := eval% bytePrefixes bits344 0 1024
theorem raw344 : primeBits 8192 2818048 sieveRows flagsBase=bits344 := by decide +kernel
theorem tabs344 : tab344=bytePrefixes bits344 0 1024 := by decide +kernel
def leaf344 : CountRange 2818048 2826240 204613 205177 := by
  apply makeRange (bytes:=1024) (mask:=bits344) (tab:=tab344) _ tabs344 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2818048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw344
def bits345 : ℕ := eval% primeBits 8192 2826240 sieveRows flagsBase
def tab345 : ℕ := eval% bytePrefixes bits345 0 1024
theorem raw345 : primeBits 8192 2826240 sieveRows flagsBase=bits345 := by decide +kernel
theorem tabs345 : tab345=bytePrefixes bits345 0 1024 := by decide +kernel
def leaf345 : CountRange 2826240 2834432 205177 205731 := by
  apply makeRange (bytes:=1024) (mask:=bits345) (tab:=tab345) _ tabs345 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2826240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw345
def bits346 : ℕ := eval% primeBits 8192 2834432 sieveRows flagsBase
def tab346 : ℕ := eval% bytePrefixes bits346 0 1024
theorem raw346 : primeBits 8192 2834432 sieveRows flagsBase=bits346 := by decide +kernel
theorem tabs346 : tab346=bytePrefixes bits346 0 1024 := by decide +kernel
def leaf346 : CountRange 2834432 2842624 205731 206289 := by
  apply makeRange (bytes:=1024) (mask:=bits346) (tab:=tab346) _ tabs346 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2834432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw346
def bits347 : ℕ := eval% primeBits 8192 2842624 sieveRows flagsBase
def tab347 : ℕ := eval% bytePrefixes bits347 0 1024
theorem raw347 : primeBits 8192 2842624 sieveRows flagsBase=bits347 := by decide +kernel
theorem tabs347 : tab347=bytePrefixes bits347 0 1024 := by decide +kernel
def leaf347 : CountRange 2842624 2850816 206289 206843 := by
  apply makeRange (bytes:=1024) (mask:=bits347) (tab:=tab347) _ tabs347 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2842624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw347
def bits348 : ℕ := eval% primeBits 8192 2850816 sieveRows flagsBase
def tab348 : ℕ := eval% bytePrefixes bits348 0 1024
theorem raw348 : primeBits 8192 2850816 sieveRows flagsBase=bits348 := by decide +kernel
theorem tabs348 : tab348=bytePrefixes bits348 0 1024 := by decide +kernel
def leaf348 : CountRange 2850816 2859008 206843 207381 := by
  apply makeRange (bytes:=1024) (mask:=bits348) (tab:=tab348) _ tabs348 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2850816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw348
def bits349 : ℕ := eval% primeBits 8192 2859008 sieveRows flagsBase
def tab349 : ℕ := eval% bytePrefixes bits349 0 1024
theorem raw349 : primeBits 8192 2859008 sieveRows flagsBase=bits349 := by decide +kernel
theorem tabs349 : tab349=bytePrefixes bits349 0 1024 := by decide +kernel
def leaf349 : CountRange 2859008 2867200 207381 207937 := by
  apply makeRange (bytes:=1024) (mask:=bits349) (tab:=tab349) _ tabs349 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2859008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw349
def bits350 : ℕ := eval% primeBits 8192 2867200 sieveRows flagsBase
def tab350 : ℕ := eval% bytePrefixes bits350 0 1024
theorem raw350 : primeBits 8192 2867200 sieveRows flagsBase=bits350 := by decide +kernel
theorem tabs350 : tab350=bytePrefixes bits350 0 1024 := by decide +kernel
def leaf350 : CountRange 2867200 2875392 207937 208476 := by
  apply makeRange (bytes:=1024) (mask:=bits350) (tab:=tab350) _ tabs350 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2867200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw350
def bits351 : ℕ := eval% primeBits 8192 2875392 sieveRows flagsBase
def tab351 : ℕ := eval% bytePrefixes bits351 0 1024
theorem raw351 : primeBits 8192 2875392 sieveRows flagsBase=bits351 := by decide +kernel
theorem tabs351 : tab351=bytePrefixes bits351 0 1024 := by decide +kernel
def leaf351 : CountRange 2875392 2883584 208476 209014 := by
  apply makeRange (bytes:=1024) (mask:=bits351) (tab:=tab351) _ tabs351 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2875392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw351
def group10 : CountRange 2621440 2883584 191308 209014 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf320 leaf321) (joinRange leaf322 leaf323)) (joinRange (joinRange leaf324 leaf325) (joinRange leaf326 leaf327))) (joinRange (joinRange (joinRange leaf328 leaf329) (joinRange leaf330 leaf331)) (joinRange (joinRange leaf332 leaf333) (joinRange leaf334 leaf335)))) (joinRange (joinRange (joinRange (joinRange leaf336 leaf337) (joinRange leaf338 leaf339)) (joinRange (joinRange leaf340 leaf341) (joinRange leaf342 leaf343))) (joinRange (joinRange (joinRange leaf344 leaf345) (joinRange leaf346 leaf347)) (joinRange (joinRange leaf348 leaf349) (joinRange leaf350 leaf351)))))
end FiroozCount.R11
