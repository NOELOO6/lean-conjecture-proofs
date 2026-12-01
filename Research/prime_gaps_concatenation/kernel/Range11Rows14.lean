import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits448 : ℕ := eval% primeBits 8192 3670016 sieveRows flagsBase
def tab448 : ℕ := eval% bytePrefixes bits448 0 1024
theorem raw448 : primeBits 8192 3670016 sieveRows flagsBase=bits448 := by decide +kernel
theorem tabs448 : tab448=bytePrefixes bits448 0 1024 := by decide +kernel
def leaf448 : CountRange 3670016 3678208 261378 261947 := by
  apply makeRange (bytes:=1024) (mask:=bits448) (tab:=tab448) _ tabs448 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3670016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw448
def bits449 : ℕ := eval% primeBits 8192 3678208 sieveRows flagsBase
def tab449 : ℕ := eval% bytePrefixes bits449 0 1024
theorem raw449 : primeBits 8192 3678208 sieveRows flagsBase=bits449 := by decide +kernel
theorem tabs449 : tab449=bytePrefixes bits449 0 1024 := by decide +kernel
def leaf449 : CountRange 3678208 3686400 261947 262479 := by
  apply makeRange (bytes:=1024) (mask:=bits449) (tab:=tab449) _ tabs449 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3678208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw449
def bits450 : ℕ := eval% primeBits 8192 3686400 sieveRows flagsBase
def tab450 : ℕ := eval% bytePrefixes bits450 0 1024
theorem raw450 : primeBits 8192 3686400 sieveRows flagsBase=bits450 := by decide +kernel
theorem tabs450 : tab450=bytePrefixes bits450 0 1024 := by decide +kernel
def leaf450 : CountRange 3686400 3694592 262479 263024 := by
  apply makeRange (bytes:=1024) (mask:=bits450) (tab:=tab450) _ tabs450 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3686400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw450
def bits451 : ℕ := eval% primeBits 8192 3694592 sieveRows flagsBase
def tab451 : ℕ := eval% bytePrefixes bits451 0 1024
theorem raw451 : primeBits 8192 3694592 sieveRows flagsBase=bits451 := by decide +kernel
theorem tabs451 : tab451=bytePrefixes bits451 0 1024 := by decide +kernel
def leaf451 : CountRange 3694592 3702784 263024 263582 := by
  apply makeRange (bytes:=1024) (mask:=bits451) (tab:=tab451) _ tabs451 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3694592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw451
def bits452 : ℕ := eval% primeBits 8192 3702784 sieveRows flagsBase
def tab452 : ℕ := eval% bytePrefixes bits452 0 1024
theorem raw452 : primeBits 8192 3702784 sieveRows flagsBase=bits452 := by decide +kernel
theorem tabs452 : tab452=bytePrefixes bits452 0 1024 := by decide +kernel
def leaf452 : CountRange 3702784 3710976 263582 264106 := by
  apply makeRange (bytes:=1024) (mask:=bits452) (tab:=tab452) _ tabs452 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3702784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw452
def bits453 : ℕ := eval% primeBits 8192 3710976 sieveRows flagsBase
def tab453 : ℕ := eval% bytePrefixes bits453 0 1024
theorem raw453 : primeBits 8192 3710976 sieveRows flagsBase=bits453 := by decide +kernel
theorem tabs453 : tab453=bytePrefixes bits453 0 1024 := by decide +kernel
def leaf453 : CountRange 3710976 3719168 264106 264661 := by
  apply makeRange (bytes:=1024) (mask:=bits453) (tab:=tab453) _ tabs453 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3710976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw453
def bits454 : ℕ := eval% primeBits 8192 3719168 sieveRows flagsBase
def tab454 : ℕ := eval% bytePrefixes bits454 0 1024
theorem raw454 : primeBits 8192 3719168 sieveRows flagsBase=bits454 := by decide +kernel
theorem tabs454 : tab454=bytePrefixes bits454 0 1024 := by decide +kernel
def leaf454 : CountRange 3719168 3727360 264661 265224 := by
  apply makeRange (bytes:=1024) (mask:=bits454) (tab:=tab454) _ tabs454 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3719168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw454
def bits455 : ℕ := eval% primeBits 8192 3727360 sieveRows flagsBase
def tab455 : ℕ := eval% bytePrefixes bits455 0 1024
theorem raw455 : primeBits 8192 3727360 sieveRows flagsBase=bits455 := by decide +kernel
theorem tabs455 : tab455=bytePrefixes bits455 0 1024 := by decide +kernel
def leaf455 : CountRange 3727360 3735552 265224 265772 := by
  apply makeRange (bytes:=1024) (mask:=bits455) (tab:=tab455) _ tabs455 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3727360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw455
