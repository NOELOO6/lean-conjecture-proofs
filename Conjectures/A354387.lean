module
public import Conjectures.A276051

/-! # The two-concentric-arch semi-meander conjectures of Roger Ford
Source: https://oeis.org/A354387 and https://oeis.org/A339179 .
-/

@[expose] public section
namespace Conjectures.SemiMeander
open List Forest

/-- Two adjacent short innermost arches, surrounded by a rainbow. -/
def twoShort (o k : ℕ) : Set (ℕ × ℕ) :=
  {p | (p∈rainbow o k ∧ (p.1+2<o+k)) ∨
    (k≥2 ∧ ((p.1+2=o+k ∧ p.2+1=o+k) ∨ (p.1=o+k ∧ p.2=o+k+1)))}

private lemma two_bounded (o k x y : ℕ) (h : (x,y)∈twoShort o k) :
    o≤x ∧ x<y ∧ y<o+2*k := by
  change ((_ ∧ _ ∧ _ ∧ _) ∧ _) ∨ (_ ∧ ((_ ∧ _) ∨ (_ ∧ _))) at h;omega

private lemma two_grow (o k : ℕ) (h : 2≤k) :
    twoShort o (k+1)=twoShort (o+1) k ∪ {(o,o+2*k+1)} := by
  ext ⟨x,y⟩;simp only [twoShort,rainbow,Set.mem_setOf_eq,Set.mem_union,Set.mem_singleton_iff,Prod.mk.injEq]
  omega

def doubled : ℕ → List (List Forest)
  | 0 => [[.node .nil .nil]]
  | n+1 => (doubled n).flatMap fun s => (cuts s).map Cut.child

private lemma weight_doubled (n : ℕ) {s : List Forest} (h : s∈doubled n) : weight s=n+2 := by
  induction n generalizing s with
  | zero => simp only [doubled,List.mem_singleton] at h;subst s;rfl
  | succ n ih =>
    simp only [doubled,List.mem_flatMap,List.mem_map] at h
    obtain ⟨s,hs,c,hc,rfl⟩ := h
    rw [size_child,(mem_cuts c s).mp hc,ih hs]

private theorem double_base (s : List Forest) (o : ℕ) (h : weight s=2) :
    connectedWith twoShort s o ↔ s=[.node .nil .nil] := by
  have groups : s=[.node .nil .nil] ∨ s=[.nil,.nil] := by
    cases s with
    | nil => simp [weight] at h
    | cons x l =>
      cases l with
      | nil =>
        have hx : x.size=1 := by simp [weight] at h;omega
        cases x with
        | nil => simp [Forest.size] at hx
        | node a b =>
          cases a <;> cases b <;> simp_all [Forest.size]
      | cons y l =>
        change x.size+1+(y.size+1+weight l)=2 at h
        cases x <;> cases y <;> cases l <;> simp_all [Forest.size,weight] <;> omega
  rcases groups with rfl|rfl
  · simp only [iff_true]
    intro i j hi hj
    change (o ≤ i ∧ i<o+2*2) at hi;change (o ≤ j ∧ j<o+2*2) at hj
    let E := edges [.node .nil .nil] o ∪ twoShort o 2
    have e01 : Path E o (o+1) := .rel _ _ (Or.inr (by apply Or.inr;omega))
    have e12 : Path E (o+1) (o+2) := .rel _ _ (Or.inl (by simp [edges,fromRoots,topEdges,Forest.size]))
    have e23 : Path E (o+2) (o+3) := .rel _ _ (Or.inr (by apply Or.inr;omega))
    have path (i : ℕ) (hi : o ≤ i ∧ i<o+2*2) : Path E o i := by
      rcases (show i=o ∨ i=o+1 ∨ i=o+2 ∨ i=o+3 by omega) with rfl|rfl|rfl|rfl
      · exact .refl _
      · exact e01
      · exact .trans _ _ _ e01 e12
      · exact .trans _ _ _ (.trans _ _ _ e01 e12) e23
    exact .trans _ _ _ (.symm _ _ (path _ hi)) (path _ hj)
  · simp only [List.cons.injEq,reduceCtorEq,false_and,iff_false];intro hc
    have e := hc o (o+2) (by change (o≤o ∧ o<o+2*2);omega) (by change (o≤o+2 ∧ o+2<o+2*2);omega)
    have separate (i j : ℕ) (he : (i,j)∈edges [.nil,.nil] o∪twoShort o 2) :
        (i<o+2 ↔ j<o+2) := by
      rcases he with he|he
      · change (i,j)∈(({(o,o+1)}∪∅)∪(({(o+2,o+3)}∪∅)∪∅)) at he
        simp only [Set.union_empty,Set.mem_union,Set.mem_singleton_iff,Prod.mk.injEq] at he
        omega
      · change ((_ ∧ _ ∧ _ ∧ _) ∧ _) ∨ (_ ∧ ((_ ∧ _) ∨ (_ ∧ _))) at he
        omega
    have fixed (i j : ℕ) (he : Path (edges [.nil,.nil] o∪twoShort o 2) i j) : (i<o+2 ↔ j<o+2) := by
      induction he with
      | rel i j h => exact separate i j h
      | refl => rfl
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih hj => exact ih.trans hj
    have := fixed _ _ e;omega

