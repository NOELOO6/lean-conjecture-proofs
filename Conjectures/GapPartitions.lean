module

public import Conjectures.GradedEnumeration
public import Mathlib.RingTheory.PowerSeries.Expand

/-! # Partitions with gaps of at least two

The parts are listed in increasing order. Each gap, including the gap
from zero to the smallest part, is two plus one free natural number.
Thus a list of fixed length has a unique vector of independent gaps.
-/

@[expose] public section
namespace Conjectures.GapPartitions
open PowerSeries Finset
open scoped PowerSeries
noncomputable section

def gaps : ℕ → List ℕ → Prop
  | _,[] => True
  | s,a::L => s+2≤a ∧ gaps a L

def Dials : ℕ → Type | 0 => Unit | m+1 => ℕ × Dials m

def decode : (m s : ℕ) → Dials m → List ℕ
  | 0,_,_ => []
  | m+1,s,t => (s+2+t.1)::decode m (s+2+t.1) t.2

def mass : (m : ℕ) → Dials m → ℕ
  | 0,_ => 0
  | m+1,t => 2*(m+1)+((m+1)*t.1+mass m t.2)

theorem decoding (m s : ℕ) (t : Dials m) :
    (decode m s t).length=m ∧ gaps s (decode m s t) ∧ (decode m s t).sum=m*s+mass m t := by
  induction m generalizing s with
  | zero => simp [decode,gaps,mass]
  | succ m ih =>
    obtain ⟨hl,hg,hm⟩:=ih (s+2+t.1) t.2
    simp only [decode,List.length_cons,List.sum_cons,hl,gaps,hm,mass]
    exact ⟨trivial,⟨by omega,hg⟩,by ring⟩

theorem decode_inj (m s : ℕ) : Function.Injective (decode m s) := by
  induction m generalizing s with
  | zero => exact fun _ _ _ => Subsingleton.elim (α:=Unit) _ _
  | succ m ih =>
    rintro ⟨a,u⟩ ⟨b,v⟩ h
    obtain ⟨e,f⟩:=List.cons.inj h
    have eq : a=b := by omega
    subst b
    exact Prod.ext rfl (ih _ f)

theorem decode_exists (m s : ℕ) (L : List ℕ) (hl : L.length=m) (hg : gaps s L) :
    ∃ t : Dials m,decode m s t=L := by
  induction L generalizing m s with
  | nil => cases m <;> simp_all [decode,Dials]
  | cons w L ih =>
    cases m with
    | zero => simp at hl
    | succ m =>
      obtain ⟨hw,hL⟩:=hg
      obtain ⟨v,hv⟩:=ih m w (by simpa using hl) hL
      let a:=w-(s+2)
      have h : s+2+a=w := by dsimp [a]; omega
      exact ⟨(a,v),by simp only [decode,h,hv]⟩

theorem mass_length (m : ℕ) (t : Dials m) : m≤mass m t := by
  cases m with
  | zero => omega
  | succ m => simp only [mass]; omega

