import Mathlib.Combinatorics.Enumerative.Partition.Glaisher
import Mathlib.Data.Fintype.Sigma
import Mathlib.Tactic

/-! Splitting the even and odd parts in an ordinary partition, followed by
Euler's odd-parts/distinct-parts theorem, gives the convolution for A330996. -/
namespace PartitionRatio

def ordinary (n : ℕ) := Fintype.card (Nat.Partition n)
def distinct (n : ℕ) := (Nat.Partition.distincts n).card

private def evens (s : Multiset ℕ) := (s.filter Even).map (· / 2)
private def odds (s : Multiset ℕ) := s.filter (fun x => ¬Even x)
private def double (s : Multiset ℕ) := s.map (2*·)

private theorem split_parts (s : Multiset ℕ) : odds s + double (evens s) = s := by
  induction s using Multiset.induction_on with
  | empty => simp [odds,evens,double]
  | cons a s ih =>
    by_cases h : Even a
    · have ha : 2*(a/2)=a := by obtain ⟨j,hj⟩ := h; omega
      simpa [odds,evens,double,h,ha] using congrArg (a ::ₘ ·) ih
    · simp only [odds,evens,double,Multiset.filter_cons_of_pos (p:=fun x => ¬Even x) s h,
        Multiset.filter_cons_of_neg (p:=Even) s h,Multiset.cons_add]
      exact congrArg (a ::ₘ ·) ih

private theorem sum_double (s : Multiset ℕ) : (double s).sum = 2*s.sum := by
  induction s using Multiset.induction_on with
  | empty => simp [double]
  | cons a s ih =>
    simp only [double,Multiset.map_cons,Multiset.sum_cons] at ih ⊢
    omega

private theorem decode (o e : Multiset ℕ) (ho : ∀ x∈o, ¬Even x) :
    odds (o+double e)=o ∧ evens (o+double e)=e := by
  have odd_o : odds o=o := Multiset.filter_eq_self.mpr ho
  have even_o : o.filter Even=0 := Multiset.filter_eq_nil.mpr ho
  have even_e : (double e).filter Even=double e := by
    apply Multiset.filter_eq_self.mpr
    rintro x hx
    obtain ⟨y,_,rfl⟩ := Multiset.mem_map.mp hx
    exact even_two_mul y
  have odd_e : odds (double e)=0 := by
    apply Multiset.filter_eq_nil.mpr
    rintro x hx hn
    obtain ⟨y,_,rfl⟩ := Multiset.mem_map.mp hx
    exact hn (even_two_mul y)
  constructor
  · simpa only [odds,Multiset.filter_add,show o.filter (fun x => ¬Even x)=o from odd_o,
      show (double e).filter (fun x => ¬Even x)=0 from odd_e,add_zero]
  · change ((o+double e).filter Even).map (·/2) = e
    rw [Multiset.filter_add,even_o,zero_add,even_e]
    simp [double,Multiset.map_map,Function.comp_def]

private abbrev Choices (n : ℕ) :=
  Σ j : Fin (n/2+1), (↥(Nat.Partition.odds (n-2*j.val)) × Nat.Partition j.val)

private def join {n : ℕ} (z : Choices n) : Nat.Partition n where
  parts := z.2.1.val.parts + double z.2.2.parts
  parts_pos := by
    intro x hx
    obtain h | h := Multiset.mem_add.mp hx
    · exact z.2.1.val.parts_pos h
    · obtain ⟨y,hy,rfl⟩ := Multiset.mem_map.mp h
      have := z.2.2.parts_pos hy
      omega
  parts_sum := by
    rw [Multiset.sum_add,sum_double,z.2.1.val.parts_sum,z.2.2.parts_sum]
    have := z.1.isLt
    omega

private theorem restored {n : ℕ} (z : Choices n) :
    odds (join z).parts=z.2.1.val.parts ∧ evens (join z).parts=z.2.2.parts :=
  decode _ _ (Finset.mem_filter.mp z.2.1.property).2