private lemma two_singleton (t : Forest) (o : ℕ) (ht : 2≤t.size) :
    ¬connectedWith twoShort [t] o := by
  let h := o+2*t.size+1
  let endpt := fun x => x=o ∨ x=h
  have hs : weight [t]=t.size+1 := by simp [weight]
  intro hc
  have p := hc o (o+1) (by rw [hs];dsimp [interval];omega) (by rw [hs];dsimp [interval];omega)
  have fixed (i j : ℕ) (e : Path (edges [t] o∪twoShort o (weight [t])) i j) : endpt i ↔ endpt j := by
    induction e with
    | rel x y e =>
      rcases e with e|e
      · change (x,y)∈({(o,h)}∪topEdges t (o+1))∪∅ at e
        simp only [Set.mem_union,Set.mem_singleton_iff,Prod.mk.injEq,Set.mem_empty_iff_false,or_false] at e
        rcases e with ⟨rfl,rfl⟩|e
        · simp [endpt]
        · have := top_bounds e;dsimp [endpt,h];omega
      · rw [hs] at e
        change ((_ ∧ _ ∧ _ ∧ _) ∧ _) ∨ (_ ∧ ((_ ∧ _) ∨ (_ ∧ _))) at e
        dsimp [endpt,h];omega
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ a b => exact a.trans b
  have := (fixed _ _ p).mp (Or.inl rfl);dsimp [endpt,h] at this;omega

/-- Exterior splitting from the two concentric arches is equivalent to
connectedness after smoothing the two innermost lower arches in parallel. -/
theorem doubled_iff (n : ℕ) (s : List Forest) (o : ℕ) :
    s∈doubled n ↔ weight s=n+2 ∧ connectedWith twoShort s o := by
  induction n generalizing s o with
  | zero =>
    simp only [doubled,List.mem_singleton];constructor
    · rintro rfl;exact ⟨rfl,(double_base _ _ rfl).mpr rfl⟩
    · rintro ⟨hw,hc⟩;exact (double_base _ _ hw).mp hc
  | succ n ih =>
    constructor
    · intro h;refine ⟨weight_doubled n.succ h,?_⟩
      simp only [doubled,List.mem_flatMap,List.mem_map] at h
      obtain ⟨t,ht,c,hc,rfl⟩ := h
      have he := (mem_cuts c t).mp hc;have hp := (ih t (o+1)).mp ht
      apply (surgery_with twoShort two_bounded 2 two_grow c o (by rw [he,hp.1];omega)).mp
      rw [he];exact hp.2
    · rintro ⟨hw,hc⟩
      cases s with
      | nil => simp [weight] at hw
      | cons t s =>
        induction s using List.reverseRecOn with
        | nil => exact False.elim (two_singleton t o (by simp [weight] at hw;omega) hc)
        | append_singleton u v _ =>
          let c : Cut := ⟨t.roots,fromRoots u,v.roots⟩
          have hchild : c.child=t::(u++[v]) := by simp [c,Cut.child]
          rw [←hchild] at hw hc ⊢
          have hw' := size_child c
          have hp := (surgery_with twoShort two_bounded 2 two_grow c o (by omega)).mpr hc
          have hpar := (ih c.parent (o+1)).mpr ⟨by omega,hp⟩
          exact List.mem_flatMap.mpr ⟨_,hpar,List.mem_map.mpr ⟨c,(mem_cuts c _).mpr rfl,rfl⟩⟩

/-- Whether a unit arch begins at the second endpoint. -/
def secondShort : List Forest → ℕ
  | t::_ => firstShort t.roots
  | [] => 0

private lemma second_cut (c : Cut) : secondShort c.child=firstShort c.left := by
  simp [secondShort,Cut.child]

private lemma second_mass (s : List Forest) :
    mass (fun c => (secondShort c.child:ℤ)) (cuts s)=
      (firstShort s:ℤ)*((s.length-1:ℕ):ℤ) := by
  cases s with
  | nil => simp [cuts,mass,firstShort]
  | cons a s =>
    simp [mass,cuts,second_cut,firstShort,Function.comp_def,List.map_map,mul_comm]

/-- Ford's weighted count before grouping equal numbers of exterior arches.
Here layouts n has n+1 arches and its children have n+2. -/
theorem marked_sum (n : ℕ) :
    ((layouts (n+1)).map (fun s => (secondShort s:ℤ))).sum =
      ((layouts n).map (fun s => (firstShort s:ℤ)*((s.length-1:ℕ):ℤ))).sum := by
  change mass _ _=mass _ _
  rw [mass_children];exact mass_congr (fun s _ => second_mass s)

