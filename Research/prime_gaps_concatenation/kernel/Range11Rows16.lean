import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits512 : ℕ := eval% primeBits 8192 4194304 sieveRows flagsBase
def tab512 : ℕ := eval% bytePrefixes bits512 0 1024
theorem raw512 : primeBits 8192 4194304 sieveRows flagsBase=bits512 := by decide +kernel
theorem tabs512 : tab512=bytePrefixes bits512 0 1024 := by decide +kernel
def leaf512 : CountRange 4194304 4202496 295947 296489 := by
  apply makeRange (bytes:=1024) (mask:=bits512) (tab:=tab512) _ tabs512 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4194304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw512
def bits513 : ℕ := eval% primeBits 8192 4202496 sieveRows flagsBase
def tab513 : ℕ := eval% bytePrefixes bits513 0 1024
theorem raw513 : primeBits 8192 4202496 sieveRows flagsBase=bits513 := by decide +kernel
theorem tabs513 : tab513=bytePrefixes bits513 0 1024 := by decide +kernel
def leaf513 : CountRange 4202496 4210688 296489 297032 := by
  apply makeRange (bytes:=1024) (mask:=bits513) (tab:=tab513) _ tabs513 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4202496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw513
def bits514 : ℕ := eval% primeBits 8192 4210688 sieveRows flagsBase
def tab514 : ℕ := eval% bytePrefixes bits514 0 1024
theorem raw514 : primeBits 8192 4210688 sieveRows flagsBase=bits514 := by decide +kernel
theorem tabs514 : tab514=bytePrefixes bits514 0 1024 := by decide +kernel
def leaf514 : CountRange 4210688 4218880 297032 297561 := by
  apply makeRange (bytes:=1024) (mask:=bits514) (tab:=tab514) _ tabs514 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4210688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw514
def bits515 : ℕ := eval% primeBits 8192 4218880 sieveRows flagsBase
def tab515 : ℕ := eval% bytePrefixes bits515 0 1024
theorem raw515 : primeBits 8192 4218880 sieveRows flagsBase=bits515 := by decide +kernel
theorem tabs515 : tab515=bytePrefixes bits515 0 1024 := by decide +kernel
def leaf515 : CountRange 4218880 4227072 297561 298101 := by
  apply makeRange (bytes:=1024) (mask:=bits515) (tab:=tab515) _ tabs515 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4218880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw515
def bits516 : ℕ := eval% primeBits 8192 4227072 sieveRows flagsBase
def tab516 : ℕ := eval% bytePrefixes bits516 0 1024
theorem raw516 : primeBits 8192 4227072 sieveRows flagsBase=bits516 := by decide +kernel
theorem tabs516 : tab516=bytePrefixes bits516 0 1024 := by decide +kernel
def leaf516 : CountRange 4227072 4235264 298101 298629 := by
  apply makeRange (bytes:=1024) (mask:=bits516) (tab:=tab516) _ tabs516 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4227072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw516
def bits517 : ℕ := eval% primeBits 8192 4235264 sieveRows flagsBase
def tab517 : ℕ := eval% bytePrefixes bits517 0 1024
theorem raw517 : primeBits 8192 4235264 sieveRows flagsBase=bits517 := by decide +kernel
theorem tabs517 : tab517=bytePrefixes bits517 0 1024 := by decide +kernel
def leaf517 : CountRange 4235264 4243456 298629 299161 := by
  apply makeRange (bytes:=1024) (mask:=bits517) (tab:=tab517) _ tabs517 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4235264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw517
def bits518 : ℕ := eval% primeBits 8192 4243456 sieveRows flagsBase
def tab518 : ℕ := eval% bytePrefixes bits518 0 1024
theorem raw518 : primeBits 8192 4243456 sieveRows flagsBase=bits518 := by decide +kernel
theorem tabs518 : tab518=bytePrefixes bits518 0 1024 := by decide +kernel
def leaf518 : CountRange 4243456 4251648 299161 299697 := by
  apply makeRange (bytes:=1024) (mask:=bits518) (tab:=tab518) _ tabs518 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4243456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw518
def bits519 : ℕ := eval% primeBits 8192 4251648 sieveRows flagsBase
def tab519 : ℕ := eval% bytePrefixes bits519 0 1024
theorem raw519 : primeBits 8192 4251648 sieveRows flagsBase=bits519 := by decide +kernel
theorem tabs519 : tab519=bytePrefixes bits519 0 1024 := by decide +kernel
def leaf519 : CountRange 4251648 4259840 299697 300236 := by
  apply makeRange (bytes:=1024) (mask:=bits519) (tab:=tab519) _ tabs519 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4251648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw519
