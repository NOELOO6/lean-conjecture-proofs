/-
First occurrences of partition weights

Does the order of first appearances of partition weights define an involution, and which
neighbors are exchanged?

The order in which the binary codes first represent each partition weight is an
involution. It exchanges the adjacent pair (2k−1, 2k) precisely when 2a² ≤ k ≤ 2a²+2a for
some integer a ≥ 0, and fixes all other indices. This proves both of Karttunen’s
conjectures by comparing the minimum codes for consecutive weights.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A227370.md
-/

module

public import Conjectures.A227368
public import Mathlib.Data.Nat.Nth

/-! # Order of first occurrences of binary partition weights -/

@[expose] public section
namespace Conjectures.PartitionCodes

/-- The weight occupying position n when the minimum codes for all
partition weights are put in increasing order. The empty partition
has code zero. -/
noncomputable def firstWeight (n : Nat) : Nat :=
  sInf {m | minimumCode m=Nat.nth (fun v => v∈Set.range minimumCode) n}

/-- The even endpoint of the pair containing m is m+m%2. -/
def exchange (m : Nat) : Nat :=
  if m=0 then 0 else if (Nat.sqrt (m+m%2))%2=0 then
    if m%2=1 then m+1 else m-1
  else m

private def pad (s : Nat) (xs : List Bool) := List.replicate s true ++ xs
private def group (s : Nat) (xs : List Bool) := pad s (false::xs)
private def stays (s : Nat) := List.replicate s false
private def turn (old : Bool) (s : Nat) := if s%2=0 then old else !old

private theorem gain_pad (s c : Nat) (xs : List Bool) : gain c (pad s xs)=gain (c+s) xs := by
  induction s generalizing c with
  | zero => simp [pad]
  | succ s ih =>
    simp only [pad,List.replicate_succ,List.cons_append,gain]
    change gain (c+1) (pad s xs)=_
    rw [ih,show c+1+s=c+(s+1) by omega]

private theorem gain_zeros (s c : Nat) : gain c (stays s)=c*s := by
  induction s with
  | zero => simp [stays,gain]
  | succ s ih => change c+gain c (stays s)=_; rw [ih]; ring

private theorem len_pad (s : Nat) (xs : List Bool) : (pad s xs).length=s+xs.length := by simp [pad]
private theorem len_group (s : Nat) (xs : List Bool) : (group s xs).length=s+xs.length+1 := by simp [group,len_pad]; omega

private theorem pad_add (s t : Nat) (xs : List Bool) : pad (s+t) xs=pad s (pad t xs) := by
  unfold pad
  rw [List.replicate_add s t,List.append_assoc]

private theorem prefix_apply (s acc : Nat) (old : Bool) (xs : List Bool) :
    appendMoves acc old (pad s xs)=
      appendMoves (appendMoves acc old (pad s [])) (turn old s) xs := by
  induction s generalizing acc old with
  | zero => simp [pad,turn,appendMoves]
  | succ s ih =>
    have t : turn (!old) s=turn old (s+1) := by
      dsimp [turn]; split_ifs <;> simp_all <;> omega
    change appendMoves (2*acc+(!old).toNat) (!old) (pad s xs)=
      appendMoves (appendMoves (2*acc+(!old).toNat) (!old) (pad s [])) _ xs
    rw [ih,t]

private theorem head_order (s acc : Nat) (old : Bool) (xs ys : List Bool)
    (len : xs.length=ys.length) : if turn old s=false then
      appendMoves acc old (group s xs)< appendMoves acc old (pad s (true::ys))
    else appendMoves acc old (pad s (true::ys))< appendMoves acc old (group s xs) := by
  simp only [group]
  rw [prefix_apply s acc old (false::xs),prefix_apply s acc old (true::ys)]
  generalize appendMoves acc old (pad s [])=a
  cases hb : turn old s <;> simp only [appendMoves,afterBit,Bool.false_eq_true,if_false,
    if_true,Bool.not_false,Bool.not_true,Bool.toNat_false,Bool.toNat_true,Nat.add_zero,Bool.true_eq_false]
  · have b := (code_bounds (2*a) false xs).2
    rw [len] at b
    exact b.trans_le (code_bounds (2*a+1) true ys).1
  · have b := (code_bounds (2*a) false ys).2
    rw [← len] at b
    exact b.trans_le (code_bounds (2*a+1) true xs).1