private lemma nodup_children (ss : List (List Forest)) (h : ss.Nodup) :
    (ss.flatMap fun s => (cuts s).map Cut.child).Nodup := by
  rw [List.nodup_flatMap];constructor
  · intro s _;exact (nodup_cuts s).map child_injective
  · apply h.imp
    intro s t ne;apply List.disjoint_left.mpr
    intro u hu hv
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hu
    obtain ⟨d,hd,eq⟩ := List.mem_map.mp hv
    have e := child_injective eq;subst d
    exact ne (((mem_cuts c s).mp hc).symm.trans ((mem_cuts c t).mp hd))

theorem nodup_doubled (n : ℕ) : (doubled n).Nodup := by
  induction n with
  | zero => simp [doubled]
  | succ n ih => exact nodup_children _ ih

private def boundedNodes (b : ℕ) : Forest → Prop
  | .nil => True
  | .node t r => 2*(t.roots.length+1)≤b ∧ boundedNodes b t ∧ boundedNodes b r

private lemma bounds_roots (b : ℕ) (s : List Forest) :
    boundedNodes b (fromRoots s) ↔ ∀ t∈s,2*(t.roots.length+1)≤b ∧ boundedNodes b t := by
  induction s with
  | nil => simp [fromRoots,boundedNodes]
  | cons t s ih =>
    simp only [fromRoots,boundedNodes,List.forall_mem_cons,ih,and_assoc]

private theorem bounds_mono {a b : ℕ} (h : a≤b) (t : Forest) :
    boundedNodes a t → boundedNodes b t := by
  induction t with
  | nil => simp [boundedNodes]
  | node t r iht ihr => rintro ⟨h₁,h₂,h₃⟩;exact ⟨h₁.trans h,iht h₂,ihr h₃⟩

private theorem split_bounds (n : ℕ) (c : Cut) (hl : 2*c.parent.length≤n+3)
    (hn : boundedNodes (n+2) (fromRoots c.parent)) :
    2*c.child.length≤n+4 ∧ boundedNodes (n+3) (fromRoots c.child) := by
  rcases c with ⟨l,t,r⟩
  simp only [Cut.parent,List.length_append,List.length_cons] at hl
  rw [bounds_roots] at hn
  simp only [Cut.parent,List.forall_mem_append,List.forall_mem_cons] at hn
  obtain ⟨left,⟨ht,htree⟩,right⟩ := hn
  constructor
  · simp only [Cut.child,List.length_cons,List.length_append,List.length_nil];omega
  · rw [bounds_roots]
    intro x hx
    change x∈fromRoots l::(t.roots++[fromRoots r]) at hx
    rcases List.mem_cons.mp hx with rfl|hx
    · rw [roots_from]
      exact ⟨by omega,bounds_mono (by omega : n+2≤n+3) _ ((bounds_roots _ _).mpr left)⟩
    · rcases List.mem_append.mp hx with hx|hx
      · have hb : boundedNodes (n+2) (fromRoots t.roots) := by simpa using htree
        obtain ⟨h1,h2⟩ := (bounds_roots _ _).mp hb x hx
        exact ⟨by omega,bounds_mono (by omega) _ h2⟩
      · have eq := List.mem_singleton.mp hx
        subst x
        rw [roots_from]
        exact ⟨by omega,bounds_mono (by omega : n+2≤n+3) _ ((bounds_roots _ _).mpr right)⟩

private theorem layout_bounds (n : ℕ) (s : List Forest) (hs : s∈layouts n) :
    2*s.length≤n+3 ∧ boundedNodes (n+2) (fromRoots s) := by
  induction n generalizing s with
  | zero =>
    simp only [layouts,List.mem_singleton] at hs;subst s;simp [boundedNodes,fromRoots,roots]
  | succ n ih =>
    simp only [layouts,List.mem_flatMap,List.mem_map] at hs
    obtain ⟨q,hq,c,hc,rfl⟩ := hs
    have he := (mem_cuts c q).mp hc
    obtain ⟨hl,hn⟩ := ih q hq
    rw [←he] at hl hn
    exact split_bounds n c hl hn

/-- A connected semi-meander of size n+1 has at most floor((n+3)/2)
exterior arches, giving the upper edge of Ford's irregular triangle. -/
theorem exterior_bound (n : ℕ) {s : List Forest} (h : s∈layouts n) :
    s.length≤(n+3)/2 := by have := (layout_bounds n s h).1;omega

/-- Ford's A339179 counts first-short layouts by number of exterior arches. -/
def firstByGroups (ss : List (List Forest)) (k : ℕ) : ℤ :=
  (ss.map (fun s => if s.length=k then (firstShort s:ℤ) else 0)).sum

def fordTriangle (n k : ℕ) : ℤ := firstByGroups (layouts (n-1)) k