def bits520 : ℕ := eval% primeBits 8192 4259840 sieveRows flagsBase
def tab520 : ℕ := eval% bytePrefixes bits520 0 1024
theorem raw520 : primeBits 8192 4259840 sieveRows flagsBase=bits520 := by decide +kernel
theorem tabs520 : tab520=bytePrefixes bits520 0 1024 := by decide +kernel
def leaf520 : CountRange 4259840 4268032 300236 300762 := by
  apply makeRange (bytes:=1024) (mask:=bits520) (tab:=tab520) _ tabs520 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4259840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw520
def bits521 : ℕ := eval% primeBits 8192 4268032 sieveRows flagsBase
def tab521 : ℕ := eval% bytePrefixes bits521 0 1024
theorem raw521 : primeBits 8192 4268032 sieveRows flagsBase=bits521 := by decide +kernel
theorem tabs521 : tab521=bytePrefixes bits521 0 1024 := by decide +kernel
def leaf521 : CountRange 4268032 4276224 300762 301298 := by
  apply makeRange (bytes:=1024) (mask:=bits521) (tab:=tab521) _ tabs521 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4268032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw521
def bits522 : ℕ := eval% primeBits 8192 4276224 sieveRows flagsBase
def tab522 : ℕ := eval% bytePrefixes bits522 0 1024
theorem raw522 : primeBits 8192 4276224 sieveRows flagsBase=bits522 := by decide +kernel
theorem tabs522 : tab522=bytePrefixes bits522 0 1024 := by decide +kernel
def leaf522 : CountRange 4276224 4284416 301298 301822 := by
  apply makeRange (bytes:=1024) (mask:=bits522) (tab:=tab522) _ tabs522 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4276224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw522
def bits523 : ℕ := eval% primeBits 8192 4284416 sieveRows flagsBase
def tab523 : ℕ := eval% bytePrefixes bits523 0 1024
theorem raw523 : primeBits 8192 4284416 sieveRows flagsBase=bits523 := by decide +kernel
theorem tabs523 : tab523=bytePrefixes bits523 0 1024 := by decide +kernel
def leaf523 : CountRange 4284416 4292608 301822 302351 := by
  apply makeRange (bytes:=1024) (mask:=bits523) (tab:=tab523) _ tabs523 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4284416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw523
def bits524 : ℕ := eval% primeBits 8192 4292608 sieveRows flagsBase
def tab524 : ℕ := eval% bytePrefixes bits524 0 1024
theorem raw524 : primeBits 8192 4292608 sieveRows flagsBase=bits524 := by decide +kernel
theorem tabs524 : tab524=bytePrefixes bits524 0 1024 := by decide +kernel
def leaf524 : CountRange 4292608 4300800 302351 302880 := by
  apply makeRange (bytes:=1024) (mask:=bits524) (tab:=tab524) _ tabs524 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4292608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw524
def bits525 : ℕ := eval% primeBits 8192 4300800 sieveRows flagsBase
def tab525 : ℕ := eval% bytePrefixes bits525 0 1024
theorem raw525 : primeBits 8192 4300800 sieveRows flagsBase=bits525 := by decide +kernel
theorem tabs525 : tab525=bytePrefixes bits525 0 1024 := by decide +kernel
def leaf525 : CountRange 4300800 4308992 302880 303421 := by
  apply makeRange (bytes:=1024) (mask:=bits525) (tab:=tab525) _ tabs525 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4300800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw525
def bits526 : ℕ := eval% primeBits 8192 4308992 sieveRows flagsBase
def tab526 : ℕ := eval% bytePrefixes bits526 0 1024
theorem raw526 : primeBits 8192 4308992 sieveRows flagsBase=bits526 := by decide +kernel
theorem tabs526 : tab526=bytePrefixes bits526 0 1024 := by decide +kernel
def leaf526 : CountRange 4308992 4317184 303421 303951 := by
  apply makeRange (bytes:=1024) (mask:=bits526) (tab:=tab526) _ tabs526 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4308992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw526
def bits527 : ℕ := eval% primeBits 8192 4317184 sieveRows flagsBase
def tab527 : ℕ := eval% bytePrefixes bits527 0 1024
theorem raw527 : primeBits 8192 4317184 sieveRows flagsBase=bits527 := by decide +kernel
theorem tabs527 : tab527=bytePrefixes bits527 0 1024 := by decide +kernel
def leaf527 : CountRange 4317184 4325376 303951 304473 := by
  apply makeRange (bytes:=1024) (mask:=bits527) (tab:=tab527) _ tabs527 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4317184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw527
def bits528 : ℕ := eval% primeBits 8192 4325376 sieveRows flagsBase
def tab528 : ℕ := eval% bytePrefixes bits528 0 1024
theorem raw528 : primeBits 8192 4325376 sieveRows flagsBase=bits528 := by decide +kernel
theorem tabs528 : tab528=bytePrefixes bits528 0 1024 := by decide +kernel
def leaf528 : CountRange 4325376 4333568 304473 305026 := by
  apply makeRange (bytes:=1024) (mask:=bits528) (tab:=tab528) _ tabs528 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4325376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw528