private theorem run_prefix (s : Nat) (xs : List Bool) (len : s≤ xs.length) :
    (∃ t< s, ∃ ys, xs=group t ys) ∨ ∃ ys, xs=pad s ys := by
  induction s generalizing xs with
  | zero => exact Or.inr ⟨xs,by simp [pad]⟩
  | succ s ih =>
    cases xs with
    | nil => simp at len
    | cons b bs =>
      cases b
      · exact Or.inl ⟨0,by omega,bs,by simp [group,pad]⟩
      · obtain prior|all := ih bs (by simpa using len)
        · obtain ⟨t,lt,ys,eq⟩ := prior
          exact Or.inl ⟨t+1,by omega,ys,by rw [eq]; rfl⟩
        · obtain ⟨ys,eq⟩ := all
          exact Or.inr ⟨ys,by rw [eq]; rfl⟩

private theorem start_after {s t : Nat} (hs : s< t) (xs : List Bool) :
    pad t xs=pad s (true::pad (t-(s+1)) xs) := by
  calc
    pad t xs=pad (s+(1+(t-(s+1)))) xs := by congr 1; omega
    _ = _ := by rw [pad_add,pad_add]; rfl

/-- Any word at or before a zero-branch has its first repeat at
another zero-branch no later than that one. -/
private theorem before_group (s acc : Nat) (old : Bool) (xs ys : List Bool)
    (zero : turn old s=false) (len : ys.length=(group s xs).length)
    (le : appendMoves acc old ys≤ appendMoves acc old (group s xs)) :
    ∃ t≤ s, ∃ zs, ys=group t zs ∧ turn old t=false := by
  have ly := len_group s xs
  obtain pr|all := run_prefix (s+1) ys (by omega)
  · obtain ⟨t,lt,z,rfl⟩ := pr
    refine ⟨t,by omega,z,rfl,?_⟩
    by_cases same : t=s
    · simpa [same] using zero
    have gt : t< s := by omega
    have hd := start_after gt (false::xs)
    change pad s (false::xs)=_ at hd
    change appendMoves acc old (group t z)≤ appendMoves acc old (pad s (false::xs)) at le
    rw [hd] at le
    have llen : z.length=(pad (s-(t+1)) (false::xs)).length := by
      rw [len_group,len_group] at len
      rw [len_pad]
      simp only [List.length_cons]
      omega
    have ord := head_order t acc old z _ llen
    cases ob : turn old t <;> simp_all
    omega
  · obtain ⟨z,rfl⟩ := all
    have alt : pad (s+1) z=pad s (true::z) := by rw [pad_add]; rfl
    rw [alt] at le
    have llen : xs.length=z.length := by rw [len_pad,len_group] at len; omega
    have hd := head_order s acc old xs z llen
    rw [if_pos zero] at hd
    omega

private theorem counts' (xs : List Bool) : xs.count false+xs.count true=xs.length := by
  induction xs with
  | nil => simp
  | cons b xs ih => cases b <;> simp <;> omega

private theorem score_bound (c : Nat) (xs : List Bool) :
    gain c xs≤(c+xs.count true)*xs.count false := by
  induction xs generalizing c with
  | nil => simp [gain]
  | cons b xs ih =>
    cases b <;> simp [gain]
    · nlinarith only [ih c,Nat.zero_le (xs.count true)]
    · nlinarith only [ih (c+1)]

private def base (h e : Nat) := (h+1)*(h+e+1)

private theorem rectangle_bounds (h e a b : Nat) (he : e≤1) :
    (a+b=2*h+e → a*b≤ h*(h+e)) ∧
    (a+b+1=2*h+e → a*b+h≤ h*(h+e)) := by
  have prod0 (x : ℤ) : 0≤ x*(x-1) := by
    by_cases hx : 0< x
    · exact mul_nonneg (by omega) (by omega)
    · exact mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  constructor <;> intro sum <;> zify at he sum ⊢ <;>
    rcases (show (e:ℤ)=0 ∨ (e:ℤ)=1 by omega) with eq|eq <;>
    rw [eq] at sum ⊢ <;>
    have ax := congrArg ((a:ℤ)*·) sum <;>
    nlinarith only [sum,ax,sq_nonneg ((a:ℤ)-h),prod0 ((a:ℤ)-h),prod0 ((h:ℤ)-a)]