private lemma group_weight (ss : List (List Forest)) (K : Finset ℕ)
    (h : ∀ s∈ss,s.length∈K) :
    ((ss.map (fun s => (firstShort s:ℤ)*((s.length-1:ℕ):ℤ))).sum) =
      ∑ k∈K, firstByGroups ss k*((k-1:ℕ):ℤ) := by
  induction ss with
  | nil => simp [firstByGroups]
  | cons s ss ih =>
    have hs := h s (by simp)
    have ht := ih (fun t ht => h t (List.mem_cons_of_mem _ ht))
    have count (k : ℕ) : firstByGroups (s::ss) k =
        (if s.length=k then (firstShort s:ℤ) else 0)+firstByGroups ss k := rfl
    simp only [List.map_cons,List.sum_cons,count,add_mul,Finset.sum_add_distrib,←ht,add_left_inj]
    simp [ite_mul,hs,eq_comm]

/-- The marked subset has Ford's exact bounded sum, at every order n=m+2. -/
theorem marked_triangle (m : ℕ) :
    ((layouts (m+2)).map (fun s => (secondShort s:ℤ))).sum =
      ∑ k∈Finset.Icc 2 ((m+4)/2),fordTriangle (m+2) k*((k-1:ℕ):ℤ) := by
  rw [marked_sum]
  change _=∑ k∈Finset.Icc 2 ((m+4)/2),firstByGroups (layouts (m+1)) k*((k-1:ℕ):ℤ)
  apply group_weight
  intro s hs
  exact Finset.mem_Icc.mpr ⟨roots_ge_two m hs,exterior_bound (m+1) hs⟩


/-- Reroot a noncrossing matching at its next boundary point. -/
def turn : List Forest → List Forest
  | [] => []
  | a::r => a.roots++[fromRoots r]

def unturn (s : List Forest) : List Forest :=
  match s.reverse with
  | [] => []
  | b::l => fromRoots l.reverse::b.roots

@[simp] theorem unturn_turn (s : List Forest) : unturn (turn s)=s := by
  cases s <;> simp [turn,unturn]
@[simp] theorem turn_unturn (s : List Forest) : turn (unturn s)=s := by
  cases s using List.reverseRecOn with
  | nil => rfl
  | append_singleton s b _ => simp [unturn,turn]

theorem weight_turn (s : List Forest) : weight (turn s)=weight s := by
  cases s with
  | nil => rfl
  | cons a r =>
    rw [turn,weight_app,weight_roots]
    change a.size+((fromRoots r).size+1+0)=a.size+1+weight r
    rw [size_from];omega

private lemma shift_edge (t : Forest) (o x y : ℕ) :
    (x+1,y+1)∈topEdges t (o+1) ↔ (x,y)∈topEdges t o := by
  induction t generalizing o with
  | nil => simp [topEdges]
  | node a r iha ihr =>
    simp only [topEdges,Set.mem_union,Set.mem_singleton_iff,Prod.mk.injEq]
    rw [show o+1+2*a.size+1=(o+2*a.size+1)+1 by omega,
      show o+1+2*a.size+2=(o+2*a.size+2)+1 by omega]
    simp only [Nat.add_right_cancel_iff,iha,ihr]

private lemma turned_edges (a : Forest) (r : List Forest) :
    edges (turn (a::r)) 0=
      topEdges a 0 ∪ ({(2*a.size,2*a.size+2*weight r+1)} ∪ topEdges (fromRoots r) (2*a.size+1)) := by
  simp only [turn,edges_append,weight_roots,Nat.zero_add,edges,from_roots,fromRoots,topEdges,
    size_from,Set.union_empty]

private lemma unturned_edges (a : Forest) (r : List Forest) :
    edges (a::r) 0=
      ({(0,2*a.size+1)} ∪ topEdges a 1) ∪ topEdges (fromRoots r) (2*a.size+2) := by
  simp [edges,fromRoots,topEdges]

private def turnPoint (w x : ℕ) := if x=0 then 2*w-1 else x-1
private def backPoint (w x : ℕ) := if x+1=2*w then 0 else x+1

private lemma forward_edge (s : List Forest) (x y : ℕ) (he : (x,y)∈edges s 0) :
    (turnPoint (weight s) x,turnPoint (weight s) y)∈edges (turn s) 0 ∨
    (turnPoint (weight s) y,turnPoint (weight s) x)∈edges (turn s) 0 := by
  cases s with
  | nil => exact False.elim he
  | cons a r =>
    have hw : weight (a::r)=a.size+1+weight r := rfl
    rw [unturned_edges] at he
    rw [turned_edges,hw]
    simp only [Set.mem_union,Set.mem_singleton_iff,Prod.mk.injEq] at he ⊢
    rcases he with (⟨rfl,rfl⟩|he)|he
    · right;right;left;dsimp [turnPoint];omega
    · have h := top_bounds he
      obtain ⟨x,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : x≠0)
      obtain ⟨y,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : y≠0)
      left;left;simpa [turnPoint] using (shift_edge a 0 x y).mp he
    · have h := top_bounds he
      obtain ⟨x,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : x≠0)
      obtain ⟨y,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : y≠0)
      left;right;right;simpa [turnPoint] using (shift_edge (fromRoots r) (2*a.size+1) x y).mp he