def bits529 : ℕ := eval% primeBits 8192 4333568 sieveRows flagsBase
def tab529 : ℕ := eval% bytePrefixes bits529 0 1024
theorem raw529 : primeBits 8192 4333568 sieveRows flagsBase=bits529 := by decide +kernel
theorem tabs529 : tab529=bytePrefixes bits529 0 1024 := by decide +kernel
def leaf529 : CountRange 4333568 4341760 305026 305562 := by
  apply makeRange (bytes:=1024) (mask:=bits529) (tab:=tab529) _ tabs529 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4333568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw529
def bits530 : ℕ := eval% primeBits 8192 4341760 sieveRows flagsBase
def tab530 : ℕ := eval% bytePrefixes bits530 0 1024
theorem raw530 : primeBits 8192 4341760 sieveRows flagsBase=bits530 := by decide +kernel
theorem tabs530 : tab530=bytePrefixes bits530 0 1024 := by decide +kernel
def leaf530 : CountRange 4341760 4349952 305562 306082 := by
  apply makeRange (bytes:=1024) (mask:=bits530) (tab:=tab530) _ tabs530 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4341760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw530
def bits531 : ℕ := eval% primeBits 8192 4349952 sieveRows flagsBase
def tab531 : ℕ := eval% bytePrefixes bits531 0 1024
theorem raw531 : primeBits 8192 4349952 sieveRows flagsBase=bits531 := by decide +kernel
theorem tabs531 : tab531=bytePrefixes bits531 0 1024 := by decide +kernel
def leaf531 : CountRange 4349952 4358144 306082 306607 := by
  apply makeRange (bytes:=1024) (mask:=bits531) (tab:=tab531) _ tabs531 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4349952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw531
def bits532 : ℕ := eval% primeBits 8192 4358144 sieveRows flagsBase
def tab532 : ℕ := eval% bytePrefixes bits532 0 1024
theorem raw532 : primeBits 8192 4358144 sieveRows flagsBase=bits532 := by decide +kernel
theorem tabs532 : tab532=bytePrefixes bits532 0 1024 := by decide +kernel
def leaf532 : CountRange 4358144 4366336 306607 307134 := by
  apply makeRange (bytes:=1024) (mask:=bits532) (tab:=tab532) _ tabs532 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4358144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw532
def bits533 : ℕ := eval% primeBits 8192 4366336 sieveRows flagsBase
def tab533 : ℕ := eval% bytePrefixes bits533 0 1024
theorem raw533 : primeBits 8192 4366336 sieveRows flagsBase=bits533 := by decide +kernel
theorem tabs533 : tab533=bytePrefixes bits533 0 1024 := by decide +kernel
def leaf533 : CountRange 4366336 4374528 307134 307697 := by
  apply makeRange (bytes:=1024) (mask:=bits533) (tab:=tab533) _ tabs533 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4366336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw533
def bits534 : ℕ := eval% primeBits 8192 4374528 sieveRows flagsBase
def tab534 : ℕ := eval% bytePrefixes bits534 0 1024
theorem raw534 : primeBits 8192 4374528 sieveRows flagsBase=bits534 := by decide +kernel
theorem tabs534 : tab534=bytePrefixes bits534 0 1024 := by decide +kernel
def leaf534 : CountRange 4374528 4382720 307697 308226 := by
  apply makeRange (bytes:=1024) (mask:=bits534) (tab:=tab534) _ tabs534 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4374528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw534
def bits535 : ℕ := eval% primeBits 8192 4382720 sieveRows flagsBase
def tab535 : ℕ := eval% bytePrefixes bits535 0 1024
theorem raw535 : primeBits 8192 4382720 sieveRows flagsBase=bits535 := by decide +kernel
theorem tabs535 : tab535=bytePrefixes bits535 0 1024 := by decide +kernel
def leaf535 : CountRange 4382720 4390912 308226 308758 := by
  apply makeRange (bytes:=1024) (mask:=bits535) (tab:=tab535) _ tabs535 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4382720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw535
def bits536 : ℕ := eval% primeBits 8192 4390912 sieveRows flagsBase
def tab536 : ℕ := eval% bytePrefixes bits536 0 1024
theorem raw536 : primeBits 8192 4390912 sieveRows flagsBase=bits536 := by decide +kernel
theorem tabs536 : tab536=bytePrefixes bits536 0 1024 := by decide +kernel
def leaf536 : CountRange 4390912 4399104 308758 309275 := by
  apply makeRange (bytes:=1024) (mask:=bits536) (tab:=tab536) _ tabs536 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4390912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw536