private theorem join_inj (n : ℕ) : Function.Injective (@join n) := by
  rintro ⟨j,⟨o,e⟩⟩ ⟨k,⟨b,c⟩⟩ eq
  have same_even : e.parts=c.parts :=
    (restored ⟨j,o,e⟩).2.symm.trans ((congrArg (fun p => evens p.parts) eq).trans (restored ⟨k,b,c⟩).2)
  have tag : j=k := Fin.ext (e.parts_sum.symm.trans ((congrArg Multiset.sum same_even).trans c.parts_sum))
  subst k
  have same_odd : o.val.parts=b.val.parts :=
    (restored ⟨j,o,e⟩).1.symm.trans ((congrArg (fun p => odds p.parts) eq).trans (restored ⟨j,b,c⟩).1)
  have h₁ : o=b := Subtype.ext (Nat.Partition.ext same_odd)
  have h₂ : e=c := Nat.Partition.ext same_even
  cases h₁; cases h₂; rfl

private theorem join_surj (n : ℕ) : Function.Surjective (@join n) := by
  intro s
  let e := evens s.parts
  let o := odds s.parts
  have size : o.sum + 2*e.sum = n := by
    have h := congrArg Multiset.sum (split_parts s.parts)
    simpa only [Multiset.sum_add,sum_double,s.parts_sum,e,o] using h
  let tag : Fin (n/2+1) := ⟨e.sum,by omega⟩
  let p : Nat.Partition tag.val := {
    parts := e
    parts_sum := rfl
    parts_pos := by
      rintro z hz
      obtain ⟨y,hy,rfl⟩ := Multiset.mem_map.mp hz
      obtain ⟨hy,even⟩ := Multiset.mem_filter.mp hy
      obtain ⟨t,ht⟩ := even
      have := s.parts_pos hy
      omega }
  let q : Nat.Partition (n-2*tag.val) := {
    parts := o
    parts_sum := by change o.sum=n-2*e.sum; omega
    parts_pos := fun hx => s.parts_pos (Multiset.mem_filter.mp hx).1 }
  have member : q ∈ Nat.Partition.odds _ := Finset.mem_filter.mpr ⟨Finset.mem_univ _,
    fun _ hx => (Multiset.mem_filter.mp hx).2⟩
  exact ⟨⟨tag,⟨q,member⟩,p⟩,Nat.Partition.ext (split_parts _)⟩

/-- Euler's odd-partition theorem turns parity splitting into the
ordinary/distinct convolution used in the ratio argument. -/
theorem ordinary_convolution (n : ℕ) :
    ordinary n = ∑ j ∈ Finset.range (n/2+1), ordinary j*distinct (n-2*j) := by
  classical
  have eq := Fintype.card_congr (Equiv.ofBijective (@join n) ⟨join_inj n,join_surj n⟩)
  change Fintype.card (Sigma _) = _ at eq
  rw [Fintype.card_sigma] at eq
  rw [←Fin.sum_univ_eq_sum_range]
  simpa only [ordinary,distinct,Fintype.card_prod,Fintype.card_coe,
    Nat.Partition.card_odds_eq_card_distincts,Nat.mul_comm] using eq.symm

#print axioms ordinary_convolution
end PartitionRatio

namespace PartitionRatio

private def Lowers {n : ℕ} (a : Nat.Partition (n+1)) (b : Nat.Partition n) (rise : Bool) : Prop :=
  if rise then ∃ k s, b.parts=k ::ₘ s ∧ a.parts=(k+1) ::ₘ s ∧ ∀ x∈b.parts,k≤x
  else a.parts=1 ::ₘ b.parts