private lemma backward_edge (a : Forest) (r : List Forest) (x y : ℕ)
    (he : (x,y)∈edges (turn (a::r)) 0) :
    (backPoint (weight (a::r)) x,backPoint (weight (a::r)) y)∈edges (a::r) 0 ∨
    (backPoint (weight (a::r)) y,backPoint (weight (a::r)) x)∈edges (a::r) 0 := by
  have hw : weight (a::r)=a.size+1+weight r := rfl
  rw [turned_edges] at he
  rw [unturned_edges,hw]
  simp only [Set.mem_union,Set.mem_singleton_iff,Prod.mk.injEq] at he ⊢
  rcases he with he|⟨rfl,rfl⟩|he
  · have h := top_bounds he
    left;left;right
    simp only [backPoint,if_neg (show x+1≠2*(a.size+1+weight r) by omega),
      if_neg (show y+1≠2*(a.size+1+weight r) by omega)]
    exact (shift_edge a 0 x y).mpr he
  · right;left;left;unfold backPoint;split_ifs <;> omega
  · have h := top_bounds he;rw [size_from] at h
    left;right
    simp only [backPoint,if_neg (show x+1≠2*(a.size+1+weight r) by omega),
      if_neg (show y+1≠2*(a.size+1+weight r) by omega)]
    exact (shift_edge (fromRoots r) (2*a.size+1) x y).mpr he

/-- Connectivity after gluing two noncrossing matchings along their labelled boundary. -/
def glued (u b : List Forest) : Prop :=
  ∀ x y,x<2*weight u → y<2*weight u → Path (edges u 0∪edges b 0) x y

private lemma back_lt (n x : ℕ) (h : x<2*n) : backPoint n x<2*n := by
  unfold backPoint;split <;> omega
private lemma turn_lt (n x : ℕ) (h : x<2*n) : turnPoint n x<2*n := by
  unfold turnPoint;split <;> omega
private lemma back_turn (n x : ℕ) (h : x<2*n) : backPoint n (turnPoint n x)=x := by
  unfold backPoint turnPoint;split_ifs <;> omega
private lemma turn_back (n x : ℕ) (h : x<2*n) : turnPoint n (backPoint n x)=x := by
  by_cases e : x+1=2*n
  · simp [backPoint,e,turnPoint];omega
  · simp [backPoint,e,turnPoint]

theorem glued_turn (u b : List Forest) (hw : weight u=weight b) :
    glued u b ↔ glued (turn u) (turn b) := by
  constructor
  · intro hc x y hx hy
    rw [weight_turn] at hx hy
    have path := hc _ _ (back_lt _ _ hx) (back_lt _ _ hy)
    have edge (v w : ℕ) (h : (v,w)∈edges u 0∪edges b 0) :
        Path (edges (turn u) 0∪edges (turn b) 0) (turnPoint (weight u) v) (turnPoint (weight u) w) := by
      rcases h with h|h
      · rcases forward_edge u v w h with h|h
        · exact .rel _ _ (Or.inl h)
        · exact .symm _ _ (.rel _ _ (Or.inl h))
      · rw [hw];rcases forward_edge b v w h with h|h
        · exact .rel _ _ (Or.inr h)
        · exact .symm _ _ (.rel _ _ (Or.inr h))
    simpa only [turn_back _ _ hx,turn_back _ _ hy] using path_map edge path
  · intro hc x y hx hy
    have e₁ : turnPoint (weight u) x<2*weight (turn u) := by rw [weight_turn];exact turn_lt _ _ hx
    have e₂ : turnPoint (weight u) y<2*weight (turn u) := by rw [weight_turn];exact turn_lt _ _ hy
    have path := hc _ _ e₁ e₂
    have edge (v w : ℕ) (h : (v,w)∈edges (turn u) 0∪edges (turn b) 0) :
        Path (edges u 0∪edges b 0) (backPoint (weight u) v) (backPoint (weight u) w) := by
      rcases h with h|h
      · cases u with
        | nil => exact False.elim h
        | cons a r =>
          rcases backward_edge a r v w h with h|h
          · exact .rel _ _ (Or.inl h)
          · exact .symm _ _ (.rel _ _ (Or.inl h))
      · rw [hw]
        cases b with
        | nil => exact False.elim h
        | cons a r =>
          rcases backward_edge a r v w h with h|h
          · exact .rel _ _ (Or.inr h)
          · exact .symm _ _ (.rel _ _ (Or.inr h))
    simpa only [back_turn _ _ hx,back_turn _ _ hy] using path_map edge path

/-- Surround a matching by k nested arches. -/
def wrap (k : ℕ) (s : List Forest) : List Forest :=
  match k with
  | 0 => s
  | k+1 => [fromRoots (wrap k s)]
def nested (k : ℕ) := wrap k []

private theorem weight_wrap (k : ℕ) (s : List Forest) : weight (wrap k s)=weight s+k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change (fromRoots (wrap k s)).size+1+0=weight s+(k+1)
    rw [size_from,ih];omega

