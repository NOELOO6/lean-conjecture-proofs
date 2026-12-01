import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits608 : ℕ := eval% primeBits 8192 4980736 sieveRows flagsBase
def tab608 : ℕ := eval% bytePrefixes bits608 0 1024
theorem raw608 : primeBits 8192 4980736 sieveRows flagsBase=bits608 := by decide +kernel
theorem tabs608 : tab608=bytePrefixes bits608 0 1024 := by decide +kernel
def leaf608 : CountRange 4980736 4988928 347259 347797 := by
  apply makeRange (bytes:=1024) (mask:=bits608) (tab:=tab608) _ tabs608 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4980736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw608
def bits609 : ℕ := eval% primeBits 8192 4988928 sieveRows flagsBase
def tab609 : ℕ := eval% bytePrefixes bits609 0 1024
theorem raw609 : primeBits 8192 4988928 sieveRows flagsBase=bits609 := by decide +kernel
theorem tabs609 : tab609=bytePrefixes bits609 0 1024 := by decide +kernel
def leaf609 : CountRange 4988928 4997120 347797 348326 := by
  apply makeRange (bytes:=1024) (mask:=bits609) (tab:=tab609) _ tabs609 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4988928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw609
def bits610 : ℕ := eval% primeBits 8192 4997120 sieveRows flagsBase
def tab610 : ℕ := eval% bytePrefixes bits610 0 1024
theorem raw610 : primeBits 8192 4997120 sieveRows flagsBase=bits610 := by decide +kernel
theorem tabs610 : tab610=bytePrefixes bits610 0 1024 := by decide +kernel
def leaf610 : CountRange 4997120 5005312 348326 348848 := by
  apply makeRange (bytes:=1024) (mask:=bits610) (tab:=tab610) _ tabs610 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4997120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw610
def bits611 : ℕ := eval% primeBits 8192 5005312 sieveRows flagsBase
def tab611 : ℕ := eval% bytePrefixes bits611 0 1024
theorem raw611 : primeBits 8192 5005312 sieveRows flagsBase=bits611 := by decide +kernel
theorem tabs611 : tab611=bytePrefixes bits611 0 1024 := by decide +kernel
def leaf611 : CountRange 5005312 5013504 348848 349373 := by
  apply makeRange (bytes:=1024) (mask:=bits611) (tab:=tab611) _ tabs611 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5005312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw611
def bits612 : ℕ := eval% primeBits 8192 5013504 sieveRows flagsBase
def tab612 : ℕ := eval% bytePrefixes bits612 0 1024
theorem raw612 : primeBits 8192 5013504 sieveRows flagsBase=bits612 := by decide +kernel
theorem tabs612 : tab612=bytePrefixes bits612 0 1024 := by decide +kernel
def leaf612 : CountRange 5013504 5021696 349373 349907 := by
  apply makeRange (bytes:=1024) (mask:=bits612) (tab:=tab612) _ tabs612 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5013504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw612
def bits613 : ℕ := eval% primeBits 8192 5021696 sieveRows flagsBase
def tab613 : ℕ := eval% bytePrefixes bits613 0 1024
theorem raw613 : primeBits 8192 5021696 sieveRows flagsBase=bits613 := by decide +kernel
theorem tabs613 : tab613=bytePrefixes bits613 0 1024 := by decide +kernel
def leaf613 : CountRange 5021696 5029888 349907 350444 := by
  apply makeRange (bytes:=1024) (mask:=bits613) (tab:=tab613) _ tabs613 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5021696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw613
def bits614 : ℕ := eval% primeBits 8192 5029888 sieveRows flagsBase
def tab614 : ℕ := eval% bytePrefixes bits614 0 1024
theorem raw614 : primeBits 8192 5029888 sieveRows flagsBase=bits614 := by decide +kernel
theorem tabs614 : tab614=bytePrefixes bits614 0 1024 := by decide +kernel
def leaf614 : CountRange 5029888 5038080 350444 350962 := by
  apply makeRange (bytes:=1024) (mask:=bits614) (tab:=tab614) _ tabs614 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5029888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw614
def bits615 : ℕ := eval% primeBits 8192 5038080 sieveRows flagsBase
def tab615 : ℕ := eval% bytePrefixes bits615 0 1024
theorem raw615 : primeBits 8192 5038080 sieveRows flagsBase=bits615 := by decide +kernel
theorem tabs615 : tab615=bytePrefixes bits615 0 1024 := by decide +kernel
def leaf615 : CountRange 5038080 5046272 350962 351487 := by
  apply makeRange (bytes:=1024) (mask:=bits615) (tab:=tab615) _ tabs615 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5038080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw615
