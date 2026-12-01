import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits480 : ℕ := eval% primeBits 8192 3932160 sieveRows flagsBase
def tab480 : ℕ := eval% bytePrefixes bits480 0 1024
theorem raw480 : primeBits 8192 3932160 sieveRows flagsBase=bits480 := by decide +kernel
theorem tabs480 : tab480=bytePrefixes bits480 0 1024 := by decide +kernel
def leaf480 : CountRange 3932160 3940352 278737 279272 := by
  apply makeRange (bytes:=1024) (mask:=bits480) (tab:=tab480) _ tabs480 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3932160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw480
def bits481 : ℕ := eval% primeBits 8192 3940352 sieveRows flagsBase
def tab481 : ℕ := eval% bytePrefixes bits481 0 1024
theorem raw481 : primeBits 8192 3940352 sieveRows flagsBase=bits481 := by decide +kernel
theorem tabs481 : tab481=bytePrefixes bits481 0 1024 := by decide +kernel
def leaf481 : CountRange 3940352 3948544 279272 279821 := by
  apply makeRange (bytes:=1024) (mask:=bits481) (tab:=tab481) _ tabs481 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3940352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw481
def bits482 : ℕ := eval% primeBits 8192 3948544 sieveRows flagsBase
def tab482 : ℕ := eval% bytePrefixes bits482 0 1024
theorem raw482 : primeBits 8192 3948544 sieveRows flagsBase=bits482 := by decide +kernel
theorem tabs482 : tab482=bytePrefixes bits482 0 1024 := by decide +kernel
def leaf482 : CountRange 3948544 3956736 279821 280351 := by
  apply makeRange (bytes:=1024) (mask:=bits482) (tab:=tab482) _ tabs482 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3948544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw482
def bits483 : ℕ := eval% primeBits 8192 3956736 sieveRows flagsBase
def tab483 : ℕ := eval% bytePrefixes bits483 0 1024
theorem raw483 : primeBits 8192 3956736 sieveRows flagsBase=bits483 := by decide +kernel
theorem tabs483 : tab483=bytePrefixes bits483 0 1024 := by decide +kernel
def leaf483 : CountRange 3956736 3964928 280351 280882 := by
  apply makeRange (bytes:=1024) (mask:=bits483) (tab:=tab483) _ tabs483 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3956736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw483
def bits484 : ℕ := eval% primeBits 8192 3964928 sieveRows flagsBase
def tab484 : ℕ := eval% bytePrefixes bits484 0 1024
theorem raw484 : primeBits 8192 3964928 sieveRows flagsBase=bits484 := by decide +kernel
theorem tabs484 : tab484=bytePrefixes bits484 0 1024 := by decide +kernel
def leaf484 : CountRange 3964928 3973120 280882 281406 := by
  apply makeRange (bytes:=1024) (mask:=bits484) (tab:=tab484) _ tabs484 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3964928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw484
def bits485 : ℕ := eval% primeBits 8192 3973120 sieveRows flagsBase
def tab485 : ℕ := eval% bytePrefixes bits485 0 1024
theorem raw485 : primeBits 8192 3973120 sieveRows flagsBase=bits485 := by decide +kernel
theorem tabs485 : tab485=bytePrefixes bits485 0 1024 := by decide +kernel
def leaf485 : CountRange 3973120 3981312 281406 281955 := by
  apply makeRange (bytes:=1024) (mask:=bits485) (tab:=tab485) _ tabs485 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3973120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw485
def bits486 : ℕ := eval% primeBits 8192 3981312 sieveRows flagsBase
def tab486 : ℕ := eval% bytePrefixes bits486 0 1024
theorem raw486 : primeBits 8192 3981312 sieveRows flagsBase=bits486 := by decide +kernel
theorem tabs486 : tab486=bytePrefixes bits486 0 1024 := by decide +kernel
def leaf486 : CountRange 3981312 3989504 281955 282474 := by
  apply makeRange (bytes:=1024) (mask:=bits486) (tab:=tab486) _ tabs486 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3981312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw486
def bits487 : ℕ := eval% primeBits 8192 3989504 sieveRows flagsBase
def tab487 : ℕ := eval% bytePrefixes bits487 0 1024
theorem raw487 : primeBits 8192 3989504 sieveRows flagsBase=bits487 := by decide +kernel
theorem tabs487 : tab487=bytePrefixes bits487 0 1024 := by decide +kernel
def leaf487 : CountRange 3989504 3997696 282474 282992 := by
  apply makeRange (bytes:=1024) (mask:=bits487) (tab:=tab487) _ tabs487 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3989504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw487