abbrev Fibre (m n : ℕ) := {x : Dials m // mass m x=n}

instance fibreFinite (m n : ℕ) : Finite (Fibre m n) := by
  induction m generalizing n with
  | zero => exact inferInstanceAs (Finite {u : Unit // _})
  | succ m ih =>
    let encode (a : Fibre (m+1) n) : Σ k : Fin (n+1), Fibre m (n-(2*(m+1)+(m+1)*k.val)) :=
      ⟨⟨a.val.1,by
        have h:=a.2
        change 2*(m+1)+((m+1)*a.val.1+mass m a.val.2)=n at h
        have := Nat.le_mul_of_pos_left a.val.1 (by omega : 0<m+1)
        omega⟩,a.val.2,by have h:=a.2; change 2*(m+1)+((m+1)*a.val.1+mass m a.val.2)=n at h; dsimp; omega⟩
    letI (k : Fin (n+1)) : Finite (Fibre m (n-(2*(m+1)+(m+1)*k.val))) := ih _
    apply Finite.of_injective encode
    rintro ⟨⟨a,u⟩,h⟩ ⟨⟨b,v⟩,g⟩ eq
    have ab : a=b := congrArg (fun t => (Sigma.fst t).val) eq
    subst b
    have uv : u=v := congrArg (fun t => (Sigma.snd t).val) eq
    exact Subtype.ext (Prod.ext rfl uv)

def ray (k : ℕ) : ℤ⟦X⟧ := expand (k+1) (by omega) (invOneSubPow ℤ 1).val

theorem ray_inverse (k : ℕ) : (1-X^(k+1))*ray k=1 := by
  have h:=(invOneSubPow ℤ 1).inv_val
  rw [invOneSubPow_inv_eq_one_sub_pow,pow_one] at h
  have e:=congrArg (expand (k+1) (by omega)) h
  simpa only [map_mul,map_sub,map_one,expand_X,ray] using e

theorem ray_series (k : ℕ) : Graded.series (fun t : ℕ => (k+1)*t)=ray k := by
  ext n
  simp only [Graded.series,coeff_mk,ray,coeff_expand]
  by_cases h : k+1 ∣ n
  · obtain ⟨t,rfl⟩:=h
    rw [if_pos (dvd_mul_right _ _),invOneSubPow_val_succ_eq_mk_add_choose ℤ 0,coeff_mk]
    have sc : Subsingleton {t' : ℕ // (k+1)*t'=(k+1)*t} :=
      ⟨fun a b => Subtype.ext (Nat.eq_of_mul_eq_mul_left (by omega) (a.2.trans b.2.symm))⟩
    have c : Nat.card {t' : ℕ // (k+1)*t'=(k+1)*t}=1 :=
      Nat.card_eq_one_iff_unique.mpr ⟨sc,⟨⟨t,rfl⟩⟩⟩
    simp [c]
  · rw [if_neg h]
    haveI : IsEmpty {t : ℕ // (k+1)*t=n} := ⟨fun a => h ⟨a.val,a.2.symm⟩⟩
    simp

def terms (m : ℕ) : ℤ⟦X⟧ := X^(m*(m+1))*∏ k∈range m,ray k

theorem fixed_length (m : ℕ) : Graded.series (mass m)=terms m := by
  induction m with
  | zero =>
    ext n
    cases n with
    | zero =>
      simp only [Graded.series,coeff_mk,terms,Nat.zero_mul,pow_zero,range_zero,prod_empty,
        one_mul,coeff_zero_one]
      haveI : Unique (Fibre 0 0) := ⟨⟨⟨(),rfl⟩⟩,fun _ => Subtype.ext (Subsingleton.elim (α:=Unit) _ _)⟩
      simp [Nat.card_unique (α:=Fibre 0 0)]
    | succ n =>
      haveI : IsEmpty (Fibre 0 (n+1)) := ⟨fun a => by have e:=a.2; change 0=n+1 at e; omega⟩
      simp only [Graded.series,coeff_mk,terms,Nat.zero_mul,pow_zero,range_zero,prod_empty,one_mul,coeff_one,if_neg (by omega : n+1≠0)]
      change (Nat.card (Fibre 0 (n+1)):ℤ)=0
      simp
  | succ m ih =>
    haveI (n : ℕ) : Finite {t : ℕ // (m+1)*t=n} := Finite.of_injective
      (fun t => (⟨t.val,by have := t.2; have := Nat.le_mul_of_pos_left t.val (by omega : 0<m+1); omega⟩ : Fin (n+1)))
      (fun _ _ h => Subtype.ext (congrArg Fin.val h))
    change Graded.series (fun p : ℕ × Dials m => 2*(m+1)+((m+1)*p.1+mass m p.2))=_
    rw [Graded.shift_series,Graded.product_series,ray_series,ih,terms,terms,prod_range_succ,
      show (m+1)*(m+1+1)=2*(m+1)+m*(m+1) by ring,pow_add]
    ring

end
end Conjectures.GapPartitions