def bits616 : ℕ := eval% primeBits 8192 5046272 sieveRows flagsBase
def tab616 : ℕ := eval% bytePrefixes bits616 0 1024
theorem raw616 : primeBits 8192 5046272 sieveRows flagsBase=bits616 := by decide +kernel
theorem tabs616 : tab616=bytePrefixes bits616 0 1024 := by decide +kernel
def leaf616 : CountRange 5046272 5054464 351487 352019 := by
  apply makeRange (bytes:=1024) (mask:=bits616) (tab:=tab616) _ tabs616 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5046272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw616
def bits617 : ℕ := eval% primeBits 8192 5054464 sieveRows flagsBase
def tab617 : ℕ := eval% bytePrefixes bits617 0 1024
theorem raw617 : primeBits 8192 5054464 sieveRows flagsBase=bits617 := by decide +kernel
theorem tabs617 : tab617=bytePrefixes bits617 0 1024 := by decide +kernel
def leaf617 : CountRange 5054464 5062656 352019 352552 := by
  apply makeRange (bytes:=1024) (mask:=bits617) (tab:=tab617) _ tabs617 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5054464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw617
def bits618 : ℕ := eval% primeBits 8192 5062656 sieveRows flagsBase
def tab618 : ℕ := eval% bytePrefixes bits618 0 1024
theorem raw618 : primeBits 8192 5062656 sieveRows flagsBase=bits618 := by decide +kernel
theorem tabs618 : tab618=bytePrefixes bits618 0 1024 := by decide +kernel
def leaf618 : CountRange 5062656 5070848 352552 353085 := by
  apply makeRange (bytes:=1024) (mask:=bits618) (tab:=tab618) _ tabs618 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5062656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw618
def bits619 : ℕ := eval% primeBits 8192 5070848 sieveRows flagsBase
def tab619 : ℕ := eval% bytePrefixes bits619 0 1024
theorem raw619 : primeBits 8192 5070848 sieveRows flagsBase=bits619 := by decide +kernel
theorem tabs619 : tab619=bytePrefixes bits619 0 1024 := by decide +kernel
def leaf619 : CountRange 5070848 5079040 353085 353610 := by
  apply makeRange (bytes:=1024) (mask:=bits619) (tab:=tab619) _ tabs619 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5070848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw619
def bits620 : ℕ := eval% primeBits 8192 5079040 sieveRows flagsBase
def tab620 : ℕ := eval% bytePrefixes bits620 0 1024
theorem raw620 : primeBits 8192 5079040 sieveRows flagsBase=bits620 := by decide +kernel
theorem tabs620 : tab620=bytePrefixes bits620 0 1024 := by decide +kernel
def leaf620 : CountRange 5079040 5087232 353610 354150 := by
  apply makeRange (bytes:=1024) (mask:=bits620) (tab:=tab620) _ tabs620 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5079040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw620
def bits621 : ℕ := eval% primeBits 8192 5087232 sieveRows flagsBase
def tab621 : ℕ := eval% bytePrefixes bits621 0 1024
theorem raw621 : primeBits 8192 5087232 sieveRows flagsBase=bits621 := by decide +kernel
theorem tabs621 : tab621=bytePrefixes bits621 0 1024 := by decide +kernel
def leaf621 : CountRange 5087232 5095424 354150 354678 := by
  apply makeRange (bytes:=1024) (mask:=bits621) (tab:=tab621) _ tabs621 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5087232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw621
def bits622 : ℕ := eval% primeBits 8192 5095424 sieveRows flagsBase
def tab622 : ℕ := eval% bytePrefixes bits622 0 1024
theorem raw622 : primeBits 8192 5095424 sieveRows flagsBase=bits622 := by decide +kernel
theorem tabs622 : tab622=bytePrefixes bits622 0 1024 := by decide +kernel
def leaf622 : CountRange 5095424 5103616 354678 355202 := by
  apply makeRange (bytes:=1024) (mask:=bits622) (tab:=tab622) _ tabs622 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5095424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw622
def bits623 : ℕ := eval% primeBits 8192 5103616 sieveRows flagsBase
def tab623 : ℕ := eval% bytePrefixes bits623 0 1024
theorem raw623 : primeBits 8192 5103616 sieveRows flagsBase=bits623 := by decide +kernel
theorem tabs623 : tab623=bytePrefixes bits623 0 1024 := by decide +kernel
def leaf623 : CountRange 5103616 5111808 355202 355720 := by
  apply makeRange (bytes:=1024) (mask:=bits623) (tab:=tab623) _ tabs623 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5103616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw623
def bits624 : ℕ := eval% primeBits 8192 5111808 sieveRows flagsBase
def tab624 : ℕ := eval% bytePrefixes bits624 0 1024
theorem raw624 : primeBits 8192 5111808 sieveRows flagsBase=bits624 := by decide +kernel
theorem tabs624 : tab624=bytePrefixes bits624 0 1024 := by decide +kernel
def leaf624 : CountRange 5111808 5120000 355720 356244 := by
  apply makeRange (bytes:=1024) (mask:=bits624) (tab:=tab624) _ tabs624 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5111808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw624