def bits488 : ℕ := eval% primeBits 8192 3997696 sieveRows flagsBase
def tab488 : ℕ := eval% bytePrefixes bits488 0 1024
theorem raw488 : primeBits 8192 3997696 sieveRows flagsBase=bits488 := by decide +kernel
theorem tabs488 : tab488=bytePrefixes bits488 0 1024 := by decide +kernel
def leaf488 : CountRange 3997696 4005888 282992 283520 := by
  apply makeRange (bytes:=1024) (mask:=bits488) (tab:=tab488) _ tabs488 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3997696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw488
def bits489 : ℕ := eval% primeBits 8192 4005888 sieveRows flagsBase
def tab489 : ℕ := eval% bytePrefixes bits489 0 1024
theorem raw489 : primeBits 8192 4005888 sieveRows flagsBase=bits489 := by decide +kernel
theorem tabs489 : tab489=bytePrefixes bits489 0 1024 := by decide +kernel
def leaf489 : CountRange 4005888 4014080 283520 284073 := by
  apply makeRange (bytes:=1024) (mask:=bits489) (tab:=tab489) _ tabs489 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4005888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw489
def bits490 : ℕ := eval% primeBits 8192 4014080 sieveRows flagsBase
def tab490 : ℕ := eval% bytePrefixes bits490 0 1024
theorem raw490 : primeBits 8192 4014080 sieveRows flagsBase=bits490 := by decide +kernel
theorem tabs490 : tab490=bytePrefixes bits490 0 1024 := by decide +kernel
def leaf490 : CountRange 4014080 4022272 284073 284617 := by
  apply makeRange (bytes:=1024) (mask:=bits490) (tab:=tab490) _ tabs490 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4014080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw490
def bits491 : ℕ := eval% primeBits 8192 4022272 sieveRows flagsBase
def tab491 : ℕ := eval% bytePrefixes bits491 0 1024
theorem raw491 : primeBits 8192 4022272 sieveRows flagsBase=bits491 := by decide +kernel
theorem tabs491 : tab491=bytePrefixes bits491 0 1024 := by decide +kernel
def leaf491 : CountRange 4022272 4030464 284617 285162 := by
  apply makeRange (bytes:=1024) (mask:=bits491) (tab:=tab491) _ tabs491 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4022272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw491
def bits492 : ℕ := eval% primeBits 8192 4030464 sieveRows flagsBase
def tab492 : ℕ := eval% bytePrefixes bits492 0 1024
theorem raw492 : primeBits 8192 4030464 sieveRows flagsBase=bits492 := by decide +kernel
theorem tabs492 : tab492=bytePrefixes bits492 0 1024 := by decide +kernel
def leaf492 : CountRange 4030464 4038656 285162 285721 := by
  apply makeRange (bytes:=1024) (mask:=bits492) (tab:=tab492) _ tabs492 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4030464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw492
def bits493 : ℕ := eval% primeBits 8192 4038656 sieveRows flagsBase
def tab493 : ℕ := eval% bytePrefixes bits493 0 1024
theorem raw493 : primeBits 8192 4038656 sieveRows flagsBase=bits493 := by decide +kernel
theorem tabs493 : tab493=bytePrefixes bits493 0 1024 := by decide +kernel
def leaf493 : CountRange 4038656 4046848 285721 286283 := by
  apply makeRange (bytes:=1024) (mask:=bits493) (tab:=tab493) _ tabs493 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4038656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw493
def bits494 : ℕ := eval% primeBits 8192 4046848 sieveRows flagsBase
def tab494 : ℕ := eval% bytePrefixes bits494 0 1024
theorem raw494 : primeBits 8192 4046848 sieveRows flagsBase=bits494 := by decide +kernel
theorem tabs494 : tab494=bytePrefixes bits494 0 1024 := by decide +kernel
def leaf494 : CountRange 4046848 4055040 286283 286809 := by
  apply makeRange (bytes:=1024) (mask:=bits494) (tab:=tab494) _ tabs494 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4046848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw494
def bits495 : ℕ := eval% primeBits 8192 4055040 sieveRows flagsBase
def tab495 : ℕ := eval% bytePrefixes bits495 0 1024
theorem raw495 : primeBits 8192 4055040 sieveRows flagsBase=bits495 := by decide +kernel
theorem tabs495 : tab495=bytePrefixes bits495 0 1024 := by decide +kernel
def leaf495 : CountRange 4055040 4063232 286809 287346 := by
  apply makeRange (bytes:=1024) (mask:=bits495) (tab:=tab495) _ tabs495 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4055040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw495
def bits496 : ℕ := eval% primeBits 8192 4063232 sieveRows flagsBase
def tab496 : ℕ := eval% bytePrefixes bits496 0 1024
theorem raw496 : primeBits 8192 4063232 sieveRows flagsBase=bits496 := by decide +kernel
theorem tabs496 : tab496=bytePrefixes bits496 0 1024 := by decide +kernel
def leaf496 : CountRange 4063232 4071424 287346 287877 := by
  apply makeRange (bytes:=1024) (mask:=bits496) (tab:=tab496) _ tabs496 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4063232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw496
