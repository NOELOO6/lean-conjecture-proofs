module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Boundaries
import ConfirmedCensus16133775360To16637091840Bounds86
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem c5510 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16636723200=739875572 :=
  positive_midpoint (a:=16636108800) (b:=16636723200) (c:=16637091840) (lo:=739849575) (mid:=739875572) (hi:=739891358) (u:=25997) (v:=15786) b5504_5510 b5510_5515 (c5504 h0 h1) (c5515 h0 h1) (by decide) (by decide)
theorem c5507 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16636360763=739860252 :=
  positive_midpoint (a:=16636108800) (b:=16636360763) (c:=16636723200) (lo:=739849575) (mid:=739860252) (hi:=739875572) (u:=10677) (v:=15320) b5504_5507 b5507_5510 (c5504 h0 h1) (c5510 h0 h1) (by decide) (by decide)
theorem c5506 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16636354560=739859983 :=
  positive_midpoint (a:=16636108800) (b:=16636354560) (c:=16636360763) (lo:=739849575) (mid:=739859983) (hi:=739860252) (u:=10408) (v:=269) b5504_5506 delta5506 (c5504 h0 h1) (c5507 h0 h1) (by decide) (by decide)
theorem c5505 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16636231680=739854832 :=
  positive_midpoint (a:=16636108800) (b:=16636231680) (c:=16636354560) (lo:=739849575) (mid:=739854832) (hi:=739859983) (u:=5257) (v:=5151) delta5504 delta5505 (c5504 h0 h1) (c5506 h0 h1) (by decide) (by decide)
theorem c5509 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16636600320=739870355 :=
  positive_midpoint (a:=16636360763) (b:=16636600320) (c:=16636723200) (lo:=739860252) (mid:=739870355) (hi:=739875572) (u:=10103) (v:=5217) b5507_5509 delta5509 (c5507 h0 h1) (c5510 h0 h1) (by decide) (by decide)
theorem c5508 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16636477440=739865170 :=
  positive_midpoint (a:=16636360763) (b:=16636477440) (c:=16636600320) (lo:=739860252) (mid:=739865170) (hi:=739870355) (u:=4918) (v:=5185) delta5507 delta5508 (c5507 h0 h1) (c5509 h0 h1) (by decide) (by decide)
theorem c5513 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16636968960=739886092 :=
  positive_midpoint (a:=16636723200) (b:=16636968960) (c:=16637091840) (lo:=739875572) (mid:=739886092) (hi:=739891358) (u:=10520) (v:=5266) b5510_5513 b5513_5515 (c5510 h0 h1) (c5515 h0 h1) (by decide) (by decide)
theorem c5512 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16636846080=739880855 :=
  positive_midpoint (a:=16636723200) (b:=16636846080) (c:=16636968960) (lo:=739875572) (mid:=739880855) (hi:=739886092) (u:=5283) (v:=5237) b5510_5512 delta5512 (c5510 h0 h1) (c5513 h0 h1) (by decide) (by decide)
theorem c5511 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16636748248=739876633 :=
  positive_midpoint (a:=16636723200) (b:=16636748248) (c:=16636846080) (lo:=739875572) (mid:=739876633) (hi:=739880855) (u:=1061) (v:=4222) delta5510 delta5511 (c5510 h0 h1) (c5512 h0 h1) (by decide) (by decide)
theorem c5514 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16637080393=739890849 :=
  positive_midpoint (a:=16636968960) (b:=16637080393) (c:=16637091840) (lo:=739886092) (mid:=739890849) (hi:=739891358) (u:=4757) (v:=509) delta5513 delta5514 (c5513 h0 h1) (c5515 h0 h1) (by decide) (by decide)
theorem rank601093FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16636360762:ℕ).primeCounting=739860252 := c5507 h0 h1
theorem rank601079FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16636748247:ℕ).primeCounting=739876633 := c5511 h0 h1
theorem rank601067FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16637080392:ℕ).primeCounting=739890849 := c5514 h0 h1
end ConfirmedCensus16133775360To16637091840