def bits625 : ℕ := eval% primeBits 8192 5120000 sieveRows flagsBase
def tab625 : ℕ := eval% bytePrefixes bits625 0 1024
theorem raw625 : primeBits 8192 5120000 sieveRows flagsBase=bits625 := by decide +kernel
theorem tabs625 : tab625=bytePrefixes bits625 0 1024 := by decide +kernel
def leaf625 : CountRange 5120000 5128192 356244 356781 := by
  apply makeRange (bytes:=1024) (mask:=bits625) (tab:=tab625) _ tabs625 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5120000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw625
def bits626 : ℕ := eval% primeBits 8192 5128192 sieveRows flagsBase
def tab626 : ℕ := eval% bytePrefixes bits626 0 1024
theorem raw626 : primeBits 8192 5128192 sieveRows flagsBase=bits626 := by decide +kernel
theorem tabs626 : tab626=bytePrefixes bits626 0 1024 := by decide +kernel
def leaf626 : CountRange 5128192 5136384 356781 357324 := by
  apply makeRange (bytes:=1024) (mask:=bits626) (tab:=tab626) _ tabs626 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5128192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw626
def bits627 : ℕ := eval% primeBits 8192 5136384 sieveRows flagsBase
def tab627 : ℕ := eval% bytePrefixes bits627 0 1024
theorem raw627 : primeBits 8192 5136384 sieveRows flagsBase=bits627 := by decide +kernel
theorem tabs627 : tab627=bytePrefixes bits627 0 1024 := by decide +kernel
def leaf627 : CountRange 5136384 5144576 357324 357854 := by
  apply makeRange (bytes:=1024) (mask:=bits627) (tab:=tab627) _ tabs627 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5136384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw627
def bits628 : ℕ := eval% primeBits 8192 5144576 sieveRows flagsBase
def tab628 : ℕ := eval% bytePrefixes bits628 0 1024
theorem raw628 : primeBits 8192 5144576 sieveRows flagsBase=bits628 := by decide +kernel
theorem tabs628 : tab628=bytePrefixes bits628 0 1024 := by decide +kernel
def leaf628 : CountRange 5144576 5152768 357854 358381 := by
  apply makeRange (bytes:=1024) (mask:=bits628) (tab:=tab628) _ tabs628 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5144576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw628
def bits629 : ℕ := eval% primeBits 8192 5152768 sieveRows flagsBase
def tab629 : ℕ := eval% bytePrefixes bits629 0 1024
theorem raw629 : primeBits 8192 5152768 sieveRows flagsBase=bits629 := by decide +kernel
theorem tabs629 : tab629=bytePrefixes bits629 0 1024 := by decide +kernel
def leaf629 : CountRange 5152768 5160960 358381 358907 := by
  apply makeRange (bytes:=1024) (mask:=bits629) (tab:=tab629) _ tabs629 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5152768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw629
def bits630 : ℕ := eval% primeBits 8192 5160960 sieveRows flagsBase
def tab630 : ℕ := eval% bytePrefixes bits630 0 1024
theorem raw630 : primeBits 8192 5160960 sieveRows flagsBase=bits630 := by decide +kernel
theorem tabs630 : tab630=bytePrefixes bits630 0 1024 := by decide +kernel
def leaf630 : CountRange 5160960 5169152 358907 359431 := by
  apply makeRange (bytes:=1024) (mask:=bits630) (tab:=tab630) _ tabs630 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5160960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw630
def bits631 : ℕ := eval% primeBits 8192 5169152 sieveRows flagsBase
def tab631 : ℕ := eval% bytePrefixes bits631 0 1024
theorem raw631 : primeBits 8192 5169152 sieveRows flagsBase=bits631 := by decide +kernel
theorem tabs631 : tab631=bytePrefixes bits631 0 1024 := by decide +kernel
def leaf631 : CountRange 5169152 5177344 359431 359952 := by
  apply makeRange (bytes:=1024) (mask:=bits631) (tab:=tab631) _ tabs631 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5169152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw631
def bits632 : ℕ := eval% primeBits 8192 5177344 sieveRows flagsBase
def tab632 : ℕ := eval% bytePrefixes bits632 0 1024
theorem raw632 : primeBits 8192 5177344 sieveRows flagsBase=bits632 := by decide +kernel
theorem tabs632 : tab632=bytePrefixes bits632 0 1024 := by decide +kernel
def leaf632 : CountRange 5177344 5185536 359952 360475 := by
  apply makeRange (bytes:=1024) (mask:=bits632) (tab:=tab632) _ tabs632 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5177344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw632