def bits537 : ℕ := eval% primeBits 8192 4399104 sieveRows flagsBase
def tab537 : ℕ := eval% bytePrefixes bits537 0 1024
theorem raw537 : primeBits 8192 4399104 sieveRows flagsBase=bits537 := by decide +kernel
theorem tabs537 : tab537=bytePrefixes bits537 0 1024 := by decide +kernel
def leaf537 : CountRange 4399104 4407296 309275 309807 := by
  apply makeRange (bytes:=1024) (mask:=bits537) (tab:=tab537) _ tabs537 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4399104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw537
def bits538 : ℕ := eval% primeBits 8192 4407296 sieveRows flagsBase
def tab538 : ℕ := eval% bytePrefixes bits538 0 1024
theorem raw538 : primeBits 8192 4407296 sieveRows flagsBase=bits538 := by decide +kernel
theorem tabs538 : tab538=bytePrefixes bits538 0 1024 := by decide +kernel
def leaf538 : CountRange 4407296 4415488 309807 310348 := by
  apply makeRange (bytes:=1024) (mask:=bits538) (tab:=tab538) _ tabs538 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4407296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw538
def bits539 : ℕ := eval% primeBits 8192 4415488 sieveRows flagsBase
def tab539 : ℕ := eval% bytePrefixes bits539 0 1024
theorem raw539 : primeBits 8192 4415488 sieveRows flagsBase=bits539 := by decide +kernel
theorem tabs539 : tab539=bytePrefixes bits539 0 1024 := by decide +kernel
def leaf539 : CountRange 4415488 4423680 310348 310902 := by
  apply makeRange (bytes:=1024) (mask:=bits539) (tab:=tab539) _ tabs539 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4415488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw539
def bits540 : ℕ := eval% primeBits 8192 4423680 sieveRows flagsBase
def tab540 : ℕ := eval% bytePrefixes bits540 0 1024
theorem raw540 : primeBits 8192 4423680 sieveRows flagsBase=bits540 := by decide +kernel
theorem tabs540 : tab540=bytePrefixes bits540 0 1024 := by decide +kernel
def leaf540 : CountRange 4423680 4431872 310902 311459 := by
  apply makeRange (bytes:=1024) (mask:=bits540) (tab:=tab540) _ tabs540 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4423680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw540
def bits541 : ℕ := eval% primeBits 8192 4431872 sieveRows flagsBase
def tab541 : ℕ := eval% bytePrefixes bits541 0 1024
theorem raw541 : primeBits 8192 4431872 sieveRows flagsBase=bits541 := by decide +kernel
theorem tabs541 : tab541=bytePrefixes bits541 0 1024 := by decide +kernel
def leaf541 : CountRange 4431872 4440064 311459 312001 := by
  apply makeRange (bytes:=1024) (mask:=bits541) (tab:=tab541) _ tabs541 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4431872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw541
def bits542 : ℕ := eval% primeBits 8192 4440064 sieveRows flagsBase
def tab542 : ℕ := eval% bytePrefixes bits542 0 1024
theorem raw542 : primeBits 8192 4440064 sieveRows flagsBase=bits542 := by decide +kernel
theorem tabs542 : tab542=bytePrefixes bits542 0 1024 := by decide +kernel
def leaf542 : CountRange 4440064 4448256 312001 312549 := by
  apply makeRange (bytes:=1024) (mask:=bits542) (tab:=tab542) _ tabs542 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4440064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw542
def bits543 : ℕ := eval% primeBits 8192 4448256 sieveRows flagsBase
def tab543 : ℕ := eval% bytePrefixes bits543 0 1024
theorem raw543 : primeBits 8192 4448256 sieveRows flagsBase=bits543 := by decide +kernel
theorem tabs543 : tab543=bytePrefixes bits543 0 1024 := by decide +kernel
def leaf543 : CountRange 4448256 4456448 312549 313085 := by
  apply makeRange (bytes:=1024) (mask:=bits543) (tab:=tab543) _ tabs543 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4448256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw543
def group16 : CountRange 4194304 4456448 295947 313085 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf512 leaf513) (joinRange leaf514 leaf515)) (joinRange (joinRange leaf516 leaf517) (joinRange leaf518 leaf519))) (joinRange (joinRange (joinRange leaf520 leaf521) (joinRange leaf522 leaf523)) (joinRange (joinRange leaf524 leaf525) (joinRange leaf526 leaf527)))) (joinRange (joinRange (joinRange (joinRange leaf528 leaf529) (joinRange leaf530 leaf531)) (joinRange (joinRange leaf532 leaf533) (joinRange leaf534 leaf535))) (joinRange (joinRange (joinRange leaf536 leaf537) (joinRange leaf538 leaf539)) (joinRange (joinRange leaf540 leaf541) (joinRange leaf542 leaf543)))))
end FiroozCount.R11