private theorem mass_group (s : Nat) (xs : List Bool) :
    (partitionData (group s xs)).2=(group s xs).length+1+s+gain s xs := by
  have v := (partition_gain (group s xs) 0).2
  simpa [group,gain_pad,gain,Nat.add_assoc] using v

private theorem cap_one {h e s : Nat} (xs : List Bool) (he : e≤1)
    (len : (group s xs).length=2*h+e+1) :
    (partitionData (group s xs)).2≤ base h e+s+1 := by
  have bound := score_bound s xs
  have sz := counts' xs
  rw [len_group] at len
  have rect := (rectangle_bounds h e (s+xs.count true) (xs.count false) he).1 (by omega)
  rw [mass_group,len_group,base]
  nlinarith only [bound,rect,len]

private theorem cap_two {h e s j : Nat} (xs : List Bool) (he : e≤1)
    (len : (group s (group j xs)).length=2*h+e+1) :
    (partitionData (group s (group j xs))).2+h≤ base h e+s+1+(s+j) := by
  have bound := score_bound (s+j) xs
  have sz := counts' xs
  rw [len_group,len_group] at len
  have rect := (rectangle_bounds h e (s+j+xs.count true) (xs.count false) he).2 (by omega)
  rw [mass_group,len_group,len_group,base]
  simp only [group,gain_pad,gain]
  nlinarith only [bound,rect,len]

