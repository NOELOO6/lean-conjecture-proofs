import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits384 : ℕ := eval% primeBits 8192 3145728 sieveRows flagsBase
def tab384 : ℕ := eval% bytePrefixes bits384 0 1024
theorem raw384 : primeBits 8192 3145728 sieveRows flagsBase=bits384 := by decide +kernel
theorem tabs384 : tab384=bytePrefixes bits384 0 1024 := by decide +kernel
def leaf384 : CountRange 3145728 3153920 226549 227110 := by
  apply makeRange (bytes:=1024) (mask:=bits384) (tab:=tab384) _ tabs384 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3145728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw384
def bits385 : ℕ := eval% primeBits 8192 3153920 sieveRows flagsBase
def tab385 : ℕ := eval% bytePrefixes bits385 0 1024
theorem raw385 : primeBits 8192 3153920 sieveRows flagsBase=bits385 := by decide +kernel
theorem tabs385 : tab385=bytePrefixes bits385 0 1024 := by decide +kernel
def leaf385 : CountRange 3153920 3162112 227110 227641 := by
  apply makeRange (bytes:=1024) (mask:=bits385) (tab:=tab385) _ tabs385 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3153920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw385
def bits386 : ℕ := eval% primeBits 8192 3162112 sieveRows flagsBase
def tab386 : ℕ := eval% bytePrefixes bits386 0 1024
theorem raw386 : primeBits 8192 3162112 sieveRows flagsBase=bits386 := by decide +kernel
theorem tabs386 : tab386=bytePrefixes bits386 0 1024 := by decide +kernel
def leaf386 : CountRange 3162112 3170304 227641 228199 := by
  apply makeRange (bytes:=1024) (mask:=bits386) (tab:=tab386) _ tabs386 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3162112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw386
def bits387 : ℕ := eval% primeBits 8192 3170304 sieveRows flagsBase
def tab387 : ℕ := eval% bytePrefixes bits387 0 1024
theorem raw387 : primeBits 8192 3170304 sieveRows flagsBase=bits387 := by decide +kernel
theorem tabs387 : tab387=bytePrefixes bits387 0 1024 := by decide +kernel
def leaf387 : CountRange 3170304 3178496 228199 228754 := by
  apply makeRange (bytes:=1024) (mask:=bits387) (tab:=tab387) _ tabs387 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3170304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw387
def bits388 : ℕ := eval% primeBits 8192 3178496 sieveRows flagsBase
def tab388 : ℕ := eval% bytePrefixes bits388 0 1024
theorem raw388 : primeBits 8192 3178496 sieveRows flagsBase=bits388 := by decide +kernel
theorem tabs388 : tab388=bytePrefixes bits388 0 1024 := by decide +kernel
def leaf388 : CountRange 3178496 3186688 228754 229301 := by
  apply makeRange (bytes:=1024) (mask:=bits388) (tab:=tab388) _ tabs388 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3178496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw388
def bits389 : ℕ := eval% primeBits 8192 3186688 sieveRows flagsBase
def tab389 : ℕ := eval% bytePrefixes bits389 0 1024
theorem raw389 : primeBits 8192 3186688 sieveRows flagsBase=bits389 := by decide +kernel
theorem tabs389 : tab389=bytePrefixes bits389 0 1024 := by decide +kernel
def leaf389 : CountRange 3186688 3194880 229301 229861 := by
  apply makeRange (bytes:=1024) (mask:=bits389) (tab:=tab389) _ tabs389 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3186688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw389
def bits390 : ℕ := eval% primeBits 8192 3194880 sieveRows flagsBase
def tab390 : ℕ := eval% bytePrefixes bits390 0 1024
theorem raw390 : primeBits 8192 3194880 sieveRows flagsBase=bits390 := by decide +kernel
theorem tabs390 : tab390=bytePrefixes bits390 0 1024 := by decide +kernel
def leaf390 : CountRange 3194880 3203072 229861 230435 := by
  apply makeRange (bytes:=1024) (mask:=bits390) (tab:=tab390) _ tabs390 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3194880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw390
def bits391 : ℕ := eval% primeBits 8192 3203072 sieveRows flagsBase
def tab391 : ℕ := eval% bytePrefixes bits391 0 1024
theorem raw391 : primeBits 8192 3203072 sieveRows flagsBase=bits391 := by decide +kernel
theorem tabs391 : tab391=bytePrefixes bits391 0 1024 := by decide +kernel
def leaf391 : CountRange 3203072 3211264 230435 230984 := by
  apply makeRange (bytes:=1024) (mask:=bits391) (tab:=tab391) _ tabs391 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3203072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw391