private theorem weight_nested (k : ℕ) : weight (nested k)=k := by rw [nested,weight_wrap,show weight []=0 by rfl,Nat.zero_add]

private theorem wrap_edges (s : List Forest) (o : ℕ) :
    edges (wrap 1 s) o = edges s (o+1) ∪ {(o,o+2*weight s+1)} := by
  simp [wrap,edges,fromRoots,topEdges,Set.union_comm]

private theorem nested_edges (k o : ℕ) : edges (nested k) o=rainbow o k := by
  induction k generalizing o with
  | zero =>
    ext ⟨i,j⟩
    change False ↔ (o ≤ i ∧ i<j ∧ j<o+2*0 ∧ i+j+1=2*o+2*0)
    constructor
    · exact False.elim
    · rintro ⟨hi,hij,hj,_⟩;omega
  | succ k ih =>
    change edges (wrap 1 (nested k)) o=_
    rw [wrap_edges,weight_nested,ih,rainbow_grow]

private theorem pair_edges (m o : ℕ) :
    edges (wrap m [.nil,.nil]) o=twoShort o (m+2) := by
  induction m generalizing o with
  | zero =>
    ext ⟨a,b⟩
    simp only [wrap,edges,fromRoots,topEdges,Forest.size,Set.union_empty,Set.mem_union,
      Set.mem_singleton_iff,Prod.mk.injEq,twoShort,rainbow,Set.mem_ofPred_eq]
    omega
  | succ m ih =>
    change edges (wrap 1 (wrap m [.nil,.nil])) o=_
    rw [wrap_edges,weight_wrap,show weight [.nil,.nil]=2 by rfl,ih,Nat.add_comm 2 m,
      two_grow o (m+2) (by omega)]

private theorem weight_unturn (s : List Forest) : weight (unturn s)=weight s := by
  simpa using (weight_turn (unturn s)).symm

private theorem glued_unturn (u b : List Forest) (hw : weight u=weight b) :
    glued u b ↔ glued (unturn u) (unturn b) := by
  simpa using (glued_turn (unturn u) (unturn b) (by simpa only [weight_unturn] using hw)).symm

private theorem unfold_one (l s : List Forest) :
    unturn (l++[fromRoots s])=[fromRoots l]++s := by simp [unturn]

private theorem unwind_aux (k j : ℕ) (s : List Forest) :
    unturn^[k] (nested j++wrap k s)=nested (j+k)++s := by
  induction k generalizing j with
  | zero => simp [wrap]
  | succ k ih =>
    rw [Function.iterate_succ_apply]
    change unturn^[k] (unturn (nested j++[fromRoots (wrap k s)]))=_
    rw [unfold_one]
    change unturn^[k] (nested (j+1)++wrap k s)=_
    rw [ih,show j+1+k=j+(k+1) by omega]

private theorem unwind (k : ℕ) (s : List Forest) :
    unturn^[k] (wrap k s)=nested k++s := by
  simpa [nested,wrap] using unwind_aux k 0 s

private theorem iter_unturn_weight (m : ℕ) (u : List Forest) :
    weight (unturn^[m] u)=weight u := by
  induction m generalizing u with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply,ih,weight_unturn]

private theorem iter_unturn_glued (m : ℕ) (u b : List Forest) (h : weight u=weight b) :
    glued u b ↔ glued (unturn^[m] u) (unturn^[m] b) := by
  induction m generalizing u b with
  | zero => rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply,Function.iterate_succ_apply]
    exact (glued_unturn u b h).trans (ih _ _ (by simpa only [weight_unturn] using h))

private theorem turned_rainbow (m : ℕ) :
    turn (turn (nested (m+3)))=nested (m+1)++nested 2 := by
  change turn (turn [fromRoots [fromRoots (nested (m+1))]])=_
  simp [turn,nested,wrap]

private lemma second_rotated (s : List Forest) (h : 2≤weight s) :
    secondShort s=1 ↔ (turn (turn s)).length=1 := by
  cases s with
  | nil => simp [weight] at h
  | cons a r =>
    cases a with
    | nil =>
      cases r with
      | nil => simp [weight,Forest.size] at h
      | cons v rest => simp [turn,secondShort,firstShort,roots,rootLeaf,fromRoots]
    | node t f =>
      cases t <;> simp [turn,secondShort,firstShort,roots,rootLeaf]

private lemma shifted_glue (u b : List Forest) :
    glued u b ↔ ∀ x y,0<x ∧ x<2*weight u+1 → 0<y ∧ y<2*weight u+1 →
        Path (edges u 1∪edges b 1) x y := by
  have forward (a d : ℕ) (he : (a,d)∈edges u 0∪edges b 0) :
      Path (edges u 1∪edges b 1) (a+1) (d+1) := by
    apply Relation.EqvGen.rel
    rcases he with he|he
    · exact Or.inl ((shift_edge _ 0 _ _).mpr he)
    · exact Or.inr ((shift_edge _ 0 _ _).mpr he)
  have backward (a d : ℕ) (he : (a,d)∈edges u 1∪edges b 1) :
      Path (edges u 0∪edges b 0) (a-1) (d-1) := by
    apply Relation.EqvGen.rel
    rcases he with he|he
    all_goals
      have hh := top_bounds he
      obtain ⟨a,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : a≠0)
      obtain ⟨d,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : d≠0)
    · exact Or.inl ((shift_edge _ 0 _ _).mp he)
    · exact Or.inr ((shift_edge _ 0 _ _).mp he)
  constructor
  · intro h x y hx hy
    obtain ⟨x,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : x≠0)
    obtain ⟨y,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : y≠0)
    exact path_map forward (h x y (by omega) (by omega))
  · intro h x y hx hy
    exact path_map backward (h (x+1) (y+1) (by omega) (by omega))

