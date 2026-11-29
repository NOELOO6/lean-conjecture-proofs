module

public import Conjectures.PolycubeExtension
public import Mathlib.Order.Lattice.Nat

/-! # The minimum number of symmetry orbits

A representative set has one representative for each class at its
minimum. The sequence minimizes this number over all connected
n-cell shapes. A seed with a free orbit gives an upper bound along
its residue class. Consequently every sufficiently large minimizer
must itself contain an orbit of size 48.
-/

@[expose] public section
namespace Conjectures.Polycube
open Finset
noncomputable section

def counts (n : ℕ) : Set ℕ := {k | ∃ S R : Finset V,Connected S ∧
  S.card=n ∧ Covers S R ∧ R.card=k}
def minimum (n : ℕ) := sInf (counts n)
def FreeSeed (m : ℕ) := ∃ S : Finset V,Connected S ∧ S.card=m ∧ ∃ x∈S,(orbit S x).card=48

theorem cover_self (S : Finset V) : Covers S S :=
  ⟨subset_rfl,fun x hx => ⟨x,hx,self_equiv S x⟩⟩

theorem seed_tower {m : ℕ} (s : FreeSeed m) (t : ℕ) :
    ∃ S R : Finset V,Connected S ∧ Covers S R ∧ S.card=m+48*t ∧ R.card≤m+t ∧
    ∃ x∈S,(orbit S x).card=48 := by
  induction t with
  | zero =>
    obtain ⟨S,c,h,x,hx,full⟩:=s
    exact ⟨S,S,c,cover_self S,by omega,by omega,x,hx,full⟩
  | succ t ih =>
    obtain ⟨S,R,c,h,ns,nr,x,hx,full⟩:=ih
    obtain ⟨T,U,ct,cu,nt,nu,y,hy,fy⟩:=enlarge c h hx full
    exact ⟨T,U,ct,cu,by omega,by omega,y,hy,fy⟩

theorem minimum_tower {m : ℕ} (s : FreeSeed m) (t : ℕ) :
    (counts (m+48*t)).Nonempty ∧ minimum (m+48*t)≤m+t := by
  obtain ⟨S,R,cs,cr,ns,nr,_⟩:=seed_tower s t
  have e : R.card∈counts (m+48*t) := ⟨S,R,cs,ns,cr,rfl⟩
  exact ⟨⟨_,e⟩,(Nat.sInf_le e).trans nr⟩

theorem minimum_lower {n : ℕ} (h : (counts n).Nonempty) : n≤48*minimum n := by
  obtain ⟨S,R,c,ns,r,nr⟩:=Nat.sInf_mem h
  change R.card=minimum n at nr
  have b:=cover_bound (connected_ne c) r (fun x _ => orbit_bound S x)
  rw [ns,nr] at b;omega

theorem minimum_extend {n : ℕ} (h : (counts n).Nonempty) (cheap : 47*minimum n<n) :
    minimum (n+48)≤minimum n+1 := by
  obtain ⟨S,R,c,ns,r,nr⟩:=Nat.sInf_mem h
  change R.card=minimum n at nr
  have large : ∃ x∈R,(orbit S x).card=48 := by
    by_contra! bad
    have b:=cover_bound (connected_ne c) r (b:=47) (fun x hx => by
      have :=bad x hx;have :=orbit_bound S x;omega)
    rw [ns,nr] at b;omega
  obtain ⟨x,hx,full⟩:=large
  obtain ⟨T,U,ct,cu,nt,nu,_⟩:=enlarge c r (r.1 hx) full
  exact (Nat.sInf_le (show U.card∈counts (n+48) from ⟨T,U,ct,by omega,cu,rfl⟩)).trans (nr ▸ nu)

theorem seed_eventual {m : ℕ} (s : FreeSeed m) : ∃ T,∀ t,T≤t →
    minimum (m+48*(t+1))=minimum (m+48*t)+1 := by
  let f:=fun t => minimum (m+48*t)-t
  let limit:=46*m+1
  have next (t : ℕ) (ht : limit≤t) : f (t+1)≤f t := by
    obtain ⟨h,b⟩:=minimum_tower s t
    have step:=minimum_extend h (by dsimp [limit] at ht;omega)
    dsimp [f]
    rw [show m+48*(t+1)=m+48*t+48 by omega]
    omega
  let values : Set ℕ := {v | ∃ t,limit≤t ∧ f t=v}
  have hv : values.Nonempty := ⟨f limit,limit,le_refl _,rfl⟩
  obtain ⟨T,hT,lowest⟩:=Nat.sInf_mem hv
  have stable (t : ℕ) (ht : T≤t) : f t=sInf values := by
    induction t,ht using Nat.le_induction with
    | base => exact lowest
    | succ t ht ih =>
      have hi:=next t (by omega)
      have lo:=Nat.sInf_le (show f (t+1)∈values from ⟨t+1,by omega,rfl⟩)
      omega
  refine ⟨T,fun t ht => ?_⟩
  have a:=(stable (t+1) (by omega)).trans (stable t ht).symm
  have b:=minimum_lower (minimum_tower s t).1
  have c:=minimum_lower (minimum_tower s (t+1)).1
  dsimp [f] at a
  omega

theorem all_residues (seeds : ∀ r : Fin 48,∃ m,m%48=r.val ∧ FreeSeed m) :
    ∃ N,∀ n,N≤n → minimum (n+48)=minimum n+1 := by
  have localBound (r : Fin 48) : ∃ B,∀ n,B≤n → n%48=r.val → minimum (n+48)=minimum n+1 := by
    obtain ⟨m,modulus,s⟩:=seeds r
    obtain ⟨T,h⟩:=seed_eventual s
    refine ⟨m+48*T,?_⟩
    intro n hn hr
    let t:=(n-m)/48
    have e : m+48*t=n := by dsimp [t];omega
    have g:=h t (by omega)
    rwa [show m+48*(t+1)=n+48 by omega,e] at g
  choose bound hb using localBound
  refine ⟨univ.sup bound,?_⟩
  intro n hn
  let r : Fin 48:=⟨n%48,Nat.mod_lt _ (by decide)⟩
  exact hb r n ((le_sup (f:=bound) (mem_univ r)).trans hn) rfl

end
end Conjectures.Polycube