def bits456 : ℕ := eval% primeBits 8192 3735552 sieveRows flagsBase
def tab456 : ℕ := eval% bytePrefixes bits456 0 1024
theorem raw456 : primeBits 8192 3735552 sieveRows flagsBase=bits456 := by decide +kernel
theorem tabs456 : tab456=bytePrefixes bits456 0 1024 := by decide +kernel
def leaf456 : CountRange 3735552 3743744 265772 266309 := by
  apply makeRange (bytes:=1024) (mask:=bits456) (tab:=tab456) _ tabs456 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3735552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw456
def bits457 : ℕ := eval% primeBits 8192 3743744 sieveRows flagsBase
def tab457 : ℕ := eval% bytePrefixes bits457 0 1024
theorem raw457 : primeBits 8192 3743744 sieveRows flagsBase=bits457 := by decide +kernel
theorem tabs457 : tab457=bytePrefixes bits457 0 1024 := by decide +kernel
def leaf457 : CountRange 3743744 3751936 266309 266856 := by
  apply makeRange (bytes:=1024) (mask:=bits457) (tab:=tab457) _ tabs457 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3743744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw457
def bits458 : ℕ := eval% primeBits 8192 3751936 sieveRows flagsBase
def tab458 : ℕ := eval% bytePrefixes bits458 0 1024
theorem raw458 : primeBits 8192 3751936 sieveRows flagsBase=bits458 := by decide +kernel
theorem tabs458 : tab458=bytePrefixes bits458 0 1024 := by decide +kernel
def leaf458 : CountRange 3751936 3760128 266856 267396 := by
  apply makeRange (bytes:=1024) (mask:=bits458) (tab:=tab458) _ tabs458 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3751936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw458
def bits459 : ℕ := eval% primeBits 8192 3760128 sieveRows flagsBase
def tab459 : ℕ := eval% bytePrefixes bits459 0 1024
theorem raw459 : primeBits 8192 3760128 sieveRows flagsBase=bits459 := by decide +kernel
theorem tabs459 : tab459=bytePrefixes bits459 0 1024 := by decide +kernel
def leaf459 : CountRange 3760128 3768320 267396 267908 := by
  apply makeRange (bytes:=1024) (mask:=bits459) (tab:=tab459) _ tabs459 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3760128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw459
def bits460 : ℕ := eval% primeBits 8192 3768320 sieveRows flagsBase
def tab460 : ℕ := eval% bytePrefixes bits460 0 1024
theorem raw460 : primeBits 8192 3768320 sieveRows flagsBase=bits460 := by decide +kernel
theorem tabs460 : tab460=bytePrefixes bits460 0 1024 := by decide +kernel
def leaf460 : CountRange 3768320 3776512 267908 268433 := by
  apply makeRange (bytes:=1024) (mask:=bits460) (tab:=tab460) _ tabs460 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3768320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw460
def bits461 : ℕ := eval% primeBits 8192 3776512 sieveRows flagsBase
def tab461 : ℕ := eval% bytePrefixes bits461 0 1024
theorem raw461 : primeBits 8192 3776512 sieveRows flagsBase=bits461 := by decide +kernel
theorem tabs461 : tab461=bytePrefixes bits461 0 1024 := by decide +kernel
def leaf461 : CountRange 3776512 3784704 268433 268984 := by
  apply makeRange (bytes:=1024) (mask:=bits461) (tab:=tab461) _ tabs461 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3776512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw461
def bits462 : ℕ := eval% primeBits 8192 3784704 sieveRows flagsBase
def tab462 : ℕ := eval% bytePrefixes bits462 0 1024
theorem raw462 : primeBits 8192 3784704 sieveRows flagsBase=bits462 := by decide +kernel
theorem tabs462 : tab462=bytePrefixes bits462 0 1024 := by decide +kernel
def leaf462 : CountRange 3784704 3792896 268984 269521 := by
  apply makeRange (bytes:=1024) (mask:=bits462) (tab:=tab462) _ tabs462 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3784704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw462
def bits463 : ℕ := eval% primeBits 8192 3792896 sieveRows flagsBase
def tab463 : ℕ := eval% bytePrefixes bits463 0 1024
theorem raw463 : primeBits 8192 3792896 sieveRows flagsBase=bits463 := by decide +kernel
theorem tabs463 : tab463=bytePrefixes bits463 0 1024 := by decide +kernel
def leaf463 : CountRange 3792896 3801088 269521 270055 := by
  apply makeRange (bytes:=1024) (mask:=bits463) (tab:=tab463) _ tabs463 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3792896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw463
def bits464 : ℕ := eval% primeBits 8192 3801088 sieveRows flagsBase
def tab464 : ℕ := eval% bytePrefixes bits464 0 1024
theorem raw464 : primeBits 8192 3801088 sieveRows flagsBase=bits464 := by decide +kernel
theorem tabs464 : tab464=bytePrefixes bits464 0 1024 := by decide +kernel
def leaf464 : CountRange 3801088 3809280 270055 270587 := by
  apply makeRange (bytes:=1024) (mask:=bits464) (tab:=tab464) _ tabs464 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3801088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw464