def bits392 : ℕ := eval% primeBits 8192 3211264 sieveRows flagsBase
def tab392 : ℕ := eval% bytePrefixes bits392 0 1024
theorem raw392 : primeBits 8192 3211264 sieveRows flagsBase=bits392 := by decide +kernel
theorem tabs392 : tab392=bytePrefixes bits392 0 1024 := by decide +kernel
def leaf392 : CountRange 3211264 3219456 230984 231538 := by
  apply makeRange (bytes:=1024) (mask:=bits392) (tab:=tab392) _ tabs392 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3211264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw392
def bits393 : ℕ := eval% primeBits 8192 3219456 sieveRows flagsBase
def tab393 : ℕ := eval% bytePrefixes bits393 0 1024
theorem raw393 : primeBits 8192 3219456 sieveRows flagsBase=bits393 := by decide +kernel
theorem tabs393 : tab393=bytePrefixes bits393 0 1024 := by decide +kernel
def leaf393 : CountRange 3219456 3227648 231538 232077 := by
  apply makeRange (bytes:=1024) (mask:=bits393) (tab:=tab393) _ tabs393 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3219456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw393
def bits394 : ℕ := eval% primeBits 8192 3227648 sieveRows flagsBase
def tab394 : ℕ := eval% bytePrefixes bits394 0 1024
theorem raw394 : primeBits 8192 3227648 sieveRows flagsBase=bits394 := by decide +kernel
theorem tabs394 : tab394=bytePrefixes bits394 0 1024 := by decide +kernel
def leaf394 : CountRange 3227648 3235840 232077 232640 := by
  apply makeRange (bytes:=1024) (mask:=bits394) (tab:=tab394) _ tabs394 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3227648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw394
def bits395 : ℕ := eval% primeBits 8192 3235840 sieveRows flagsBase
def tab395 : ℕ := eval% bytePrefixes bits395 0 1024
theorem raw395 : primeBits 8192 3235840 sieveRows flagsBase=bits395 := by decide +kernel
theorem tabs395 : tab395=bytePrefixes bits395 0 1024 := by decide +kernel
def leaf395 : CountRange 3235840 3244032 232640 233182 := by
  apply makeRange (bytes:=1024) (mask:=bits395) (tab:=tab395) _ tabs395 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3235840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw395
def bits396 : ℕ := eval% primeBits 8192 3244032 sieveRows flagsBase
def tab396 : ℕ := eval% bytePrefixes bits396 0 1024
theorem raw396 : primeBits 8192 3244032 sieveRows flagsBase=bits396 := by decide +kernel
theorem tabs396 : tab396=bytePrefixes bits396 0 1024 := by decide +kernel
def leaf396 : CountRange 3244032 3252224 233182 233725 := by
  apply makeRange (bytes:=1024) (mask:=bits396) (tab:=tab396) _ tabs396 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3244032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw396
def bits397 : ℕ := eval% primeBits 8192 3252224 sieveRows flagsBase
def tab397 : ℕ := eval% bytePrefixes bits397 0 1024
theorem raw397 : primeBits 8192 3252224 sieveRows flagsBase=bits397 := by decide +kernel
theorem tabs397 : tab397=bytePrefixes bits397 0 1024 := by decide +kernel
def leaf397 : CountRange 3252224 3260416 233725 234274 := by
  apply makeRange (bytes:=1024) (mask:=bits397) (tab:=tab397) _ tabs397 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3252224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw397
def bits398 : ℕ := eval% primeBits 8192 3260416 sieveRows flagsBase
def tab398 : ℕ := eval% bytePrefixes bits398 0 1024
theorem raw398 : primeBits 8192 3260416 sieveRows flagsBase=bits398 := by decide +kernel
theorem tabs398 : tab398=bytePrefixes bits398 0 1024 := by decide +kernel
def leaf398 : CountRange 3260416 3268608 234274 234825 := by
  apply makeRange (bytes:=1024) (mask:=bits398) (tab:=tab398) _ tabs398 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3260416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw398
def bits399 : ℕ := eval% primeBits 8192 3268608 sieveRows flagsBase
def tab399 : ℕ := eval% bytePrefixes bits399 0 1024
theorem raw399 : primeBits 8192 3268608 sieveRows flagsBase=bits399 := by decide +kernel
theorem tabs399 : tab399=bytePrefixes bits399 0 1024 := by decide +kernel
def leaf399 : CountRange 3268608 3276800 234825 235370 := by
  apply makeRange (bytes:=1024) (mask:=bits399) (tab:=tab399) _ tabs399 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3268608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw399
def bits400 : ℕ := eval% primeBits 8192 3276800 sieveRows flagsBase
def tab400 : ℕ := eval% bytePrefixes bits400 0 1024
theorem raw400 : primeBits 8192 3276800 sieveRows flagsBase=bits400 := by decide +kernel
theorem tabs400 : tab400=bytePrefixes bits400 0 1024 := by decide +kernel
def leaf400 : CountRange 3276800 3284992 235370 235916 := by
  apply makeRange (bytes:=1024) (mask:=bits400) (tab:=tab400) _ tabs400 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3276800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw400
