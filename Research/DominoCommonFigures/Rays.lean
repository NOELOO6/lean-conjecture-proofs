module
public import Triangle
public import Mathlib.Data.Int.GCD
@[expose] public section

namespace DominoCharts
open OMA.S_mo_425311
open Finset

def scale (t : ℤ) (v : Lattice) : Lattice := (t*v.1,t*v.2)

theorem determinant_scale (i j : ℤ) (u v : Lattice) :
    det (scale i u) (scale j v) = i*j*det u v := by
  dsimp [det,scale];ring

/-- All lattice points on a rational line are integer multiples of its primitive vector. -/
theorem generator (u : Lattice) (h : u ≠ 0) :
    ∃ v : Lattice, ∃ g : ℤ, g ≠ 0 ∧ u=scale g v ∧
      ∀ z : Lattice, det u z=0 → ∃ t : ℤ, z=scale t v := by
  let g : ℤ := Int.gcd u.1 u.2
  obtain ⟨a,ha⟩ := Int.gcd_dvd_left u.1 u.2
  obtain ⟨b,hb⟩ := Int.gcd_dvd_right u.1 u.2
  change u.1 = g*a at ha
  change u.2 = g*b at hb
  have gn : g ≠ 0 := by
    intro hz
    apply h
    exact Prod.ext (by simpa [hz] using ha) (by simpa [hz] using hb)
  let A := Int.gcdA u.1 u.2
  let B := Int.gcdB u.1 u.2
  have bez : g = u.1*A + u.2*B := Int.gcd_eq_gcd_ab _ _
  have one : a*A+b*B=1 := by
    apply mul_left_cancel₀ gn
    rw [ha,hb] at bez
    linear_combination -bez
  refine ⟨(a,b),g,gn,Prod.ext ha hb,?_⟩
  intro z hz
  change u.1*z.2-u.2*z.1=0 at hz
  rw [ha,hb] at hz
  have collinear : a*z.2-b*z.1=0 := by
    apply (mul_eq_zero.mp (show g*(a*z.2-b*z.1)=0 by linear_combination hz)).resolve_left gn
  refine ⟨A*z.1+B*z.2,Prod.ext ?_ ?_⟩ <;> dsimp [scale]
  · linear_combination -z.1*one-B*collinear
  · linear_combination -z.2*one+A*collinear

theorem orient {D : Finset Lattice} {a b v : Lattice} (hD : D={a,b})
    (hne : a ≠ b) {t : ℤ} (he : b-a=scale t v) :
    ∃ a' b' : Lattice, ∃ d : ℕ, 0<d ∧ D={a',b'} ∧ b'-a'=scale d v := by
  have ht : t≠0 := by
    rintro rfl
    have e : b-a=(0,0) := by simpa [scale] using he
    exact hne (sub_eq_zero.mp e).symm
  by_cases hp : 0<t
  · refine ⟨a,b,t.toNat,by omega,hD,?_⟩
    simpa [Int.toNat_of_nonneg hp.le] using he
  · refine ⟨b,a,(-t).toNat,by omega,hD.trans (Finset.pair_comm _ _),?_⟩
    rw [Int.toNat_of_nonneg (by omega : 0 ≤ -t), ←neg_sub b a,he]
    apply Prod.ext <;> simp [scale]

theorem independent_aux (u : Lattice) (hu : u≠0) : ∃ v, det u v ≠ 0 := by
  by_cases h : u.1=0
  · refine ⟨(1,0),?_⟩
    have h2 : u.2≠0 := fun e => hu (Prod.ext h e)
    simpa [det] using h2
  · exact ⟨(0,1),by simpa [det] using h⟩

theorem two_rays {n : ℕ} {D : Fin n → Finset Lattice} {u v : Lattice}
    (hu : u≠0) (hv : v≠0) (a b : Fin n → Lattice)
    (hp : ∀ i, D i={a i,b i}) (hne : ∀ i, a i ≠ b i)
    (hr : ∀ i, det u (b i-a i)=0 ∨ det v (b i-a i)=0) :
    TwoDirections D := by
  obtain ⟨U,g,hg,huU,gu⟩ := generator u hu
  obtain ⟨V,k,hk,hvV,gv⟩ := generator v hv
  have U0 : U ≠ 0 := by rintro h;apply hu;rw [huU,h];simp [scale]
  by_cases hdet : det U V=0
  · obtain ⟨W,hUW⟩ := independent_aux U U0
    refine ⟨U,W,hUW,?_⟩
    intro i
    have zU : ∃ t, b i-a i=scale t U := by
      rcases hr i with h | h
      · exact gu _ h
      · obtain ⟨r,hr'⟩ := gv _ h
        apply gu
        rw [huU,hr',determinant_scale,hdet,mul_zero]
    obtain ⟨t,ht⟩ := zU
    obtain ⟨a',b',d,hd,hp',he⟩ := orient (hp i) (hne i) ht
    exact ⟨a',b',d,hd,hp',Or.inl (by simpa [scale,lin] using he)⟩
  · refine ⟨U,V,hdet,?_⟩
    intro i
    rcases hr i with h | h
    · obtain ⟨t,ht⟩ := gu _ h
      obtain ⟨a',b',d,hd,hp',he⟩ := orient (hp i) (hne i) ht
      exact ⟨a',b',d,hd,hp',Or.inl (by simpa [scale,lin] using he)⟩
    · obtain ⟨t,ht⟩ := gv _ h
      obtain ⟨a',b',d,hd,hp',he⟩ := orient (hp i) (hne i) ht
      exact ⟨a',b',d,hd,hp',Or.inr (by simpa [scale,lin] using he)⟩

end DominoCharts