def bits465 : ℕ := eval% primeBits 8192 3809280 sieveRows flagsBase
def tab465 : ℕ := eval% bytePrefixes bits465 0 1024
theorem raw465 : primeBits 8192 3809280 sieveRows flagsBase=bits465 := by decide +kernel
theorem tabs465 : tab465=bytePrefixes bits465 0 1024 := by decide +kernel
def leaf465 : CountRange 3809280 3817472 270587 271158 := by
  apply makeRange (bytes:=1024) (mask:=bits465) (tab:=tab465) _ tabs465 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3809280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw465
def bits466 : ℕ := eval% primeBits 8192 3817472 sieveRows flagsBase
def tab466 : ℕ := eval% bytePrefixes bits466 0 1024
theorem raw466 : primeBits 8192 3817472 sieveRows flagsBase=bits466 := by decide +kernel
theorem tabs466 : tab466=bytePrefixes bits466 0 1024 := by decide +kernel
def leaf466 : CountRange 3817472 3825664 271158 271715 := by
  apply makeRange (bytes:=1024) (mask:=bits466) (tab:=tab466) _ tabs466 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3817472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw466
def bits467 : ℕ := eval% primeBits 8192 3825664 sieveRows flagsBase
def tab467 : ℕ := eval% bytePrefixes bits467 0 1024
theorem raw467 : primeBits 8192 3825664 sieveRows flagsBase=bits467 := by decide +kernel
theorem tabs467 : tab467=bytePrefixes bits467 0 1024 := by decide +kernel
def leaf467 : CountRange 3825664 3833856 271715 272244 := by
  apply makeRange (bytes:=1024) (mask:=bits467) (tab:=tab467) _ tabs467 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3825664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw467
def bits468 : ℕ := eval% primeBits 8192 3833856 sieveRows flagsBase
def tab468 : ℕ := eval% bytePrefixes bits468 0 1024
theorem raw468 : primeBits 8192 3833856 sieveRows flagsBase=bits468 := by decide +kernel
theorem tabs468 : tab468=bytePrefixes bits468 0 1024 := by decide +kernel
def leaf468 : CountRange 3833856 3842048 272244 272793 := by
  apply makeRange (bytes:=1024) (mask:=bits468) (tab:=tab468) _ tabs468 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3833856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw468
def bits469 : ℕ := eval% primeBits 8192 3842048 sieveRows flagsBase
def tab469 : ℕ := eval% bytePrefixes bits469 0 1024
theorem raw469 : primeBits 8192 3842048 sieveRows flagsBase=bits469 := by decide +kernel
theorem tabs469 : tab469=bytePrefixes bits469 0 1024 := by decide +kernel
def leaf469 : CountRange 3842048 3850240 272793 273336 := by
  apply makeRange (bytes:=1024) (mask:=bits469) (tab:=tab469) _ tabs469 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3842048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw469
def bits470 : ℕ := eval% primeBits 8192 3850240 sieveRows flagsBase
def tab470 : ℕ := eval% bytePrefixes bits470 0 1024
theorem raw470 : primeBits 8192 3850240 sieveRows flagsBase=bits470 := by decide +kernel
theorem tabs470 : tab470=bytePrefixes bits470 0 1024 := by decide +kernel
def leaf470 : CountRange 3850240 3858432 273336 273865 := by
  apply makeRange (bytes:=1024) (mask:=bits470) (tab:=tab470) _ tabs470 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3850240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw470
def bits471 : ℕ := eval% primeBits 8192 3858432 sieveRows flagsBase
def tab471 : ℕ := eval% bytePrefixes bits471 0 1024
theorem raw471 : primeBits 8192 3858432 sieveRows flagsBase=bits471 := by decide +kernel
theorem tabs471 : tab471=bytePrefixes bits471 0 1024 := by decide +kernel
def leaf471 : CountRange 3858432 3866624 273865 274394 := by
  apply makeRange (bytes:=1024) (mask:=bits471) (tab:=tab471) _ tabs471 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3858432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw471
def bits472 : ℕ := eval% primeBits 8192 3866624 sieveRows flagsBase
def tab472 : ℕ := eval% bytePrefixes bits472 0 1024
theorem raw472 : primeBits 8192 3866624 sieveRows flagsBase=bits472 := by decide +kernel
theorem tabs472 : tab472=bytePrefixes bits472 0 1024 := by decide +kernel
def leaf472 : CountRange 3866624 3874816 274394 274932 := by
  apply makeRange (bytes:=1024) (mask:=bits472) (tab:=tab472) _ tabs472 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3866624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw472