def bits401 : ℕ := eval% primeBits 8192 3284992 sieveRows flagsBase
def tab401 : ℕ := eval% bytePrefixes bits401 0 1024
theorem raw401 : primeBits 8192 3284992 sieveRows flagsBase=bits401 := by decide +kernel
theorem tabs401 : tab401=bytePrefixes bits401 0 1024 := by decide +kernel
def leaf401 : CountRange 3284992 3293184 235916 236466 := by
  apply makeRange (bytes:=1024) (mask:=bits401) (tab:=tab401) _ tabs401 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3284992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw401
def bits402 : ℕ := eval% primeBits 8192 3293184 sieveRows flagsBase
def tab402 : ℕ := eval% bytePrefixes bits402 0 1024
theorem raw402 : primeBits 8192 3293184 sieveRows flagsBase=bits402 := by decide +kernel
theorem tabs402 : tab402=bytePrefixes bits402 0 1024 := by decide +kernel
def leaf402 : CountRange 3293184 3301376 236466 236986 := by
  apply makeRange (bytes:=1024) (mask:=bits402) (tab:=tab402) _ tabs402 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3293184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw402
def bits403 : ℕ := eval% primeBits 8192 3301376 sieveRows flagsBase
def tab403 : ℕ := eval% bytePrefixes bits403 0 1024
theorem raw403 : primeBits 8192 3301376 sieveRows flagsBase=bits403 := by decide +kernel
theorem tabs403 : tab403=bytePrefixes bits403 0 1024 := by decide +kernel
def leaf403 : CountRange 3301376 3309568 236986 237544 := by
  apply makeRange (bytes:=1024) (mask:=bits403) (tab:=tab403) _ tabs403 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3301376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw403
def bits404 : ℕ := eval% primeBits 8192 3309568 sieveRows flagsBase
def tab404 : ℕ := eval% bytePrefixes bits404 0 1024
theorem raw404 : primeBits 8192 3309568 sieveRows flagsBase=bits404 := by decide +kernel
theorem tabs404 : tab404=bytePrefixes bits404 0 1024 := by decide +kernel
def leaf404 : CountRange 3309568 3317760 237544 238090 := by
  apply makeRange (bytes:=1024) (mask:=bits404) (tab:=tab404) _ tabs404 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3309568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw404
def bits405 : ℕ := eval% primeBits 8192 3317760 sieveRows flagsBase
def tab405 : ℕ := eval% bytePrefixes bits405 0 1024
theorem raw405 : primeBits 8192 3317760 sieveRows flagsBase=bits405 := by decide +kernel
theorem tabs405 : tab405=bytePrefixes bits405 0 1024 := by decide +kernel
def leaf405 : CountRange 3317760 3325952 238090 238636 := by
  apply makeRange (bytes:=1024) (mask:=bits405) (tab:=tab405) _ tabs405 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3317760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw405
def bits406 : ℕ := eval% primeBits 8192 3325952 sieveRows flagsBase
def tab406 : ℕ := eval% bytePrefixes bits406 0 1024
theorem raw406 : primeBits 8192 3325952 sieveRows flagsBase=bits406 := by decide +kernel
theorem tabs406 : tab406=bytePrefixes bits406 0 1024 := by decide +kernel
def leaf406 : CountRange 3325952 3334144 238636 239171 := by
  apply makeRange (bytes:=1024) (mask:=bits406) (tab:=tab406) _ tabs406 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3325952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw406
def bits407 : ℕ := eval% primeBits 8192 3334144 sieveRows flagsBase
def tab407 : ℕ := eval% bytePrefixes bits407 0 1024
theorem raw407 : primeBits 8192 3334144 sieveRows flagsBase=bits407 := by decide +kernel
theorem tabs407 : tab407=bytePrefixes bits407 0 1024 := by decide +kernel
def leaf407 : CountRange 3334144 3342336 239171 239725 := by
  apply makeRange (bytes:=1024) (mask:=bits407) (tab:=tab407) _ tabs407 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3334144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw407
def bits408 : ℕ := eval% primeBits 8192 3342336 sieveRows flagsBase
def tab408 : ℕ := eval% bytePrefixes bits408 0 1024
theorem raw408 : primeBits 8192 3342336 sieveRows flagsBase=bits408 := by decide +kernel
theorem tabs408 : tab408=bytePrefixes bits408 0 1024 := by decide +kernel
def leaf408 : CountRange 3342336 3350528 239725 240262 := by
  apply makeRange (bytes:=1024) (mask:=bits408) (tab:=tab408) _ tabs408 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3342336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw408
