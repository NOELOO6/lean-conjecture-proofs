import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits416 : ℕ := eval% primeBits 8192 3407872 sieveRows flagsBase
def tab416 : ℕ := eval% bytePrefixes bits416 0 1024
theorem raw416 : primeBits 8192 3407872 sieveRows flagsBase=bits416 := by decide +kernel
theorem tabs416 : tab416=bytePrefixes bits416 0 1024 := by decide +kernel
def leaf416 : CountRange 3407872 3416064 244069 244630 := by
  apply makeRange (bytes:=1024) (mask:=bits416) (tab:=tab416) _ tabs416 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3407872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw416
def bits417 : ℕ := eval% primeBits 8192 3416064 sieveRows flagsBase
def tab417 : ℕ := eval% bytePrefixes bits417 0 1024
theorem raw417 : primeBits 8192 3416064 sieveRows flagsBase=bits417 := by decide +kernel
theorem tabs417 : tab417=bytePrefixes bits417 0 1024 := by decide +kernel
def leaf417 : CountRange 3416064 3424256 244630 245167 := by
  apply makeRange (bytes:=1024) (mask:=bits417) (tab:=tab417) _ tabs417 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3416064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw417
def bits418 : ℕ := eval% primeBits 8192 3424256 sieveRows flagsBase
def tab418 : ℕ := eval% bytePrefixes bits418 0 1024
theorem raw418 : primeBits 8192 3424256 sieveRows flagsBase=bits418 := by decide +kernel
theorem tabs418 : tab418=bytePrefixes bits418 0 1024 := by decide +kernel
def leaf418 : CountRange 3424256 3432448 245167 245718 := by
  apply makeRange (bytes:=1024) (mask:=bits418) (tab:=tab418) _ tabs418 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3424256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw418
def bits419 : ℕ := eval% primeBits 8192 3432448 sieveRows flagsBase
def tab419 : ℕ := eval% bytePrefixes bits419 0 1024
theorem raw419 : primeBits 8192 3432448 sieveRows flagsBase=bits419 := by decide +kernel
theorem tabs419 : tab419=bytePrefixes bits419 0 1024 := by decide +kernel
def leaf419 : CountRange 3432448 3440640 245718 246282 := by
  apply makeRange (bytes:=1024) (mask:=bits419) (tab:=tab419) _ tabs419 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3432448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw419
def bits420 : ℕ := eval% primeBits 8192 3440640 sieveRows flagsBase
def tab420 : ℕ := eval% bytePrefixes bits420 0 1024
theorem raw420 : primeBits 8192 3440640 sieveRows flagsBase=bits420 := by decide +kernel
theorem tabs420 : tab420=bytePrefixes bits420 0 1024 := by decide +kernel
def leaf420 : CountRange 3440640 3448832 246282 246827 := by
  apply makeRange (bytes:=1024) (mask:=bits420) (tab:=tab420) _ tabs420 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3440640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw420
def bits421 : ℕ := eval% primeBits 8192 3448832 sieveRows flagsBase
def tab421 : ℕ := eval% bytePrefixes bits421 0 1024
theorem raw421 : primeBits 8192 3448832 sieveRows flagsBase=bits421 := by decide +kernel
theorem tabs421 : tab421=bytePrefixes bits421 0 1024 := by decide +kernel
def leaf421 : CountRange 3448832 3457024 246827 247365 := by
  apply makeRange (bytes:=1024) (mask:=bits421) (tab:=tab421) _ tabs421 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3448832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw421
def bits422 : ℕ := eval% primeBits 8192 3457024 sieveRows flagsBase
def tab422 : ℕ := eval% bytePrefixes bits422 0 1024
theorem raw422 : primeBits 8192 3457024 sieveRows flagsBase=bits422 := by decide +kernel
theorem tabs422 : tab422=bytePrefixes bits422 0 1024 := by decide +kernel
def leaf422 : CountRange 3457024 3465216 247365 247887 := by
  apply makeRange (bytes:=1024) (mask:=bits422) (tab:=tab422) _ tabs422 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3457024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw422
def bits423 : ℕ := eval% primeBits 8192 3465216 sieveRows flagsBase
def tab423 : ℕ := eval% bytePrefixes bits423 0 1024
theorem raw423 : primeBits 8192 3465216 sieveRows flagsBase=bits423 := by decide +kernel
theorem tabs423 : tab423=bytePrefixes bits423 0 1024 := by decide +kernel
def leaf423 : CountRange 3465216 3473408 247887 248429 := by
  apply makeRange (bytes:=1024) (mask:=bits423) (tab:=tab423) _ tabs423 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3465216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw423
