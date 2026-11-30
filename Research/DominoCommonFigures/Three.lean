module
public import Rays
@[expose] public section
namespace DominoCharts
open OMA.S_mo_425311
open Finset

private theorem scaled_sum_injective {u v : Lattice} (h : det u v ≠ 0)
    {a b : ℤ} (eq : scale a u + scale b v=0) : a=0 ∧ b=0 := by
  have core : lin u v (a,b)=lin u v (0,0) := by
    change scale a u+ scale b v=_ at eq
    simpa [lin,scale,show (0 : Lattice)=(0,0) from rfl,Prod.mk_add_mk] using eq
  have e := lin_injective h core
  exact ⟨congrArg (fun z : Lattice => z.1) e,congrArg (fun z : Lattice => z.2) e⟩

private def bit (s : Finset (Fin 3)) (i : Fin 3) : ℤ :=
  if i∈s then 1 else 0

private theorem sub_three (v : Fin 3 → Lattice) (s : Finset (Fin 3)) :
    subPoint v s = scale (bit s 0) (v 0)+scale (bit s 1) (v 1)+scale (bit s 2) (v 2) := by
  have h (i : Fin 3) : scale (bit s i) (v i) = if i∈s then v i else 0 := by
    by_cases hi : i∈s <;> simp [bit,hi,scale,show (0 : Lattice)=(0,0) from rfl]
  simp only [h]
  have eq : subPoint v s = ∑ i : Fin 3, if i∈s then v i else 0 := by
    simp [subPoint]
  rw [eq,Fin.sum_univ_three]

private theorem signed_pair {a b z : Lattice}
    (h : b-a=z ∨ b-a= -z) : ∃ a' b', ({a,b} : Finset Lattice)={a',b'} ∧ b'-a'=z := by
  rcases h with h | h
  · exact ⟨a,b,rfl,h⟩
  · exact ⟨b,a,Finset.pair_comm _ _,by rw [←neg_sub b a,h,neg_neg]⟩

private theorem flip_scale {t : ℤ} (ht : t=1 ∨ t= -1) (v : Lattice) :
    v=scale t v ∨ v= -scale t v := by
  rcases ht with rfl | rfl
  · exact Or.inl (by simp [scale])
  · exact Or.inr (by simp [scale])