def bits409 : ℕ := eval% primeBits 8192 3350528 sieveRows flagsBase
def tab409 : ℕ := eval% bytePrefixes bits409 0 1024
theorem raw409 : primeBits 8192 3350528 sieveRows flagsBase=bits409 := by decide +kernel
theorem tabs409 : tab409=bytePrefixes bits409 0 1024 := by decide +kernel
def leaf409 : CountRange 3350528 3358720 240262 240777 := by
  apply makeRange (bytes:=1024) (mask:=bits409) (tab:=tab409) _ tabs409 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3350528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw409
def bits410 : ℕ := eval% primeBits 8192 3358720 sieveRows flagsBase
def tab410 : ℕ := eval% bytePrefixes bits410 0 1024
theorem raw410 : primeBits 8192 3358720 sieveRows flagsBase=bits410 := by decide +kernel
theorem tabs410 : tab410=bytePrefixes bits410 0 1024 := by decide +kernel
def leaf410 : CountRange 3358720 3366912 240777 241325 := by
  apply makeRange (bytes:=1024) (mask:=bits410) (tab:=tab410) _ tabs410 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3358720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw410
def bits411 : ℕ := eval% primeBits 8192 3366912 sieveRows flagsBase
def tab411 : ℕ := eval% bytePrefixes bits411 0 1024
theorem raw411 : primeBits 8192 3366912 sieveRows flagsBase=bits411 := by decide +kernel
theorem tabs411 : tab411=bytePrefixes bits411 0 1024 := by decide +kernel
def leaf411 : CountRange 3366912 3375104 241325 241873 := by
  apply makeRange (bytes:=1024) (mask:=bits411) (tab:=tab411) _ tabs411 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3366912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw411
def bits412 : ℕ := eval% primeBits 8192 3375104 sieveRows flagsBase
def tab412 : ℕ := eval% bytePrefixes bits412 0 1024
theorem raw412 : primeBits 8192 3375104 sieveRows flagsBase=bits412 := by decide +kernel
theorem tabs412 : tab412=bytePrefixes bits412 0 1024 := by decide +kernel
def leaf412 : CountRange 3375104 3383296 241873 242422 := by
  apply makeRange (bytes:=1024) (mask:=bits412) (tab:=tab412) _ tabs412 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3375104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw412
def bits413 : ℕ := eval% primeBits 8192 3383296 sieveRows flagsBase
def tab413 : ℕ := eval% bytePrefixes bits413 0 1024
theorem raw413 : primeBits 8192 3383296 sieveRows flagsBase=bits413 := by decide +kernel
theorem tabs413 : tab413=bytePrefixes bits413 0 1024 := by decide +kernel
def leaf413 : CountRange 3383296 3391488 242422 242977 := by
  apply makeRange (bytes:=1024) (mask:=bits413) (tab:=tab413) _ tabs413 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3383296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw413
def bits414 : ℕ := eval% primeBits 8192 3391488 sieveRows flagsBase
def tab414 : ℕ := eval% bytePrefixes bits414 0 1024
theorem raw414 : primeBits 8192 3391488 sieveRows flagsBase=bits414 := by decide +kernel
theorem tabs414 : tab414=bytePrefixes bits414 0 1024 := by decide +kernel
def leaf414 : CountRange 3391488 3399680 242977 243517 := by
  apply makeRange (bytes:=1024) (mask:=bits414) (tab:=tab414) _ tabs414 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3391488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw414
def bits415 : ℕ := eval% primeBits 8192 3399680 sieveRows flagsBase
def tab415 : ℕ := eval% bytePrefixes bits415 0 1024
theorem raw415 : primeBits 8192 3399680 sieveRows flagsBase=bits415 := by decide +kernel
theorem tabs415 : tab415=bytePrefixes bits415 0 1024 := by decide +kernel
def leaf415 : CountRange 3399680 3407872 243517 244069 := by
  apply makeRange (bytes:=1024) (mask:=bits415) (tab:=tab415) _ tabs415 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3399680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw415
def group12 : CountRange 3145728 3407872 226549 244069 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf384 leaf385) (joinRange leaf386 leaf387)) (joinRange (joinRange leaf388 leaf389) (joinRange leaf390 leaf391))) (joinRange (joinRange (joinRange leaf392 leaf393) (joinRange leaf394 leaf395)) (joinRange (joinRange leaf396 leaf397) (joinRange leaf398 leaf399)))) (joinRange (joinRange (joinRange (joinRange leaf400 leaf401) (joinRange leaf402 leaf403)) (joinRange (joinRange leaf404 leaf405) (joinRange leaf406 leaf407))) (joinRange (joinRange (joinRange leaf408 leaf409) (joinRange leaf410 leaf411)) (joinRange (joinRange leaf412 leaf413) (joinRange leaf414 leaf415)))))
end FiroozCount.R11