def bits424 : ℕ := eval% primeBits 8192 3473408 sieveRows flagsBase
def tab424 : ℕ := eval% bytePrefixes bits424 0 1024
theorem raw424 : primeBits 8192 3473408 sieveRows flagsBase=bits424 := by decide +kernel
theorem tabs424 : tab424=bytePrefixes bits424 0 1024 := by decide +kernel
def leaf424 : CountRange 3473408 3481600 248429 248956 := by
  apply makeRange (bytes:=1024) (mask:=bits424) (tab:=tab424) _ tabs424 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3473408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw424
def bits425 : ℕ := eval% primeBits 8192 3481600 sieveRows flagsBase
def tab425 : ℕ := eval% bytePrefixes bits425 0 1024
theorem raw425 : primeBits 8192 3481600 sieveRows flagsBase=bits425 := by decide +kernel
theorem tabs425 : tab425=bytePrefixes bits425 0 1024 := by decide +kernel
def leaf425 : CountRange 3481600 3489792 248956 249467 := by
  apply makeRange (bytes:=1024) (mask:=bits425) (tab:=tab425) _ tabs425 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3481600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw425
def bits426 : ℕ := eval% primeBits 8192 3489792 sieveRows flagsBase
def tab426 : ℕ := eval% bytePrefixes bits426 0 1024
theorem raw426 : primeBits 8192 3489792 sieveRows flagsBase=bits426 := by decide +kernel
theorem tabs426 : tab426=bytePrefixes bits426 0 1024 := by decide +kernel
def leaf426 : CountRange 3489792 3497984 249467 250007 := by
  apply makeRange (bytes:=1024) (mask:=bits426) (tab:=tab426) _ tabs426 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3489792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw426
def bits427 : ℕ := eval% primeBits 8192 3497984 sieveRows flagsBase
def tab427 : ℕ := eval% bytePrefixes bits427 0 1024
theorem raw427 : primeBits 8192 3497984 sieveRows flagsBase=bits427 := by decide +kernel
theorem tabs427 : tab427=bytePrefixes bits427 0 1024 := by decide +kernel
def leaf427 : CountRange 3497984 3506176 250007 250562 := by
  apply makeRange (bytes:=1024) (mask:=bits427) (tab:=tab427) _ tabs427 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3497984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw427
def bits428 : ℕ := eval% primeBits 8192 3506176 sieveRows flagsBase
def tab428 : ℕ := eval% bytePrefixes bits428 0 1024
theorem raw428 : primeBits 8192 3506176 sieveRows flagsBase=bits428 := by decide +kernel
theorem tabs428 : tab428=bytePrefixes bits428 0 1024 := by decide +kernel
def leaf428 : CountRange 3506176 3514368 250562 251099 := by
  apply makeRange (bytes:=1024) (mask:=bits428) (tab:=tab428) _ tabs428 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3506176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw428
def bits429 : ℕ := eval% primeBits 8192 3514368 sieveRows flagsBase
def tab429 : ℕ := eval% bytePrefixes bits429 0 1024
theorem raw429 : primeBits 8192 3514368 sieveRows flagsBase=bits429 := by decide +kernel
theorem tabs429 : tab429=bytePrefixes bits429 0 1024 := by decide +kernel
def leaf429 : CountRange 3514368 3522560 251099 251628 := by
  apply makeRange (bytes:=1024) (mask:=bits429) (tab:=tab429) _ tabs429 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3514368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw429
def bits430 : ℕ := eval% primeBits 8192 3522560 sieveRows flagsBase
def tab430 : ℕ := eval% bytePrefixes bits430 0 1024
theorem raw430 : primeBits 8192 3522560 sieveRows flagsBase=bits430 := by decide +kernel
theorem tabs430 : tab430=bytePrefixes bits430 0 1024 := by decide +kernel
def leaf430 : CountRange 3522560 3530752 251628 252144 := by
  apply makeRange (bytes:=1024) (mask:=bits430) (tab:=tab430) _ tabs430 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3522560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw430
def bits431 : ℕ := eval% primeBits 8192 3530752 sieveRows flagsBase
def tab431 : ℕ := eval% bytePrefixes bits431 0 1024
theorem raw431 : primeBits 8192 3530752 sieveRows flagsBase=bits431 := by decide +kernel
theorem tabs431 : tab431=bytePrefixes bits431 0 1024 := by decide +kernel
def leaf431 : CountRange 3530752 3538944 252144 252687 := by
  apply makeRange (bytes:=1024) (mask:=bits431) (tab:=tab431) _ tabs431 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3530752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw431
def bits432 : ℕ := eval% primeBits 8192 3538944 sieveRows flagsBase
def tab432 : ℕ := eval% bytePrefixes bits432 0 1024
theorem raw432 : primeBits 8192 3538944 sieveRows flagsBase=bits432 := by decide +kernel
theorem tabs432 : tab432=bytePrefixes bits432 0 1024 := by decide +kernel
def leaf432 : CountRange 3538944 3547136 252687 253226 := by
  apply makeRange (bytes:=1024) (mask:=bits432) (tab:=tab432) _ tabs432 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3538944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw432