private theorem uniform_least (acc : Nat) (xs : List Bool)
    (le : appendMoves acc false xs≤ appendMoves acc false (stays xs.length)) :
    xs=stays xs.length := by
  induction xs generalizing acc with
  | nil => rfl
  | cons b xs ih =>
    change appendMoves (2*acc+(afterBit false b).toNat) (afterBit false b) xs ≤
      appendMoves (2*acc) false (stays xs.length) at le
    cases b
    · exact congrArg (false::·) (ih (2*acc) le)
    · have first := (code_bounds (2*acc+1) true xs).1
      have second := (code_bounds (2*acc) false (stays xs.length)).2
      simp only [stays,List.length_replicate] at second
      exact False.elim ((not_lt_of_ge (le.trans' first)) second)

private theorem peel_le (s : Nat) (xs ys : List Bool) (odd : s%2=1)
    (le : code (group s xs)≤ code (group s ys)) :
    appendMoves (2*appendMoves 1 true (pad s [])) false xs≤
    appendMoves (2*appendMoves 1 true (pad s [])) false ys := by
  change appendMoves 1 true (pad s (false::xs))≤ appendMoves 1 true (pad s (false::ys)) at le
  rw [prefix_apply s 1 true (false::xs),prefix_apply s 1 true (false::ys)] at le
  simpa [turn,odd,appendMoves,afterBit] using le

private theorem earlier_group {h e s : Nat} (xs ys : List Bool) (he : e≤1) (odd : s%2=1)
    (len : (group s xs).length=2*h+e+1) (ly : ys.length=2*h+e+1)
    (le : code ys≤ code (group s xs)) :
    (partitionData ys).2< base h e+s ∨
    ∃ zs, ys=group s zs ∧
      appendMoves (2*appendMoves 1 true (pad s [])) false zs≤
      appendMoves (2*appendMoves 1 true (pad s [])) false xs := by
  obtain ⟨t,lt,z,rfl,zt⟩ := before_group s 1 true xs ys (by simp [turn,odd]) (by omega) le
  by_cases eq : t=s
  · subst t
    exact Or.inr ⟨z,rfl,peel_le s z xs odd le⟩
  · left
    have p : t%2=1 := by by_contra! no; simp [turn,show t%2=0 by omega] at zt
    have H := cap_one z he ly
    omega

private def topTail (h e s : Nat) := pad (h-s) (stays (h+e))
private def runnerTail (h e s : Nat) := group (h-1-s) (true::stays (h+e-1))

private theorem top_data {h e s : Nat} (hs : s≤ h) :
    (group s (topTail h e s)).length=2*h+e+1 ∧
      (partitionData (group s (topTail h e s))).2=base h e+s+1 := by
  have len : (group s (topTail h e s)).length=2*h+e+1 := by
    simp [len_group,topTail,len_pad,stays]; omega
  refine ⟨len,?_⟩
  rw [mass_group,len,topTail,gain_pad,gain_zeros,show s+(h-s)=h by omega,base]
  ring

private theorem runner_data {h e s : Nat} (hs : s< h) :
    (group s (runnerTail h e s)).length=2*h+e+1 ∧
      (partitionData (group s (runnerTail h e s))).2=base h e+s := by
  have len : (group s (runnerTail h e s)).length=2*h+e+1 := by
    simp [len_group,runnerTail,stays]; omega
  refine ⟨len,?_⟩
  rw [mass_group,len,runnerTail,group,gain_pad]
  simp only [gain,gain_zeros]
  rw [show s+(h-1-s)+1=h by omega,base]
  nlinarith only [Nat.sub_add_cancel (show 1≤ h+e by omega),
    congrArg (h*·) (Nat.sub_add_cancel (show 1≤ h+e by omega)),show s+(h-1-s)+1=h by omega]

private theorem group_witnesses {h e s : Nat} (he : e≤1) (hs : 0< s) (small : s≤ h) :
    ∃ xs ys : List Bool, (group s xs).length=2*h+e+1 ∧
      (partitionData (group s xs)).2=base h e+s ∧
      (group s ys).length=2*h+e+1 ∧ (partitionData (group s ys)).2=base h e+s+1 := by
  have top := top_data (e:=e) small
  by_cases lt : s< h
  · have low := runner_data (e:=e) lt
    exact ⟨_,_,low.1,low.2,top.1,top.2⟩
  have eq : s=h := by omega
  subst s
  let xs := List.replicate e false ++ true::stays (h-1)
  have len : (group h xs).length=2*h+e+1 := by simp [len_group,xs,stays]; omega
  refine ⟨xs,_,len,?_,top.1,top.2⟩
  rw [mass_group,len]
  rcases (show e=0 ∨ e=1 by omega) with rfl|rfl <;>
    simp [xs,gain,gain_zeros,base] <;>
    nlinarith only [Nat.sub_add_cancel (show 1≤ h by omega),
      congrArg ((h+1)*·) (Nat.sub_add_cancel (show 1≤ h by omega))]

private theorem width_of_slot (h e j : Nat) (he : e≤1) (pos : 0< j) (last : j≤ h+e+1) :
    (minimumCode (base h e+j)).size=2*h+e+2 := by
  have p : 1≤ base h e+j := by omega
  have width := minimum_width (base h e+j-1)
  rw [Nat.sub_add_cancel p] at width
  rw [width]
  symm
  apply Nat.eq_sqrt'.mpr
  have sub := Nat.sub_add_cancel p
  unfold base at sub ⊢
  rcases (show e=0 ∨ e=1 by omega) with rfl|rfl <;> constructor <;>
    nlinarith only [pos,last,sub]

private theorem min_exists {m : Nat} (positive : 0< m) :
    ∃ xs : List Bool, (partitionData xs).2=m ∧ code xs=minimumCode m := by
  let word := stays (m-1)
  have area : (partitionData word).2=m := by
    have H := (partition_gain word 0).2
    rw [show gain 0 word=0 by simp [word,gain_zeros]] at H
    have len : word.length=m-1 := by simp [word,stays]
    omega
  exact Nat.sInf_mem (s:={v | ∃ xs : List Bool, (partitionData xs).2=m ∧ code xs=v})
    ⟨_,word,area,rfl⟩

private theorem witness_before {h e j m : Nat} (w : List Bool) (he : e≤1) (pos : 0< j)
    (last : j≤ h+e+1) (weight : (partitionData w).2=m)
    (forbid : ∀ ys : List Bool, ys.length=2*h+e+1 → code ys≤ code w →
      (partitionData ys).2≠base h e+j) :
    minimumCode m < minimumCode (base h e+j) := by
  obtain ⟨ys,hy,rep⟩ := min_exists (m:=base h e+j) (by omega)
  have len := code_size ys
  rw [rep,width_of_slot h e j he pos last] at len
  have lt : code w< code ys := by by_contra! le; exact forbid ys (by omega) le hy
  have le : minimumCode m≤ code w := Nat.sInf_le (s:={v | ∃ xs : List Bool, (partitionData xs).2=m ∧ code xs=v})
    ⟨w,weight,rfl⟩
  exact rep ▸ le.trans_lt lt

private theorem pair_separates {h e s j : Nat} (he : e≤1) (odd : s%2=1) (low : s≤ h)
    (gap : s+1< j) (last : j≤ h+e+1) :
    minimumCode (base h e+s)< minimumCode (base h e+j) ∧
    minimumCode (base h e+s+1)< minimumCode (base h e+j) := by
  obtain ⟨x,y,lx,ax,ly,ay⟩ := group_witnesses (s:=s) he (by omega) low
  have cutoff (tail : List Bool) (len : (group s tail).length=2*h+e+1)
      (ys : List Bool) (sz : ys.length=2*h+e+1) (le : code ys≤ code (group s tail)) :
      (partitionData ys).2≠base h e+j := by
    obtain small|⟨z,rfl,_⟩ := earlier_group tail ys he odd len sz le
    · omega
    · have H := cap_one z he sz
      omega
  exact ⟨witness_before _ he (by omega) last ax (cutoff _ lx),
    witness_before _ he (by omega) last ay (cutoff _ ly)⟩

private theorem pair_ascending {h e s : Nat} (he : e≤1) (odd : s%2=1) (hh : h%2=0)
    (small : s≤ h) : minimumCode (base h e+s)< minimumCode (base h e+s+1) := by
  have lt : s< h := by omega
  obtain ⟨L,A⟩ := runner_data (e:=e) lt
  rw [Nat.add_assoc (base h e) s 1]
  apply witness_before (group s (runnerTail h e s)) he (by omega) (by omega) A
  intro ys len le
  obtain outside|⟨zs,rfl,inside⟩ := earlier_group _ ys he odd L len le
  · omega
  let t := h-1-s
  have tzero : turn false t=false := by simp [turn,show t%2=0 by dsimp [t]; omega]
  change appendMoves _ false zs≤ appendMoves _ false (group t (true::stays (h+e-1))) at inside
  obtain ⟨j,js,z,rfl,_⟩ := before_group t _ false _ zs tzero (by
    rw [len_group] at len L
    change _ = (runnerTail h e s).length
    omega) inside
  have H := cap_two z he len
  dsimp [t] at js
  omega

private theorem top_first {h e s : Nat} (he : e≤1) (odd : s%2=1) (small : s≤ h) (hh : h%2=1) :
    minimumCode (base h e+s+1)< minimumCode (base h e+s) := by
  obtain ⟨L,A⟩ := top_data (e:=e) small
  apply witness_before _ he (by omega) (by omega) A
  intro ys len le equal
  obtain outside|⟨zs,rfl,inside⟩ := earlier_group _ ys he odd L len le
  · omega
  let t := h-s
  let acc := 2*appendMoves 1 true (pad s [])
  have zlen : zs.length=t+(h+e) := by rw [len_group] at len; dsimp [t]; omega
  change appendMoves acc false zs≤ appendMoves acc false (pad t (stays (h+e))) at inside
  obtain pr|all := run_prefix t zs (by omega)
  · obtain ⟨j,js,xs,rfl⟩ := pr
    have parity : j%2=0 := by
      by_contra! no
      have bit : turn false j=true := by simp [turn,no]
      rw [start_after js] at inside
      have lengths : xs.length=(pad (t-(j+1)) (stays (h+e))).length := by
        rw [len_group] at zlen; simp [len_pad,stays]; omega
      have H := head_order j acc false xs _ lengths
      simp [bit] at H
      omega
    have H := cap_two xs he len
    dsimp [t] at js
    omega
  · obtain ⟨xs,rfl⟩ := all
    rw [prefix_apply t acc false xs,prefix_apply t acc false (stays (h+e))] at inside
    have even : t%2=0 := by dsimp [t]; omega
    simp only [turn,even,if_true] at inside
    rw [len_pad] at zlen
    have sz : xs.length=h+e := by omega
    rw [← sz] at inside
    have same := uniform_least _ xs inside
    rw [sz] at same
    rw [same] at equal
    change (partitionData (group s (topTail h e s))).2=base h e+s at equal
    omega

private theorem end_swap (h : Nat) (even : h%2=0) :
    minimumCode (base h 1+(h+2))< minimumCode (base h 1+(h+1)) := by
  let s := h+1
  have odd : s%2=1 := by dsimp [s]; omega
  have len : (group s (stays h)).length=2*h+1+1 := by simp [len_group,stays,s]; omega
  have area : (partitionData (group s (stays h))).2=base h 1+(h+2) := by
    rw [mass_group,len,gain_zeros,base]; dsimp [s]; ring
  apply witness_before _ (by decide : 1≤1) (by omega) (by omega) area
  intro ys sz le equal
  obtain outside|⟨zs,rfl,inside⟩ := earlier_group _ ys (by decide : 1≤1) odd len sz le
  · dsimp [s] at outside; omega
  rw [len_group] at sz
  have size : zs.length=h := by dsimp [s] at sz; omega
  rw [← size] at inside
  have same := uniform_least _ zs inside
  rw [size] at same
  rw [same] at equal
  omega

private def slot (h e j : Nat) :=
  if (h%2=1 ∧ j≤ h+1) ∨ (h%2=0 ∧ e=1 ∧ h< j) then
    if j%2=1 then j+1 else j-1
  else j

private theorem slot_bounds (h e j : Nat) (he : e≤1) (pos : 0< j) (last : j≤ h+e+1) :
    0< slot h e j ∧ slot h e j≤ h+e+1 := by unfold slot; split_ifs <;> omega

private theorem slot_order (h e j : Nat) (he : e≤1) (pos : 0< j) (last : j< h+e+1) :
    minimumCode (base h e+slot h e j)< minimumCode (base h e+slot h e (j+1)) := by
  have small := slot_bounds h e (j+1) he (by omega) (by omega)
  by_cases odd : j%2=1
  · by_cases low : j≤ h
    · rcases Nat.mod_two_eq_zero_or_one h with hh|hh
      · have L := pair_ascending (s:=j) he odd hh low
        have SJ : slot h e j=j := by unfold slot; split_ifs <;> omega
        have SK : slot h e (j+1)=j+1 := by unfold slot; split_ifs <;> omega
        simpa only [SJ,SK,Nat.add_assoc] using L
      · have L := top_first (s:=j) he odd low hh
        have SJ : slot h e j=j+1 := by unfold slot; split_ifs <;> omega
        have SK : slot h e (j+1)=j := by unfold slot; split_ifs <;> omega
        simpa only [SJ,SK,Nat.add_assoc] using L
    · have ej : e=1 := by omega
      have jj : j=h+1 := by omega
      have hh : h%2=0 := by omega
      subst e j
      have SJ : slot h 1 (h+1)=h+2 := by unfold slot; split_ifs <;> omega
      have SK : slot h 1 (h+1+1)=h+1 := by unfold slot; split_ifs <;> omega
      rw [SJ,SK]
      exact end_swap h hh
  · have pair : slot h e j=j ∨ slot h e j=j-1 := by unfold slot; split_ifs <;> omega
    have next : j+1≤ slot h e (j+1) := by unfold slot; split_ifs <;> omega
    have sep := pair_separates (s:=j-1) (j:=slot h e (j+1)) he (by omega) (by omega) (by omega) small.2
    rcases pair with a|a
    · rw [a]; simpa [show base h e+(j-1)+1=base h e+j by omega] using sep.2
    · rw [a]; exact sep.1

private theorem exchange_slot (h e j : Nat) (he : e≤1) (pos : 0< j) (last : j≤ h+e+1) :
    exchange (base h e+j)=base h e+slot h e j := by
  let b := base h e
  have nz : b+j≠0 := by omega
  let x := b+j+(b+j)%2
  have rlo : (h+1)^2≤ x := by
    have be : b=(h+1)^2+(h+1)*e := by dsimp [b,base]; ring
    dsimp [x]; omega
  have rhi : x<(h+3)^2 := by
    have p : (b+j)%2≤1 := by omega
    dsimp [x,b,base] at *
    rcases (show e=0 ∨ e=1 by omega) with rfl|rfl <;> nlinarith only [p,last]
  have r : x.sqrt=if x<(h+2)^2 then h+1 else h+2 := by
    split_ifs with test <;> symm <;> apply Nat.eq_sqrt'.mpr
    · exact ⟨rlo,by convert! test using 1⟩
    · exact ⟨by omega,by convert! rhi using 1⟩
  have bmod : b%2=if e=0 ∧ h%2=0 then 1 else 0 := by
    dsimp [b,base]
    rw [Nat.mul_mod]
    rcases (show e=0 ∨ e=1 by omega) with rfl|rfl <;>
      rcases Nat.mod_two_eq_zero_or_one h with hh|hh <;>
      simp [Nat.add_mod,hh]
  have mp : (b+j)%2=if e=0 ∧ h%2=0 then (1+j%2)%2 else j%2 := by
    rw [Nat.add_mod,bmod]; split_ifs <;> omega
  have reach : (h+2)^2≤ x ↔ e=1 ∧ h+2≤ j+j%2 := by
    dsimp [x]
    rw [mp]
    by_cases zero : e=0
    · subst e
      simp only [Nat.zero_ne_one,false_and,iff_false,not_le]
      have c : (if 0=0 ∧ h%2=0 then (1+j%2)%2 else j%2)≤1 := by split_ifs <;> omega
      dsimp [b,base] at *
      nlinarith only [c,last,Nat.zero_le h]
    · have eq : e=1 := by omega
      subst e
      simp only [Nat.one_ne_zero,false_and,if_false,true_and]
      have id : (h+2)^2=b+(h+2) := by dsimp [b,base]; ring
      rw [id]
      omega
  change exchange (b+j)=b+slot h e j
  unfold exchange
  rw [if_neg nz]
  change (if x.sqrt%2=0 then _ else _)=_
  rw [r,mp]
  unfold slot
  by_cases hit : x<(h+2)^2
  · have miss := mt reach.mpr (show ¬(h+2)^2≤ x by omega)
    rw [if_pos hit]
    clear hit reach r rhi rlo mp bmod
    split_ifs <;> omega
  · have atEnd := reach.mp (by omega)
    rw [if_neg hit]
    clear hit reach r rhi rlo mp bmod
    split_ifs <;> omega

/-- Exactly the odd-even pairs (2k−1,2k) with k in A061887 are
interchanged. The range description includes k=0, outside the
positive pairs. -/
theorem active_pairs (k : Nat) : (Nat.sqrt (2*k))%2=0 ↔
    ∃ a : Nat, 2*a^2≤ k ∧ k≤2*a^2+2*a := by
  constructor
  · intro even
    let a := (Nat.sqrt (2*k))/2
    have eq : Nat.sqrt (2*k)=2*a := by dsimp [a]; omega
    obtain ⟨lo,hi⟩ := Nat.eq_sqrt'.mp eq.symm
    exact ⟨a,by nlinarith only [lo],by nlinarith only [hi]⟩
  · rintro ⟨a,lo,hi⟩
    have r : 2*a=Nat.sqrt (2*k) := Nat.eq_sqrt'.mpr ⟨by nlinarith only [lo],by nlinarith only [hi]⟩
    rw [← r]; omega

theorem exchange_involutive : Function.Involutive exchange := by
  intro n
  by_cases z : n=0
  · simp [exchange,z]
  by_cases active : (Nat.sqrt (n+n%2))%2=0
  · by_cases odd : n%2=1
    · have next : n+1+(n+1)%2=n+n%2 := by omega
      have first : exchange n=n+1 := by simp only [exchange,if_neg z,if_pos active,if_pos odd]
      rw [first]
      simp only [exchange,if_neg (show n+1≠0 by omega),next,if_pos active,if_neg (show (n+1)%2≠1 by omega)]
      omega
    · have even : n%2=0 := by omega
      have pos : n-1≠0 := by omega
      have next : n-1+(n-1)%2=n+n%2 := by omega
      simp only [exchange,if_neg z,if_pos active,if_neg odd,if_neg pos,next,
        if_pos (show (n-1)%2=1 by omega)]
      omega
  · simp [exchange,z,active]

private theorem cover (a : Nat) :
    ∃ h e j : Nat, e≤1 ∧ 0< j ∧ j≤ h+e+1 ∧ a+2=base h e+j := by
  induction a with
  | zero => exact ⟨0,0,1,by decide,by decide,by decide,rfl⟩
  | succ a ih =>
    obtain ⟨h,e,j,he,pos,last,eq⟩ := ih
    by_cases inner : j< h+e+1
    · exact ⟨h,e,j+1,he,by omega,by omega,by omega⟩
    · rcases (show e=0 ∨ e=1 by omega) with rfl|rfl
      · refine ⟨h,1,1,by decide,by decide,by omega,?_⟩
        unfold base at eq ⊢
        nlinarith only [eq,show j=h+1 by omega]
      · refine ⟨h+1,0,1,by decide,by decide,by omega,?_⟩
        unfold base at eq ⊢
        nlinarith only [eq,show j=h+2 by omega]

private theorem next_width (h e : Nat) (he : e≤1) :
    (minimumCode (exchange (base h e+(h+e+1)+1))).size=2*h+e+3 := by
  have next (h' e' : Nat) (ep : e'≤1) :
      (minimumCode (exchange (base h' e'+1))).size=2*h'+e'+2 := by
    rw [exchange_slot h' e' 1 ep (by decide) (by omega)]
    obtain ⟨p,q⟩ := slot_bounds h' e' 1 ep (by decide) (by omega)
    exact width_of_slot _ _ _ ep p q
  rcases (show e=0 ∨ e=1 by omega) with rfl|rfl
  · have eq : base h 0+(h+0+1)=base h 1 := by unfold base; ring
    rw [eq,next h 1 (by decide)]
  · have eq : base h 1+(h+1+1)=base (h+1) 0 := by unfold base; ring
    rw [eq,next (h+1) 0 (by decide)]; omega

private theorem empty_minimum : minimumCode 0=0 := by
  unfold minimumCode
  have no : {v | ∃ xs : List Bool, (partitionData xs).2=0 ∧ code xs=v}=(∅:Set Nat) := by
    apply Set.eq_empty_iff_forall_notMem.mpr
    rintro _ ⟨xs,h,_⟩
    have eq := (partition_gain xs 0).2
    simp [h] at eq
    omega
  simp [no]

theorem increasing_codes : StrictMono (fun n => minimumCode (exchange n)) := by
  apply strictMono_nat_of_lt_succ
  intro n
  rcases n with _|n
  · have w := minimum_width 0
    simp [exchange,empty_minimum]
    by_contra! bad
    rw [show minimumCode 1=0 by omega] at w
    norm_num at w
  rcases n with _|a
  · have lo := minimum_width 0
    have hi := minimum_width 1
    have e1 : exchange 1=1 := by norm_num [exchange]
    have e2 : exchange 2=2 := by norm_num [exchange]
    change minimumCode (exchange 1)< minimumCode (exchange 2)
    rw [e1,e2]; by_contra! bad
    have c := Nat.size_le_size bad
    norm_num at lo hi
    omega
  obtain ⟨h,e,j,he,p,q,eq⟩ := cover a
  change minimumCode (exchange (a+2))< minimumCode (exchange (a+2+1))
  rw [eq]
  by_cases inner : j< h+e+1
  · rw [exchange_slot h e j he p q,Nat.add_assoc,exchange_slot h e (j+1) he (by omega) (by omega)]
    exact slot_order h e j he p inner
  · have atEnd : j=h+e+1 := by omega
    have lo : (minimumCode (exchange (base h e+j))).size=2*h+e+2 := by
      rw [exchange_slot h e j he p q]
      obtain ⟨a,b⟩ := slot_bounds h e j he p q
      exact width_of_slot _ _ _ he a b
    have hi := next_width h e he
    rw [← atEnd] at hi
    by_contra! bad
    have c := Nat.size_le_size bad
    omega

/-- Ordering the first occurrences gives exactly the adjacent
transpositions specified in A227370. -/
theorem permutation_formula (n : Nat) : firstWeight n=exchange n := by
  let f (k : Nat) := minimumCode (exchange k)
  have sm : StrictMono f := increasing_codes
  have ran : Set.range f=Set.range minimumCode := by
    ext v
    constructor
    · rintro ⟨k,rfl⟩; exact ⟨exchange k,rfl⟩
    · rintro ⟨k,rfl⟩
      exact ⟨exchange k,by simp [f,exchange_involutive k]⟩
  let p (v : Nat) := v∈Set.range minimumCode
  have inf : (Set.ofPred p).Infinite := by
    change (Set.range minimumCode).Infinite
    rw [← ran]
    exact Set.infinite_range_of_injective sm.injective
  have ordered : f=Nat.nth p := (sm.range_inj (Nat.nth_strictMono inf)).mp
    (ran.trans (Nat.range_nth_of_infinite inf).symm)
  have inj : Function.Injective minimumCode := by
    intro a b eq
    have v : f (exchange a)=f (exchange b) := by simpa [f,exchange_involutive a,exchange_involutive b] using eq
    exact exchange_involutive.injective (sm.injective v)
  change sInf {m | minimumCode m=Nat.nth p n}=exchange n
  rw [← ordered]
  have singleton : {m | minimumCode m=f n}={exchange n} := by
    ext m
    exact inj.eq_iff
  simp [singleton]

theorem firstWeight_involutive : Function.Involutive firstWeight := by
  intro n; rw [permutation_formula,permutation_formula,exchange_involutive n]

end Conjectures.PartitionCodes