def bits497 : ℕ := eval% primeBits 8192 4071424 sieveRows flagsBase
def tab497 : ℕ := eval% bytePrefixes bits497 0 1024
theorem raw497 : primeBits 8192 4071424 sieveRows flagsBase=bits497 := by decide +kernel
theorem tabs497 : tab497=bytePrefixes bits497 0 1024 := by decide +kernel
def leaf497 : CountRange 4071424 4079616 287877 288429 := by
  apply makeRange (bytes:=1024) (mask:=bits497) (tab:=tab497) _ tabs497 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4071424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw497
def bits498 : ℕ := eval% primeBits 8192 4079616 sieveRows flagsBase
def tab498 : ℕ := eval% bytePrefixes bits498 0 1024
theorem raw498 : primeBits 8192 4079616 sieveRows flagsBase=bits498 := by decide +kernel
theorem tabs498 : tab498=bytePrefixes bits498 0 1024 := by decide +kernel
def leaf498 : CountRange 4079616 4087808 288429 288969 := by
  apply makeRange (bytes:=1024) (mask:=bits498) (tab:=tab498) _ tabs498 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4079616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw498
def bits499 : ℕ := eval% primeBits 8192 4087808 sieveRows flagsBase
def tab499 : ℕ := eval% bytePrefixes bits499 0 1024
theorem raw499 : primeBits 8192 4087808 sieveRows flagsBase=bits499 := by decide +kernel
theorem tabs499 : tab499=bytePrefixes bits499 0 1024 := by decide +kernel
def leaf499 : CountRange 4087808 4096000 288969 289511 := by
  apply makeRange (bytes:=1024) (mask:=bits499) (tab:=tab499) _ tabs499 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4087808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw499
def bits500 : ℕ := eval% primeBits 8192 4096000 sieveRows flagsBase
def tab500 : ℕ := eval% bytePrefixes bits500 0 1024
theorem raw500 : primeBits 8192 4096000 sieveRows flagsBase=bits500 := by decide +kernel
theorem tabs500 : tab500=bytePrefixes bits500 0 1024 := by decide +kernel
def leaf500 : CountRange 4096000 4104192 289511 290035 := by
  apply makeRange (bytes:=1024) (mask:=bits500) (tab:=tab500) _ tabs500 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4096000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw500
def bits501 : ℕ := eval% primeBits 8192 4104192 sieveRows flagsBase
def tab501 : ℕ := eval% bytePrefixes bits501 0 1024
theorem raw501 : primeBits 8192 4104192 sieveRows flagsBase=bits501 := by decide +kernel
theorem tabs501 : tab501=bytePrefixes bits501 0 1024 := by decide +kernel
def leaf501 : CountRange 4104192 4112384 290035 290594 := by
  apply makeRange (bytes:=1024) (mask:=bits501) (tab:=tab501) _ tabs501 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4104192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw501
def bits502 : ℕ := eval% primeBits 8192 4112384 sieveRows flagsBase
def tab502 : ℕ := eval% bytePrefixes bits502 0 1024
theorem raw502 : primeBits 8192 4112384 sieveRows flagsBase=bits502 := by decide +kernel
theorem tabs502 : tab502=bytePrefixes bits502 0 1024 := by decide +kernel
def leaf502 : CountRange 4112384 4120576 290594 291100 := by
  apply makeRange (bytes:=1024) (mask:=bits502) (tab:=tab502) _ tabs502 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4112384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw502
def bits503 : ℕ := eval% primeBits 8192 4120576 sieveRows flagsBase
def tab503 : ℕ := eval% bytePrefixes bits503 0 1024
theorem raw503 : primeBits 8192 4120576 sieveRows flagsBase=bits503 := by decide +kernel
theorem tabs503 : tab503=bytePrefixes bits503 0 1024 := by decide +kernel
def leaf503 : CountRange 4120576 4128768 291100 291640 := by
  apply makeRange (bytes:=1024) (mask:=bits503) (tab:=tab503) _ tabs503 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4120576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw503
def bits504 : ℕ := eval% primeBits 8192 4128768 sieveRows flagsBase
def tab504 : ℕ := eval% bytePrefixes bits504 0 1024
theorem raw504 : primeBits 8192 4128768 sieveRows flagsBase=bits504 := by decide +kernel
theorem tabs504 : tab504=bytePrefixes bits504 0 1024 := by decide +kernel
def leaf504 : CountRange 4128768 4136960 291640 292147 := by
  apply makeRange (bytes:=1024) (mask:=bits504) (tab:=tab504) _ tabs504 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4128768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw504