def bits433 : ℕ := eval% primeBits 8192 3547136 sieveRows flagsBase
def tab433 : ℕ := eval% bytePrefixes bits433 0 1024
theorem raw433 : primeBits 8192 3547136 sieveRows flagsBase=bits433 := by decide +kernel
theorem tabs433 : tab433=bytePrefixes bits433 0 1024 := by decide +kernel
def leaf433 : CountRange 3547136 3555328 253226 253764 := by
  apply makeRange (bytes:=1024) (mask:=bits433) (tab:=tab433) _ tabs433 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3547136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw433
def bits434 : ℕ := eval% primeBits 8192 3555328 sieveRows flagsBase
def tab434 : ℕ := eval% bytePrefixes bits434 0 1024
theorem raw434 : primeBits 8192 3555328 sieveRows flagsBase=bits434 := by decide +kernel
theorem tabs434 : tab434=bytePrefixes bits434 0 1024 := by decide +kernel
def leaf434 : CountRange 3555328 3563520 253764 254309 := by
  apply makeRange (bytes:=1024) (mask:=bits434) (tab:=tab434) _ tabs434 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3555328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw434
def bits435 : ℕ := eval% primeBits 8192 3563520 sieveRows flagsBase
def tab435 : ℕ := eval% bytePrefixes bits435 0 1024
theorem raw435 : primeBits 8192 3563520 sieveRows flagsBase=bits435 := by decide +kernel
theorem tabs435 : tab435=bytePrefixes bits435 0 1024 := by decide +kernel
def leaf435 : CountRange 3563520 3571712 254309 254867 := by
  apply makeRange (bytes:=1024) (mask:=bits435) (tab:=tab435) _ tabs435 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3563520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw435
def bits436 : ℕ := eval% primeBits 8192 3571712 sieveRows flagsBase
def tab436 : ℕ := eval% bytePrefixes bits436 0 1024
theorem raw436 : primeBits 8192 3571712 sieveRows flagsBase=bits436 := by decide +kernel
theorem tabs436 : tab436=bytePrefixes bits436 0 1024 := by decide +kernel
def leaf436 : CountRange 3571712 3579904 254867 255387 := by
  apply makeRange (bytes:=1024) (mask:=bits436) (tab:=tab436) _ tabs436 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3571712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw436
def bits437 : ℕ := eval% primeBits 8192 3579904 sieveRows flagsBase
def tab437 : ℕ := eval% bytePrefixes bits437 0 1024
theorem raw437 : primeBits 8192 3579904 sieveRows flagsBase=bits437 := by decide +kernel
theorem tabs437 : tab437=bytePrefixes bits437 0 1024 := by decide +kernel
def leaf437 : CountRange 3579904 3588096 255387 255943 := by
  apply makeRange (bytes:=1024) (mask:=bits437) (tab:=tab437) _ tabs437 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3579904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw437
def bits438 : ℕ := eval% primeBits 8192 3588096 sieveRows flagsBase
def tab438 : ℕ := eval% bytePrefixes bits438 0 1024
theorem raw438 : primeBits 8192 3588096 sieveRows flagsBase=bits438 := by decide +kernel
theorem tabs438 : tab438=bytePrefixes bits438 0 1024 := by decide +kernel
def leaf438 : CountRange 3588096 3596288 255943 256473 := by
  apply makeRange (bytes:=1024) (mask:=bits438) (tab:=tab438) _ tabs438 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3588096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw438
def bits439 : ℕ := eval% primeBits 8192 3596288 sieveRows flagsBase
def tab439 : ℕ := eval% bytePrefixes bits439 0 1024
theorem raw439 : primeBits 8192 3596288 sieveRows flagsBase=bits439 := by decide +kernel
theorem tabs439 : tab439=bytePrefixes bits439 0 1024 := by decide +kernel
def leaf439 : CountRange 3596288 3604480 256473 257024 := by
  apply makeRange (bytes:=1024) (mask:=bits439) (tab:=tab439) _ tabs439 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3596288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw439
def bits440 : ℕ := eval% primeBits 8192 3604480 sieveRows flagsBase
def tab440 : ℕ := eval% bytePrefixes bits440 0 1024
theorem raw440 : primeBits 8192 3604480 sieveRows flagsBase=bits440 := by decide +kernel
theorem tabs440 : tab440=bytePrefixes bits440 0 1024 := by decide +kernel
def leaf440 : CountRange 3604480 3612672 257024 257597 := by
  apply makeRange (bytes:=1024) (mask:=bits440) (tab:=tab440) _ tabs440 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3604480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw440