private theorem lower_exists {n : ℕ} (a : Nat.Partition (n+1)) :
    ∃ b : Nat.Partition n, ∃ t : Bool, Lowers a b t := by
  classical
  have ne : a.parts.toFinset.Nonempty := by
    by_contra! empty
    have h : a.parts=0 := by
      apply Multiset.eq_zero_iff_forall_notMem.mpr
      intro x hx
      have member := Multiset.mem_toFinset.mpr hx
      rw [empty] at member
      exact Finset.notMem_empty _ member
    have hsum := a.parts_sum
    simp [h] at hsum
  let m := a.parts.toFinset.min' ne
  have mem : m ∈ a.parts := Multiset.mem_toFinset.mp (Finset.min'_mem _ _)
  have least (x : ℕ) (hx : x∈a.parts) : m≤x := Finset.min'_le _ x (Multiset.mem_toFinset.mpr hx)
  let s := a.parts.erase m
  have old : m ::ₘ s=a.parts := Multiset.cons_erase mem
  have size := congrArg Multiset.sum old
  rw [Multiset.sum_cons,a.parts_sum] at size
  have positive (x : ℕ) (hx : x∈s) : 0<x := a.parts_pos (Multiset.mem_of_mem_erase hx)
  by_cases one : m=1
  · let b : Nat.Partition n := ⟨s,fun hx => positive _ hx,by omega⟩
    exact ⟨b,false,by simpa only [Lowers,Bool.false_eq_true,if_false,one] using old.symm⟩
  · have mp := a.parts_pos mem
    let k := m-1
    have km : k+1=m := by dsimp [k]; omega
    let b : Nat.Partition n := {
      parts := k ::ₘ s
      parts_pos := by
        intro x hx
        obtain h | h := Multiset.mem_cons.mp hx
        · subst x; omega
        · exact positive _ h
      parts_sum := by rw [Multiset.sum_cons]; omega }
    refine ⟨b,true,k,s,rfl,?_,?_⟩
    · rw [km,old]
    · intro x hx
      obtain h | h := Multiset.mem_cons.mp hx
      · omega
      · exact (by omega : k≤m).trans (least _ (Multiset.mem_of_mem_erase h))

private theorem lower_unique {n : ℕ} {a c : Nat.Partition (n+1)} {b : Nat.Partition n}
    {t : Bool} (ha : Lowers a b t) (hc : Lowers c b t) : a=c := by
  apply Nat.Partition.ext
  cases t with
  | false => exact ha.trans hc.symm
  | true =>
    obtain ⟨i,s,bi,ai,hi⟩ := ha
    obtain ⟨j,u,bj,cj,hj⟩ := hc
    have ij : i=j := le_antisymm (hi j (bj ▸ Multiset.mem_cons_self ..)) (hj i (bi ▸ Multiset.mem_cons_self ..))
    subst j
    have same : s=u := (Multiset.cons_inj_right i).mp (bi.symm.trans bj)
    simpa only [ai,cj,same]

theorem ordinary_doubling (n : ℕ) : ordinary (n+1) ≤ 2*ordinary n := by
  classical
  choose lower flag good using (@lower_exists n)
  let f (a : Nat.Partition (n+1)) : Bool × Nat.Partition n := (flag a,lower a)
  have inj : Function.Injective f := by
    intro a c eq
    have tags : flag a=flag c := congrArg Prod.fst eq
    have parts : lower a=lower c := congrArg Prod.snd eq
    exact lower_unique (show Lowers a (lower c) (flag c) by simpa only [←parts,←tags] using good a) (good c)
  simpa [ordinary,Fintype.card_prod] using Fintype.card_le_of_injective f inj

theorem distinct_positive (n : ℕ) : 0 < distinct n := by
  apply Finset.card_pos.mpr
  refine ⟨Nat.Partition.indiscrete n,Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩⟩
  cases n with
  | zero => decide
  | succ k => simp [Nat.Partition.indiscrete_parts]

end PartitionRatio

namespace PartitionRatio

private abbrev Bounded (strict : Bool) (k n : ℕ) :=
  {p : Nat.Partition n // (∀ x∈p.parts, x≤k) ∧ (strict=true → p.parts.Nodup)}

private noncomputable def cnt (strict : Bool) (k n : ℕ) := Nat.card (Bounded strict k n)

private theorem cnt_ordinary (n : ℕ) : cnt false n n = ordinary n := by
  let e : Bounded false n n ≃ Nat.Partition n := {
    toFun := Subtype.val
    invFun := fun p => ⟨p,fun _ h => Nat.Partition.le_of_mem_parts h,by simp⟩
    left_inv _ := rfl
    right_inv _ := rfl }
  exact (Nat.card_congr e).trans Nat.card_eq_fintype_card

private theorem cnt_distinct (n : ℕ) : cnt true n n = distinct n := by
  let e : Bounded true n n ≃ ↥(Nat.Partition.distincts n) := {
    toFun := fun p => ⟨p.val,Finset.mem_filter.mpr ⟨Finset.mem_univ _,p.property.2 rfl⟩⟩
    invFun := fun p => ⟨p.val,fun _ h => Nat.Partition.le_of_mem_parts h,fun _ => (Finset.mem_filter.mp p.property).2⟩
    left_inv _ := rfl
    right_inv _ := rfl }
  simpa only [cnt,distinct,Nat.card_eq_fintype_card (α:=↥(Nat.Partition.distincts n)),Fintype.card_coe] using Nat.card_congr e

private theorem count_zero (s : Bool) (n : ℕ) : cnt s 0 n = if n=0 then 1 else 0 := by
  classical
  have none (p : Bounded s 0 n) : p.val.parts=0 := by
    apply Multiset.eq_zero_iff_forall_notMem.mpr
    intro x hx
    have := p.property.1 x hx
    have := p.val.parts_pos hx
    omega
  by_cases hz : n=0
  · subst n
    change Nat.card (Bounded s 0 0) = _
    letI : Unique (Bounded s 0 0) := {
      default := ⟨⟨0,by simp,by simp⟩,by simp,by simp⟩
      uniq := fun p => Subtype.ext (Nat.Partition.ext (none p)) }
    simp
  · letI : IsEmpty (Bounded s 0 n) := ⟨fun p => by
      have h := p.val.parts_sum
      rw [none p,Multiset.sum_zero] at h
      omega⟩
    simp [cnt,hz]

private theorem cap_increment_small (s : Bool) (k n : ℕ) (hn : n ≤ k) :
    cnt s (k+1) n = cnt s k n := by
  let e : Bounded s (k+1) n ≃ Bounded s k n := {
    toFun := fun a => ⟨a.val,fun _ h => (Nat.Partition.le_of_mem_parts h).trans hn,a.property.2⟩
    invFun := fun a => ⟨a.val,fun x h => (a.property.1 x h).trans (Nat.le_succ k),a.property.2⟩
    left_inv _ := rfl
    right_inv _ := rfl }
  exact Nat.card_congr e

private theorem cap_increment (s : Bool) (k n : ℕ) :
    cnt s (k+1) (n+(k+1)) = cnt s k (n+(k+1)) + cnt s (if s then k else k+1) n := by
  classical
  let m := k+1
  let L := Bounded s k (n+m)
  let R := Bounded s (if s then k else m) n
  let T := Bounded s m (n+m)
  let l (x : L) : T := ⟨x.val,fun t ht => (x.property.1 t ht).trans (Nat.le_succ k),x.property.2⟩
  let r (x : R) : T := ⟨{
    parts := m ::ₘ x.val.parts
    parts_sum := by rw [Multiset.sum_cons,x.val.parts_sum,Nat.add_comm]
    parts_pos := by
      intro a ha
      obtain h | h := Multiset.mem_cons.mp ha
      · rw [h]; exact Nat.succ_pos _
      · exact x.val.parts_pos h },by
        intro t ht
        obtain h | h := Multiset.mem_cons.mp ht
        · omega
        · have := x.property.1 _ h; split_ifs at this <;> omega,by
        intro yes
        apply Multiset.nodup_cons.mpr
        refine ⟨?_,x.property.2 yes⟩
        intro h
        have z := x.property.1 m h
        rw [yes] at z
        simp [m] at z⟩
  let f : L ⊕ R → T := Sum.elim l r
  have impossible (x : L) (y : R) (eq : l x = r y) : False := by
    have parts := congrArg (fun p : T => p.val.parts) eq
    have mem : m∈x.val.parts := parts ▸ Multiset.mem_cons_self ..
    have := x.property.1 _ mem
    dsimp [m] at this
    omega
  have inj : Function.Injective f := by
    rintro (x|x) (y|y) eq
    · have same : x.val = y.val := congrArg (fun z : T => z.val) eq
      exact congrArg Sum.inl (Subtype.ext same)
    · exact False.elim (impossible _ _ eq)
    · exact False.elim (impossible _ _ eq.symm)
    · have parts := congrArg (fun p : T => p.val.parts) eq
      have eqp : x.val.parts=y.val.parts := (Multiset.cons_inj_right m).mp parts
      exact congrArg Sum.inr (Subtype.ext (Nat.Partition.ext eqp))
  have surj : Function.Surjective f := by
    intro a
    by_cases has : m∈a.val.parts
    · let b := a.val.parts.erase m
      have old : m ::ₘ b = a.val.parts := Multiset.cons_erase has
      have sum := congrArg Multiset.sum old
      rw [Multiset.sum_cons,a.val.parts_sum] at sum
      let p : Nat.Partition n := ⟨b,fun hx => a.val.parts_pos (Multiset.mem_of_mem_erase hx),by omega⟩
      have dup (yes : s=true) : m∉b ∧ b.Nodup := by
        have hd := a.property.2 yes
        rw [←old,Multiset.nodup_cons] at hd
        exact hd
      have size : ∀ t∈p.parts, t≤(if s then k else m) := by
        intro t ht
        have le := a.property.1 t (Multiset.mem_of_mem_erase ht)
        split_ifs with yes
        · have ne : t≠m := fun eq => (dup yes).1 (eq ▸ ht)
          dsimp [m] at le ne
          omega
        · exact le
      exact ⟨Sum.inr ⟨p,size,fun yes => (dup yes).2⟩,Subtype.ext (Nat.Partition.ext old)⟩
    · refine ⟨Sum.inl ⟨a.val,?_,a.property.2⟩,rfl⟩
      intro t ht
      have le := a.property.1 t ht
      have ne : t≠m := fun eq => has (eq ▸ ht)
      dsimp [m] at le ne
      omega
  have cards := Nat.card_congr (Equiv.ofBijective f ⟨inj,surj⟩)
  exact (Nat.card_sum (α:=L) (β:=R)).symm.trans cards |>.symm

end PartitionRatio

namespace PartitionRatio

private def arrayValue (v : Array ℕ) (i : ℕ) := v[i]?.getD 0

private def buildRow (cell : ℕ → Array ℕ → ℕ) : ℕ → Array ℕ
  | 0 => #[]
  | i+1 => let row := buildRow cell i; row.push (cell i row)

private theorem buildRow_size (cell : ℕ → Array ℕ → ℕ) (n : ℕ) : (buildRow cell n).size=n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [buildRow,ih]

/-- An invariant for building a row from its earlier entries. -/
private theorem buildRow_correct (cell : ℕ → Array ℕ → ℕ) (v : ℕ → ℕ) (N : ℕ)
    (step : ∀ i<N, ∀ row : Array ℕ, (∀ j<i, arrayValue row j=v j) → cell i row=v i) :
    ∀ i<N, arrayValue (buildRow cell N) i=v i := by
  induction N with
  | zero => omega
  | succ N ih =>
    have before := ih (fun i hi r h => step i (by omega) r h)
    intro i hi
    by_cases eq : i=N
    · subst i
      simp only [buildRow,arrayValue,Array.getElem?_push,buildRow_size,if_pos rfl,Option.getD_some]
      exact step N (by omega) _ before
    · simpa only [buildRow,arrayValue,Array.getElem?_push,buildRow_size,if_neg eq] using
        before i (by omega)

private def dpRows (s : Bool) (N : ℕ) : ℕ → Array ℕ
  | 0 => buildRow (fun t _ => if t=0 then 1 else 0) (N+1)
  | k+1 =>
    let old := dpRows s N k
    buildRow (fun t row => arrayValue old t + if k+1≤t then
      arrayValue (if s then old else row) (t-(k+1)) else 0) (N+1)

private theorem dp_correct (s : Bool) (N k : ℕ) :
    ∀ t≤N, arrayValue (dpRows s N k) t = cnt s k t := by
  induction k with
  | zero =>
    intro t ht
    apply buildRow_correct _ _ (N+1) _ t (by omega)
    intro i hi row h
    exact (count_zero s i).symm
  | succ k ih =>
    intro t ht
    apply buildRow_correct _ _ (N+1) _ t (by omega)
    intro i hi row before
    change arrayValue (dpRows s N k) i + (if k+1≤i then _ else 0) = _
    rw [ih i (by omega)]
    by_cases big : k+1≤i
    · rw [if_pos big]
      have eq : i-(k+1)+(k+1)=i := Nat.sub_add_cancel big
      have rec := cap_increment s k (i-(k+1))
      rw [eq] at rec
      rw [rec]
      congr 1
      cases s with
      | true => exact ih _ (by omega)
      | false => exact before _ (by omega)
    · rw [if_neg big,add_zero]
      exact (cap_increment_small s k i (by omega)).symm

private theorem cap_full (s : Bool) {t k : ℕ} (h : t≤k) : cnt s k t=cnt s t t := by
  induction k, h using Nat.le_induction with
  | base => rfl
  | succ k hk ih => exact (cap_increment_small s k t hk).trans ih

private def rowP := dpRows false 92 92
private def rowQ := dpRows true 92 92

private theorem valueP {n : ℕ} (h : n≤92) : arrayValue rowP n=ordinary n :=
  (dp_correct false 92 92 n h).trans ((cap_full false h).trans (cnt_ordinary n))

private theorem valueQ {n : ℕ} (h : n≤92) : arrayValue rowQ n=distinct n :=
  (dp_correct true 92 92 n h).trans ((cap_full true h).trans (cnt_distinct n))

end PartitionRatio