def bits633 : ℕ := eval% primeBits 8192 5185536 sieveRows flagsBase
def tab633 : ℕ := eval% bytePrefixes bits633 0 1024
theorem raw633 : primeBits 8192 5185536 sieveRows flagsBase=bits633 := by decide +kernel
theorem tabs633 : tab633=bytePrefixes bits633 0 1024 := by decide +kernel
def leaf633 : CountRange 5185536 5193728 360475 360995 := by
  apply makeRange (bytes:=1024) (mask:=bits633) (tab:=tab633) _ tabs633 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5185536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw633
def bits634 : ℕ := eval% primeBits 8192 5193728 sieveRows flagsBase
def tab634 : ℕ := eval% bytePrefixes bits634 0 1024
theorem raw634 : primeBits 8192 5193728 sieveRows flagsBase=bits634 := by decide +kernel
theorem tabs634 : tab634=bytePrefixes bits634 0 1024 := by decide +kernel
def leaf634 : CountRange 5193728 5201920 360995 361534 := by
  apply makeRange (bytes:=1024) (mask:=bits634) (tab:=tab634) _ tabs634 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5193728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw634
def bits635 : ℕ := eval% primeBits 8192 5201920 sieveRows flagsBase
def tab635 : ℕ := eval% bytePrefixes bits635 0 1024
theorem raw635 : primeBits 8192 5201920 sieveRows flagsBase=bits635 := by decide +kernel
theorem tabs635 : tab635=bytePrefixes bits635 0 1024 := by decide +kernel
def leaf635 : CountRange 5201920 5210112 361534 362075 := by
  apply makeRange (bytes:=1024) (mask:=bits635) (tab:=tab635) _ tabs635 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5201920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw635
def bits636 : ℕ := eval% primeBits 8192 5210112 sieveRows flagsBase
def tab636 : ℕ := eval% bytePrefixes bits636 0 1024
theorem raw636 : primeBits 8192 5210112 sieveRows flagsBase=bits636 := by decide +kernel
theorem tabs636 : tab636=bytePrefixes bits636 0 1024 := by decide +kernel
def leaf636 : CountRange 5210112 5218304 362075 362605 := by
  apply makeRange (bytes:=1024) (mask:=bits636) (tab:=tab636) _ tabs636 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5210112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw636
def bits637 : ℕ := eval% primeBits 8192 5218304 sieveRows flagsBase
def tab637 : ℕ := eval% bytePrefixes bits637 0 1024
theorem raw637 : primeBits 8192 5218304 sieveRows flagsBase=bits637 := by decide +kernel
theorem tabs637 : tab637=bytePrefixes bits637 0 1024 := by decide +kernel
def leaf637 : CountRange 5218304 5226496 362605 363140 := by
  apply makeRange (bytes:=1024) (mask:=bits637) (tab:=tab637) _ tabs637 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5218304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw637
def bits638 : ℕ := eval% primeBits 8192 5226496 sieveRows flagsBase
def tab638 : ℕ := eval% bytePrefixes bits638 0 1024
theorem raw638 : primeBits 8192 5226496 sieveRows flagsBase=bits638 := by decide +kernel
theorem tabs638 : tab638=bytePrefixes bits638 0 1024 := by decide +kernel
def leaf638 : CountRange 5226496 5234688 363140 363670 := by
  apply makeRange (bytes:=1024) (mask:=bits638) (tab:=tab638) _ tabs638 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5226496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw638
def bits639 : ℕ := eval% primeBits 8192 5234688 sieveRows flagsBase
def tab639 : ℕ := eval% bytePrefixes bits639 0 1024
theorem raw639 : primeBits 8192 5234688 sieveRows flagsBase=bits639 := by decide +kernel
theorem tabs639 : tab639=bytePrefixes bits639 0 1024 := by decide +kernel
def leaf639 : CountRange 5234688 5242880 363670 364195 := by
  apply makeRange (bytes:=1024) (mask:=bits639) (tab:=tab639) _ tabs639 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5234688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw639
def group19 : CountRange 4980736 5242880 347259 364195 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf608 leaf609) (joinRange leaf610 leaf611)) (joinRange (joinRange leaf612 leaf613) (joinRange leaf614 leaf615))) (joinRange (joinRange (joinRange leaf616 leaf617) (joinRange leaf618 leaf619)) (joinRange (joinRange leaf620 leaf621) (joinRange leaf622 leaf623)))) (joinRange (joinRange (joinRange (joinRange leaf624 leaf625) (joinRange leaf626 leaf627)) (joinRange (joinRange leaf628 leaf629) (joinRange leaf630 leaf631))) (joinRange (joinRange (joinRange leaf632 leaf633) (joinRange leaf634 leaf635)) (joinRange (joinRange leaf636 leaf637) (joinRange leaf638 leaf639)))))
end FiroozCount.R11