def bits473 : ℕ := eval% primeBits 8192 3874816 sieveRows flagsBase
def tab473 : ℕ := eval% bytePrefixes bits473 0 1024
theorem raw473 : primeBits 8192 3874816 sieveRows flagsBase=bits473 := by decide +kernel
theorem tabs473 : tab473=bytePrefixes bits473 0 1024 := by decide +kernel
def leaf473 : CountRange 3874816 3883008 274932 275467 := by
  apply makeRange (bytes:=1024) (mask:=bits473) (tab:=tab473) _ tabs473 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3874816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw473
def bits474 : ℕ := eval% primeBits 8192 3883008 sieveRows flagsBase
def tab474 : ℕ := eval% bytePrefixes bits474 0 1024
theorem raw474 : primeBits 8192 3883008 sieveRows flagsBase=bits474 := by decide +kernel
theorem tabs474 : tab474=bytePrefixes bits474 0 1024 := by decide +kernel
def leaf474 : CountRange 3883008 3891200 275467 276012 := by
  apply makeRange (bytes:=1024) (mask:=bits474) (tab:=tab474) _ tabs474 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3883008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw474
def bits475 : ℕ := eval% primeBits 8192 3891200 sieveRows flagsBase
def tab475 : ℕ := eval% bytePrefixes bits475 0 1024
theorem raw475 : primeBits 8192 3891200 sieveRows flagsBase=bits475 := by decide +kernel
theorem tabs475 : tab475=bytePrefixes bits475 0 1024 := by decide +kernel
def leaf475 : CountRange 3891200 3899392 276012 276570 := by
  apply makeRange (bytes:=1024) (mask:=bits475) (tab:=tab475) _ tabs475 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3891200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw475
def bits476 : ℕ := eval% primeBits 8192 3899392 sieveRows flagsBase
def tab476 : ℕ := eval% bytePrefixes bits476 0 1024
theorem raw476 : primeBits 8192 3899392 sieveRows flagsBase=bits476 := by decide +kernel
theorem tabs476 : tab476=bytePrefixes bits476 0 1024 := by decide +kernel
def leaf476 : CountRange 3899392 3907584 276570 277095 := by
  apply makeRange (bytes:=1024) (mask:=bits476) (tab:=tab476) _ tabs476 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3899392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw476
def bits477 : ℕ := eval% primeBits 8192 3907584 sieveRows flagsBase
def tab477 : ℕ := eval% bytePrefixes bits477 0 1024
theorem raw477 : primeBits 8192 3907584 sieveRows flagsBase=bits477 := by decide +kernel
theorem tabs477 : tab477=bytePrefixes bits477 0 1024 := by decide +kernel
def leaf477 : CountRange 3907584 3915776 277095 277639 := by
  apply makeRange (bytes:=1024) (mask:=bits477) (tab:=tab477) _ tabs477 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3907584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw477
def bits478 : ℕ := eval% primeBits 8192 3915776 sieveRows flagsBase
def tab478 : ℕ := eval% bytePrefixes bits478 0 1024
theorem raw478 : primeBits 8192 3915776 sieveRows flagsBase=bits478 := by decide +kernel
theorem tabs478 : tab478=bytePrefixes bits478 0 1024 := by decide +kernel
def leaf478 : CountRange 3915776 3923968 277639 278174 := by
  apply makeRange (bytes:=1024) (mask:=bits478) (tab:=tab478) _ tabs478 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3915776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw478
def bits479 : ℕ := eval% primeBits 8192 3923968 sieveRows flagsBase
def tab479 : ℕ := eval% bytePrefixes bits479 0 1024
theorem raw479 : primeBits 8192 3923968 sieveRows flagsBase=bits479 := by decide +kernel
theorem tabs479 : tab479=bytePrefixes bits479 0 1024 := by decide +kernel
def leaf479 : CountRange 3923968 3932160 278174 278737 := by
  apply makeRange (bytes:=1024) (mask:=bits479) (tab:=tab479) _ tabs479 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3923968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw479
def group14 : CountRange 3670016 3932160 261378 278737 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf448 leaf449) (joinRange leaf450 leaf451)) (joinRange (joinRange leaf452 leaf453) (joinRange leaf454 leaf455))) (joinRange (joinRange (joinRange leaf456 leaf457) (joinRange leaf458 leaf459)) (joinRange (joinRange leaf460 leaf461) (joinRange leaf462 leaf463)))) (joinRange (joinRange (joinRange (joinRange leaf464 leaf465) (joinRange leaf466 leaf467)) (joinRange (joinRange leaf468 leaf469) (joinRange leaf470 leaf471))) (joinRange (joinRange (joinRange leaf472 leaf473) (joinRange leaf474 leaf475)) (joinRange (joinRange leaf476 leaf477) (joinRange leaf478 leaf479)))))
end FiroozCount.R11