def bits505 : ℕ := eval% primeBits 8192 4136960 sieveRows flagsBase
def tab505 : ℕ := eval% bytePrefixes bits505 0 1024
theorem raw505 : primeBits 8192 4136960 sieveRows flagsBase=bits505 := by decide +kernel
theorem tabs505 : tab505=bytePrefixes bits505 0 1024 := by decide +kernel
def leaf505 : CountRange 4136960 4145152 292147 292690 := by
  apply makeRange (bytes:=1024) (mask:=bits505) (tab:=tab505) _ tabs505 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4136960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw505
def bits506 : ℕ := eval% primeBits 8192 4145152 sieveRows flagsBase
def tab506 : ℕ := eval% bytePrefixes bits506 0 1024
theorem raw506 : primeBits 8192 4145152 sieveRows flagsBase=bits506 := by decide +kernel
theorem tabs506 : tab506=bytePrefixes bits506 0 1024 := by decide +kernel
def leaf506 : CountRange 4145152 4153344 292690 293228 := by
  apply makeRange (bytes:=1024) (mask:=bits506) (tab:=tab506) _ tabs506 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4145152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw506
def bits507 : ℕ := eval% primeBits 8192 4153344 sieveRows flagsBase
def tab507 : ℕ := eval% bytePrefixes bits507 0 1024
theorem raw507 : primeBits 8192 4153344 sieveRows flagsBase=bits507 := by decide +kernel
theorem tabs507 : tab507=bytePrefixes bits507 0 1024 := by decide +kernel
def leaf507 : CountRange 4153344 4161536 293228 293777 := by
  apply makeRange (bytes:=1024) (mask:=bits507) (tab:=tab507) _ tabs507 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4153344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw507
def bits508 : ℕ := eval% primeBits 8192 4161536 sieveRows flagsBase
def tab508 : ℕ := eval% bytePrefixes bits508 0 1024
theorem raw508 : primeBits 8192 4161536 sieveRows flagsBase=bits508 := by decide +kernel
theorem tabs508 : tab508=bytePrefixes bits508 0 1024 := by decide +kernel
def leaf508 : CountRange 4161536 4169728 293777 294329 := by
  apply makeRange (bytes:=1024) (mask:=bits508) (tab:=tab508) _ tabs508 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4161536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw508
def bits509 : ℕ := eval% primeBits 8192 4169728 sieveRows flagsBase
def tab509 : ℕ := eval% bytePrefixes bits509 0 1024
theorem raw509 : primeBits 8192 4169728 sieveRows flagsBase=bits509 := by decide +kernel
theorem tabs509 : tab509=bytePrefixes bits509 0 1024 := by decide +kernel
def leaf509 : CountRange 4169728 4177920 294329 294847 := by
  apply makeRange (bytes:=1024) (mask:=bits509) (tab:=tab509) _ tabs509 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4169728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw509
def bits510 : ℕ := eval% primeBits 8192 4177920 sieveRows flagsBase
def tab510 : ℕ := eval% bytePrefixes bits510 0 1024
theorem raw510 : primeBits 8192 4177920 sieveRows flagsBase=bits510 := by decide +kernel
theorem tabs510 : tab510=bytePrefixes bits510 0 1024 := by decide +kernel
def leaf510 : CountRange 4177920 4186112 294847 295410 := by
  apply makeRange (bytes:=1024) (mask:=bits510) (tab:=tab510) _ tabs510 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4177920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw510
def bits511 : ℕ := eval% primeBits 8192 4186112 sieveRows flagsBase
def tab511 : ℕ := eval% bytePrefixes bits511 0 1024
theorem raw511 : primeBits 8192 4186112 sieveRows flagsBase=bits511 := by decide +kernel
theorem tabs511 : tab511=bytePrefixes bits511 0 1024 := by decide +kernel
def leaf511 : CountRange 4186112 4194304 295410 295947 := by
  apply makeRange (bytes:=1024) (mask:=bits511) (tab:=tab511) _ tabs511 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4186112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw511
def group15 : CountRange 3932160 4194304 278737 295947 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf480 leaf481) (joinRange leaf482 leaf483)) (joinRange (joinRange leaf484 leaf485) (joinRange leaf486 leaf487))) (joinRange (joinRange (joinRange leaf488 leaf489) (joinRange leaf490 leaf491)) (joinRange (joinRange leaf492 leaf493) (joinRange leaf494 leaf495)))) (joinRange (joinRange (joinRange (joinRange leaf496 leaf497) (joinRange leaf498 leaf499)) (joinRange (joinRange leaf500 leaf501) (joinRange leaf502 leaf503))) (joinRange (joinRange (joinRange leaf504 leaf505) (joinRange leaf506 leaf507)) (joinRange (joinRange leaf508 leaf509) (joinRange leaf510 leaf511)))))
end FiroozCount.R11