private theorem three_independent {D : Fin 3 → Finset Lattice} (a b : Fin 3 → Lattice)
    (hp : ∀ i, D i={a i,b i}) (v : Fin 3 → Lattice) (hv : ∀ i, v i=b i-a i)
    (h01 : det (v 0) (v 1) ≠ 0) (h02 : det (v 0) (v 2) ≠ 0)
    (h12 : det (v 1) (v 2) ≠ 0) : Dissociated D ∨ Triangle D := by
  classical
  by_cases hi : Function.Injective (subPoint v)
  · apply Or.inl
    exact ⟨a,b,hp,by simpa only [←hv] using hi⟩
  apply Or.inr
  obtain ⟨s,t,he,hst⟩ := Function.not_injective_iff.mp hi
  let c := fun i => bit s i-bit t i
  have hc (i : Fin 3) : -1≤c i ∧ c i≤1 := by
    dsimp [c,bit]
    split <;> split <;> decide
  have some : ¬ (c 0=0 ∧ c 1=0 ∧ c 2=0) := by
    rintro ⟨h0,h1,h2⟩
    apply hst
    ext i
    have h : c i=0 := by fin_cases i <;> assumption
    by_cases hs : i∈s <;> by_cases ht : i∈t <;> simp_all [c,bit]
  have dep : scale (c 0) (v 0)+scale (c 1) (v 1)+scale (c 2) (v 2)=0 := by
    rw [sub_three,sub_three] at he
    have h1 := congrArg Prod.fst he
    have h2 := congrArg Prod.snd he
    dsimp [scale] at h1 h2
    apply Prod.ext <;> dsimp [scale,c]
    · linear_combination h1
    · linear_combination h2
  have sign0 : c 0=1 ∨ c 0= -1 := by
    by_contra! hn
    have h : c 0=0 := by have := hc 0;omega
    have e := scaled_sum_injective h12 (by simpa [h,scale,show (0 : Lattice)=(0,0) from rfl] using dep :
      scale (c 1) (v 1)+scale (c 2) (v 2)=0)
    exact some ⟨h,e⟩
  have sign1 : c 1=1 ∨ c 1= -1 := by
    by_contra! hn
    have h : c 1=0 := by have := hc 1;omega
    have e := scaled_sum_injective h02 (by simpa [h,scale,show (0 : Lattice)=(0,0) from rfl] using dep :
      scale (c 0) (v 0)+scale (c 2) (v 2)=0)
    exact some ⟨e.1,h,e.2⟩
  have sign2 : c 2=1 ∨ c 2= -1 := by
    by_contra! hn
    have h : c 2=0 := by have := hc 2;omega
    have e := scaled_sum_injective h01 (by simpa [h,scale,show (0 : Lattice)=(0,0) from rfl] using dep :
      scale (c 0) (v 0)+scale (c 1) (v 1)=0)
    exact some ⟨e.1,e.2,h⟩
  let U := scale (c 0) (v 0)
  let V := scale (c 1) (v 1)
  have hU : det U V ≠ 0 := by
    rw [show det U V = c 0*c 1*det (v 0) (v 1) from determinant_scale ..]
    exact mul_ne_zero (mul_ne_zero (by omega) (by omega)) h01
  have final : scale (c 2) (v 2) = -(U+V) := by
    change U+V+scale (c 2) (v 2)=0 at dep
    exact eq_neg_of_add_eq_zero_right dep
  refine ⟨U,V,hU,?_⟩
  intro i
  have flip : v i = lin U V (edgeVector i) ∨ v i= -lin U V (edgeVector i) := by
    fin_cases i
    · simpa [lin,edgeVector,U] using flip_scale sign0 (v 0)
    · simpa [lin,edgeVector,V] using flip_scale sign1 (v 1)
    · have f := flip_scale sign2 (v 2)
      rw [final,neg_neg] at f
      have l : lin U V (edgeVector 2)=U+V := by apply Prod.ext <;> simp [lin,edgeVector]
      change v 2=lin U V (edgeVector 2) ∨ v 2= -lin U V (edgeVector 2)
      rw [l]
      exact f.symm
  rw [hv] at flip
  obtain ⟨a',b',hp',hd⟩ := signed_pair flip
  exact ⟨a',b',i,(hp i).trans hp',hd⟩

/-- An arbitrary triple of lattice dominoes admits a common finite figure. -/
theorem common_three (D : Fin 3 → Finset Lattice) (hD : ∀ i, (D i).card=2) :
    ∃ B : Finset Lattice, B.Nonempty ∧ ∀ i, TilesByTranslation (D i) B := by
  classical
  choose a b hne hp using fun i => Finset.card_eq_two.mp (hD i)
  let v : Fin 3 → Lattice := fun i => b i-a i
  have nz (i) : v i≠0 := fun eq => hne i (sub_eq_zero.mp eq).symm
  have self (i) : det (v i) (v i)=0 := by simp [det,mul_comm]
  by_cases h01 : det (v 0) (v 1)=0
  · apply common_two_directions (two_rays (nz 0) (nz 2) a b hp hne ?_)
    intro i
    change det (v 0) (v i)=0 ∨ det (v 2) (v i)=0
    fin_cases i <;> simp_all
  by_cases h02 : det (v 0) (v 2)=0
  · apply common_two_directions (two_rays (nz 0) (nz 1) a b hp hne ?_)
    intro i
    change det (v 0) (v i)=0 ∨ det (v 1) (v i)=0
    fin_cases i <;> simp_all
  by_cases h12 : det (v 1) (v 2)=0
  · apply common_two_directions (two_rays (nz 0) (nz 1) a b hp hne ?_)
    intro i
    change det (v 0) (v i)=0 ∨ det (v 1) (v i)=0
    fin_cases i <;> simp_all
  rcases three_independent a b hp v (fun _ => rfl) h01 h02 h12 with h | h
  · exact common_dissociated h
  · exact common_triangle h

#print axioms common_three

end DominoCharts
