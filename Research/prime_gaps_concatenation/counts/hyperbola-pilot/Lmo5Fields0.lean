import Lmo5Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def ps11 : List ℕ := eval% fastLevels 10
theorem ps11_ok : ps11=fastLevels 10 := by decide +kernel
def rf11 := lazyRow SparseExample.cache pc 316 11 (fun _=>ps11) 4
theorem rs11 (t : ℕ) : rf11 t=phi t (11-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps11) SparseExample.valid ranks (by decide) ps11_ok ((by decide +kernel : 4=pc 10).trans (ranks _ (by decide))) t
def ps13 : List ℕ := eval% fastLevels 12
theorem ps13_ok : ps13=fastLevels 12 := by decide +kernel
def rf13 := lazyRow SparseExample.cache pc 316 13 (fun _=>ps13) 5
theorem rs13 (t : ℕ) : rf13 t=phi t (13-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps13) SparseExample.valid ranks (by decide) ps13_ok ((by decide +kernel : 5=pc 12).trans (ranks _ (by decide))) t
def ps17 : List ℕ := eval% fastLevels 16
theorem ps17_ok : ps17=fastLevels 16 := by decide +kernel
def rf17 := lazyRow SparseExample.cache pc 316 17 (fun _=>ps17) 6
theorem rs17 (t : ℕ) : rf17 t=phi t (17-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps17) SparseExample.valid ranks (by decide) ps17_ok ((by decide +kernel : 6=pc 16).trans (ranks _ (by decide))) t
def ps19 : List ℕ := fastLevels 18
theorem ps19_ok : ps19=fastLevels 18 := rfl
def rf19 := lazyRow SparseExample.cache pc 316 19 (fun _=>ps19) 7
theorem rs19 (t : ℕ) : rf19 t=phi t (19-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps19) SparseExample.valid ranks (by decide) ps19_ok ((by decide +kernel : 7=pc 18).trans (ranks _ (by decide))) t
def ps23 : List ℕ := fastLevels 22
theorem ps23_ok : ps23=fastLevels 22 := rfl
def rf23 := lazyRow SparseExample.cache pc 316 23 (fun _=>ps23) 8
theorem rs23 (t : ℕ) : rf23 t=phi t (23-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps23) SparseExample.valid ranks (by decide) ps23_ok ((by decide +kernel : 8=pc 22).trans (ranks _ (by decide))) t
end FiroozCount.Lmo5