/-- In the twice-rerooted marked meander, delete the outer top arch and
smooth its lower neighbours. They become adjacent endpoints of a short arch. -/
private theorem smooth (m : ℕ) (u : List Forest) (hu : weight u=m+2) :
    glued u (nested m++[.nil,.nil]) ↔ glued (wrap 1 u) (nested (m+1)++nested 2) := by
  let a := 2*m+1
  let b := 2*m+2
  let h := 2*m+5
  let E : Set (ℕ×ℕ) := edges u 1∪edges (nested m) 1∪{(2*m+3,2*m+4)}
  have inner : edges u 1∪edges (nested m++[.nil,.nil]) 1=E∪{(a,b)} := by
    rw [edges_append,weight_nested]
    have pp : edges [.nil,.nil] (1+2*m)={(a,b),(2*m+3,2*m+4)} := by
      ext ⟨x,y⟩;simp [edges,fromRoots,topEdges,Forest.size,a,b];omega
    rw [pp];ext z;simp [E]
  have outer : edges (wrap 1 u) 0∪edges (nested (m+1)++nested 2) 0=E∪{(0,a),(b,h),(0,h)} := by
    rw [wrap_edges,hu,edges_append,weight_nested]
    change _∪(edges (wrap 1 (nested m)) 0∪edges (nested 2) _)=_
    rw [wrap_edges,weight_nested]
    have nn : edges (nested 2) (0+2*(m+1))={(b,h),(2*m+3,2*m+4)} := by
      ext ⟨x,y⟩;simp [nested,wrap,edges,fromRoots,topEdges,Forest.size,b,h];omega
    rw [nn]
    have eh : 0+2*(m+2)+1=h := by dsimp [h];omega
    simp only [eh,Nat.zero_add,show 2*m+1=a by rfl]
    ext z;simp [E];tauto
  have bounds (x y : ℕ) (e : (x,y)∈E) : 0<x ∧ x<h ∧ 0<y ∧ y<h := by
    rcases e with (e|e)|e
    · have hh := top_bounds e;rw [size_from,hu] at hh;dsimp [h];omega
    · have hh := top_bounds e;rw [size_from,weight_nested] at hh;dsimp [h];omega
    · obtain ⟨rfl,rfl⟩ := Prod.mk.inj (Set.mem_singleton_iff.mp e);dsimp [h];omega
  have sub := subdivision E 0 h a b (by dsimp [a];omega) (by dsimp [a,b];omega)
    (by dsimp [b,h];omega) bounds
  rw [shifted_glue];unfold glued
  rw [inner,outer,hu,weight_wrap,hu]
  have bound : 2*(m+2)+1=h := by dsimp [h];omega
  rw [bound];apply sub.trans
  constructor
  · intro f x y hx hy;apply f <;> dsimp [h] at * <;> omega
  · intro f x y hx hy;apply f <;> dsimp [h] at * <;> omega

private theorem doubled_glue (m : ℕ) (s : List Forest) (hw : weight s=m+2) :
    s∈doubled m ↔ glued s (wrap m [.nil,.nil]) := by
  rw [doubled_iff m s 0,and_iff_right hw]
  simp only [connectedWith,glued,interval,Nat.zero_le,true_and,Nat.zero_add,hw,pair_edges]

private theorem usual_glue (k : ℕ) (s : List Forest) (hw : weight s=k+1) :
    s∈layouts k ↔ glued s (nested (k+1)) := by
  rw [mem_layouts_iff k s 0,and_iff_right hw]
  simp only [connectedAt,glued,interval,Nat.zero_le,true_and,Nat.zero_add,hw,nested_edges]

/-- Insert the additional top arch after moving the cut to the two short bottom arches. -/
def expandMarked (m : ℕ) (s : List Forest) :=
  unturn (unturn (wrap 1 (unturn^[m] s)))

def removeOuter : List Forest → List Forest
  | [t] => t.roots
  | _ => []

def recoverMarked (m : ℕ) (s : List Forest) :=
  turn^[m] (removeOuter (turn (turn s)))

