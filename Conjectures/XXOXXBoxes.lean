module

public import Conjectures.XXOXXAxes

/-! # Finite representatives of the infinite tile set

Each chart index is its cap in {0,1,2} plus a free index, which can
be positive only when the cap is two. This gives a disjoint union of
products of rays, one for every chart, tile kind and pair of caps.
-/

@[expose] public section
namespace Conjectures.XXOXX

def faceOf : Fin 12 → Face := ![.east,.rise2,.rise3,.rise4,.northEast,.north,
  .west,.fall4,.fall3,.fall2,.southWest,.south]

def number (f : Face) : Fin 12 := ⟨f.index,by cases f <;> decide⟩
theorem number_face (i : Fin 12) : number (faceOf i)=i := by fin_cases i <;> decide
theorem face_number (f : Face) : faceOf (number f)=f := by cases f <;> decide

abbrev Key := Option (Fin 12 × Fin 3 × Fin 3)
abbrev Box := Kind × Key

def cap₁ : Key → Fin 3
  | none => 0
  | some (_,a,_) => a

def cap₂ : Key → Fin 3
  | none => 0
  | some (_,_,b) => b

def ray₁ : Key → Ray
  | none => .east
  | some (f,_,_) => (faceOf f).first

def ray₂ : Key → Ray
  | none => .north
  | some (f,_,_) => (faceOf f).second

abbrev Contents (b : Box) := Axis (cap₁ b.2) × Axis (cap₂ b.2)

def clip (n : ℕ) : Fin 3 := ⟨min n 2,by omega⟩
def remainder (n : ℕ) : Axis (clip n) := ⟨n-2,by
  by_cases h : n < 2
  · right; omega
  · left; apply Fin.ext; change min n 2=2; omega⟩

private theorem clip_add (q : Fin 3) (a : Axis q) : min (q.val+a.val) 2=q.val ∧
    q.val+a.val-2=a.val := by
  rcases a.2 with h|h
  · subst q; change min (2+a.val) 2=2 ∧ 2+a.val-2=a.val; omega
  · have := q.isLt; omega

def assemble : (Σ b : Box, Contents b) → Kind × Coord
  | ⟨(t,none),_⟩ => (t,.center)
  | ⟨(t,some (s,q,p)),a,b⟩ => (t,.face (faceOf s) (q.val+a.val) (p.val+b.val))

theorem assemble_inj : Function.Injective assemble := by
  rintro ⟨⟨t,k⟩,a,b⟩ ⟨⟨u,l⟩,c,d⟩ h
  cases k with
  | none =>
    cases l with
    | none =>
      obtain rfl : t=u := congrArg Prod.fst h
      have z (v : Axis (0:Fin 3)) : v.val=0 := v.2.resolve_left (by decide)
      have e₁ : a=c := Subtype.ext ((z a).trans (z c).symm)
      have e₂ : b=d := Subtype.ext ((z b).trans (z d).symm)
      subst c; subst d; rfl
    | some l => cases (congrArg Prod.snd h)
  | some k =>
    obtain ⟨s,p,q⟩ := k
    cases l with
    | none => cases (congrArg Prod.snd h)
    | some l =>
      obtain ⟨s',p',q'⟩ := l
      change (t,Coord.face (faceOf s) (p.val+a.val) (q.val+b.val)) =
        (u,Coord.face (faceOf s') (p'.val+c.val) (q'.val+d.val)) at h
      simp only [Prod.mk.injEq,Coord.face.injEq] at h
      obtain ⟨rfl,hs,hx,hy⟩ := h
      have es : s=s' := (number_face s).symm.trans ((congrArg number hs).trans (number_face s'))
      subst s'
      have ep : p=p' := Fin.ext ((clip_add p a).1.symm.trans ((congrArg (min · 2) hx).trans (clip_add p' c).1))
      have eq : q=q' := Fin.ext ((clip_add q b).1.symm.trans ((congrArg (min · 2) hy).trans (clip_add q' d).1))
      subst p'; subst q'
      have ea : a=c := Subtype.ext (by omega)
      have eb : b=d := Subtype.ext (by omega)
      subst c; subst d; rfl

theorem assemble_surj : Function.Surjective assemble := by
  rintro ⟨t,w⟩
  cases w with
  | center => exact ⟨⟨(t,none),⟨0,Or.inr rfl⟩,⟨0,Or.inr rfl⟩⟩,rfl⟩
  | face f i j =>
    refine ⟨⟨(t,some (number f,clip i,clip j)),remainder i,remainder j⟩,?_⟩
    simp only [assemble,face_number,remainder,clip]
    congr 2 <;> omega

noncomputable def tiles : (Σ b : Box, Contents b) ≃ Vertex :=
  (Equiv.ofBijective assemble ⟨assemble_inj,assemble_surj⟩).trans
    (Equiv.prodCongr (Equiv.refl Kind) coordEquiv)

def lead (o : Base) : Box → ℕ
  | (t,none) => central o t
  | (t,some (s,p,q)) => seed o t (faceOf s) p.val q.val

def weight (o : Base) (b : Box) (z : Contents b) : ℕ :=
  lead o b+(component (ray₁ b.2) z.1+component (ray₂ b.2) z.2)

theorem tile_weight (o : Base) (u : Σ b : Box, Contents b) : label o (tiles u)=weight o u.1 u.2 := by
  rcases u with ⟨⟨t,k⟩,a,b⟩
  cases k with
  | none =>
    have z (v : Axis (0:Fin 3)) : v.val=0 := v.2.resolve_left (by decide)
    change potential o t (decode (point .center))=central o t+(a.val*Ray.east.cost+b.val*Ray.north.cost)
    rw [decode_point,z a,z b]; simp [potential]
  | some k =>
    obtain ⟨s,p,q⟩ := k
    change potential o t (decode (point (.face (faceOf s) (p.val+a.val) (q.val+b.val)))) =
      seed o t (faceOf s) p.val q.val+(a.val*(faceOf s).first.cost+b.val*(faceOf s).second.cost)
    rw [decode_point,potential,(clip_add p a).1,(clip_add q b).1,(clip_add p a).2,(clip_add q b).2,
      Nat.add_assoc]

end Conjectures.XXOXX