def bits441 : ℕ := eval% primeBits 8192 3612672 sieveRows flagsBase
def tab441 : ℕ := eval% bytePrefixes bits441 0 1024
theorem raw441 : primeBits 8192 3612672 sieveRows flagsBase=bits441 := by decide +kernel
theorem tabs441 : tab441=bytePrefixes bits441 0 1024 := by decide +kernel
def leaf441 : CountRange 3612672 3620864 257597 258142 := by
  apply makeRange (bytes:=1024) (mask:=bits441) (tab:=tab441) _ tabs441 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3612672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw441
def bits442 : ℕ := eval% primeBits 8192 3620864 sieveRows flagsBase
def tab442 : ℕ := eval% bytePrefixes bits442 0 1024
theorem raw442 : primeBits 8192 3620864 sieveRows flagsBase=bits442 := by decide +kernel
theorem tabs442 : tab442=bytePrefixes bits442 0 1024 := by decide +kernel
def leaf442 : CountRange 3620864 3629056 258142 258708 := by
  apply makeRange (bytes:=1024) (mask:=bits442) (tab:=tab442) _ tabs442 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3620864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw442
def bits443 : ℕ := eval% primeBits 8192 3629056 sieveRows flagsBase
def tab443 : ℕ := eval% bytePrefixes bits443 0 1024
theorem raw443 : primeBits 8192 3629056 sieveRows flagsBase=bits443 := by decide +kernel
theorem tabs443 : tab443=bytePrefixes bits443 0 1024 := by decide +kernel
def leaf443 : CountRange 3629056 3637248 258708 259244 := by
  apply makeRange (bytes:=1024) (mask:=bits443) (tab:=tab443) _ tabs443 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3629056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw443
def bits444 : ℕ := eval% primeBits 8192 3637248 sieveRows flagsBase
def tab444 : ℕ := eval% bytePrefixes bits444 0 1024
theorem raw444 : primeBits 8192 3637248 sieveRows flagsBase=bits444 := by decide +kernel
theorem tabs444 : tab444=bytePrefixes bits444 0 1024 := by decide +kernel
def leaf444 : CountRange 3637248 3645440 259244 259776 := by
  apply makeRange (bytes:=1024) (mask:=bits444) (tab:=tab444) _ tabs444 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3637248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw444
def bits445 : ℕ := eval% primeBits 8192 3645440 sieveRows flagsBase
def tab445 : ℕ := eval% bytePrefixes bits445 0 1024
theorem raw445 : primeBits 8192 3645440 sieveRows flagsBase=bits445 := by decide +kernel
theorem tabs445 : tab445=bytePrefixes bits445 0 1024 := by decide +kernel
def leaf445 : CountRange 3645440 3653632 259776 260285 := by
  apply makeRange (bytes:=1024) (mask:=bits445) (tab:=tab445) _ tabs445 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3645440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw445
def bits446 : ℕ := eval% primeBits 8192 3653632 sieveRows flagsBase
def tab446 : ℕ := eval% bytePrefixes bits446 0 1024
theorem raw446 : primeBits 8192 3653632 sieveRows flagsBase=bits446 := by decide +kernel
theorem tabs446 : tab446=bytePrefixes bits446 0 1024 := by decide +kernel
def leaf446 : CountRange 3653632 3661824 260285 260825 := by
  apply makeRange (bytes:=1024) (mask:=bits446) (tab:=tab446) _ tabs446 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3653632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw446
def bits447 : ℕ := eval% primeBits 8192 3661824 sieveRows flagsBase
def tab447 : ℕ := eval% bytePrefixes bits447 0 1024
theorem raw447 : primeBits 8192 3661824 sieveRows flagsBase=bits447 := by decide +kernel
theorem tabs447 : tab447=bytePrefixes bits447 0 1024 := by decide +kernel
def leaf447 : CountRange 3661824 3670016 260825 261378 := by
  apply makeRange (bytes:=1024) (mask:=bits447) (tab:=tab447) _ tabs447 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=3661824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw447
def group13 : CountRange 3407872 3670016 244069 261378 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf416 leaf417) (joinRange leaf418 leaf419)) (joinRange (joinRange leaf420 leaf421) (joinRange leaf422 leaf423))) (joinRange (joinRange (joinRange leaf424 leaf425) (joinRange leaf426 leaf427)) (joinRange (joinRange leaf428 leaf429) (joinRange leaf430 leaf431)))) (joinRange (joinRange (joinRange (joinRange leaf432 leaf433) (joinRange leaf434 leaf435)) (joinRange (joinRange leaf436 leaf437) (joinRange leaf438 leaf439))) (joinRange (joinRange (joinRange leaf440 leaf441) (joinRange leaf442 leaf443)) (joinRange (joinRange leaf444 leaf445) (joinRange leaf446 leaf447)))))
end FiroozCount.R11