private theorem undo_iter (m : ℕ) (s : List Forest) :
    turn^[m] (unturn^[m] s)=s ∧ unturn^[m] (turn^[m] s)=s := by
  induction m generalizing s with
  | zero => exact ⟨rfl,rfl⟩
  | succ m ih =>
    constructor
    · rw [Function.iterate_succ_apply',Function.iterate_succ_apply,(ih _).1,turn_unturn]
    · rw [Function.iterate_succ_apply',Function.iterate_succ_apply,(ih _).2,unturn_turn]

private theorem recover_expand (m : ℕ) (s : List Forest) : recoverMarked m (expandMarked m s)=s := by
  simp only [recoverMarked,expandMarked,turn_unturn,wrap,removeOuter,roots_from]
  exact (undo_iter m s).1

private theorem expand_recover (m : ℕ) (s : List Forest) (hw : 2≤weight s) (hs : secondShort s=1) :
    expandMarked m (recoverMarked m s)=s := by
  have h := (second_rotated s hw).mp hs
  obtain ⟨t,ht⟩ := List.length_eq_one_iff.mp h
  have e : wrap 1 (removeOuter (turn (turn s)))=turn (turn s) := by
    rw [ht];simp [wrap,removeOuter]
  simp only [expandMarked,recoverMarked,(undo_iter ..).2,e,unturn_turn]

private theorem expand_weight (m : ℕ) (s : List Forest) : weight (expandMarked m s)=weight s+1 := by
  simp only [expandMarked,weight_unturn,weight_wrap,iter_unturn_weight]

private theorem expand_iff (m : ℕ) (s : List Forest) (hw : weight s=m+2) :
    s∈doubled m ↔ expandMarked m s∈layouts (m+2) ∧ secondShort (expandMarked m s)=1 := by
  let b := wrap m [.nil,.nil]
  let u := unturn^[m] s
  have hb : weight s=weight b := by rw [hw,weight_wrap,show weight [.nil,.nil]=2 by rfl,Nat.add_comm]
  have hu : weight u=m+2 := (iter_unturn_weight m s).trans hw
  have ht : weight (expandMarked m s)=(m+2)+1 := by rw [expand_weight,hw]
  have hs : secondShort (expandMarked m s)=1 := by
    apply (second_rotated _ (by omega)).mpr
    simp [expandMarked,wrap]
  rw [and_iff_left hs,usual_glue _ _ ht,doubled_glue _ _ hw]
  have hh := iter_unturn_glued m s b hb
  change glued s b ↔ _
  rw [hh,show unturn^[m] b=nested m++[.nil,.nil] from unwind m _]
  change glued u (nested m++[.nil,.nil]) ↔ _
  rw [smooth m u hu]
  have hr : weight (expandMarked m s)=weight (nested (m+3)) := by rw [ht,weight_nested]
  have h₁ := glued_turn (expandMarked m s) (nested (m+3)) hr
  have h₂ := glued_turn (turn (expandMarked m s)) (turn (nested (m+3))) (by simpa only [weight_turn] using hr)
  rw [h₁,h₂,turned_rainbow]
  simp only [expandMarked,turn_unturn,u]

/-- The source conjecture as a bijection between the two actual enumerations. -/
theorem marked_permutation (m : ℕ) :
    ((doubled m).map (expandMarked m)).Perm
      ((layouts (m+2)).filter fun t => secondShort t==1) := by
  have inj : Function.Injective (expandMarked m) := fun a b h =>
    (recover_expand m a).symm.trans ((congrArg (recoverMarked m) h).trans (recover_expand m b))
  apply (List.perm_ext_iff_of_nodup ((nodup_doubled m).map inj) ((nodup_layouts _).filter _)).mpr
  intro t
  simp only [List.mem_map,List.mem_filter,beq_iff_eq]
  constructor
  · rintro ⟨s,hs,rfl⟩
    exact (expand_iff m s (weight_doubled m hs)).mp hs
  · rintro ⟨hm,hs⟩
    have hw := weight_layout _ hm
    have e := expand_recover m t (by omega) hs
    have wr := expand_weight m (recoverMarked m t);rw [e] at wr
    refine ⟨recoverMarked m t,?_,e⟩
    apply (expand_iff m _ (by omega)).mpr
    simpa only [e] using And.intro hm hs

theorem ford_subset (m : ℕ) : (doubled m).length =
    ((layouts (m+2)).filter fun t => secondShort t==1).length := by
  simpa using (marked_permutation m).length_eq

private lemma second_bit (t : List Forest) : secondShort t=0 ∨ secondShort t=1 := by
  cases t with
  | nil => exact Or.inl rfl
  | cons a r => cases a with
    | nil => exact Or.inl rfl
    | node b f => cases b <;> simp [secondShort,firstShort,roots,rootLeaf]

theorem ford_weighted (m : ℕ) : ((doubled m).length:ℤ)=
    ∑ k∈Finset.Icc 2 ((m+4)/2),fordTriangle (m+2) k*((k-1:ℕ):ℤ) := by
  rw [ford_subset,←marked_triangle]
  induction layouts (m+2) with
  | nil => simp
  | cons h t ih =>
    rcases second_bit h with eq|eq <;> simp [eq,ih] <;> ring

end Conjectures.SemiMeander
