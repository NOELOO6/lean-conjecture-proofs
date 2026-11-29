/-
Minimum binary codes for integer partitions

How many binary digits are needed by the first code representing each partition weight?

Bondyboy2001 and ivillar previously formalized the bit-width conjecture in the
LeftToSolve registry. The smallest binary code for a partition of size n+1 has exactly
⌊√(4n+1)⌋ bits. At each bit the algorithm tests whether appending zero leaves a feasible
partition sum. The proof shows that the admissible sums for fixed counts of bit changes
and repetitions form a complete integer interval, and that this greedy choice gives the
least integer code.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A227368.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Data.Nat.Sqrt
public import Mathlib.Data.Nat.Size
public import Mathlib.Order.Lattice.Nat

/-! # Minimum binary run-length encodings of partitions in OEIS A227368
-/

@[expose] public section
namespace Conjectures.PartitionCodes

/-- A positive binary integer begins in 1. Each remaining symbol
records whether the next bit changes. -/
def afterBit (previous change : Bool) := if change then !previous else previous

def appendMoves (acc : Nat) (previous : Bool) : List Bool → Nat
  | [] => acc
  | x::xs => let b := afterBit previous x; appendMoves (2*acc+b.toNat) b xs

def code := appendMoves 1 true

/-- Scan from the least significant end. A longer run increments
the current part; crossing a boundary adds the current part again.
The pair stores the current part and the sum of the parts. -/
def partitionData : List Bool → Nat × Nat
  | [] => (1,1)
  | true::xs => let v := partitionData xs; (v.1,v.2+v.1)
  | false::xs => let v := partitionData xs; (v.1+1,v.2+1)

noncomputable def minimumCode (m : Nat) : Nat :=
  sInf {v | ∃ xs : List Bool, (partitionData xs).2=m ∧ code xs=v}

def gain (c : Nat) : List Bool → Nat
  | [] => 0
  | true::xs => gain (c+1) xs
  | false::xs => c+gain c xs

theorem partition_gain (xs : List Bool) (c : Nat) :
    (partitionData xs).1=xs.count false+1 ∧
    (partitionData xs).2+c*xs.count false=xs.length+1+gain c xs := by
  induction xs generalizing c with
  | nil => simp [partitionData,gain]
  | cons a xs ih =>
    cases a <;> simp only [partitionData,gain,List.count_cons,List.length_cons]
    · obtain ⟨x,y⟩ := ih c
      simp at *
      constructor <;> nlinarith only [x,y]
    · obtain ⟨x,y⟩ := ih (c+1)
      simp at *
      constructor <;> nlinarith only [x,y]

theorem gain_append (c : Nat) (xs ys : List Bool) :
    gain c (xs++ys)=gain c xs+gain (c+xs.count true) ys := by
  induction xs generalizing c with
  | nil => simp [gain]
  | cons a xs ih =>
    cases a <;> simp [gain,ih,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

private theorem gain_stays (c d : Nat) : gain c (List.replicate d false)=c*d := by
  induction d with
  | zero => simp [gain]
  | succ d ih => simp [List.replicate_succ,gain,ih,Nat.mul_succ,Nat.add_comm]

private theorem gain_switches (c d : Nat) : gain c (List.replicate d true)=0 := by
  induction d generalizing c with
  | zero => simp [gain]
  | succ d ih => simp [List.replicate_succ,gain,ih]

private theorem counts (xs : List Bool) : xs.count false+xs.count true=xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases x <;> simp <;> omega

private theorem gain_bounds (c : Nat) (xs : List Bool) :
    c*xs.count false ≤ gain c xs ∧ gain c xs ≤ (c+xs.count true)*xs.count false := by
  induction xs generalizing c with
  | nil => simp [gain]
  | cons a xs ih =>
    cases a <;> simp [gain]
    · obtain ⟨h,j⟩ := ih c
      constructor <;> nlinarith only [h,j,Nat.zero_le (xs.count true)]
    · obtain ⟨h,j⟩ := ih (c+1)
      constructor <;> nlinarith only [h,j,Nat.zero_le (xs.count false)]

/-- A rectangle with w switches and z stays realizes every inversion
count from zero through w*z. -/
private theorem fill (w z c x : Nat) (hx : x≤w*z) :
    ∃ xs : List Bool, xs.length=w+z ∧ gain c xs=c*z+x := by
  induction w generalizing c x with
  | zero =>
    have h : x=0 := by simpa using hx
    exact ⟨List.replicate z false,by simp,by simp [gain_stays,h]⟩
  | succ w ih =>
    by_cases part : z ≤ x
    · obtain ⟨xs,len,v⟩ := ih (c+1) (x-z) (by nlinarith [Nat.sub_add_cancel part])
      exact ⟨true::xs,by simp [len]; omega,by simp [gain,v]; nlinarith [Nat.sub_add_cancel part]⟩
    · have le : x≤z := by omega
      refine ⟨List.replicate (z-x) false ++ [true] ++ List.replicate x false ++ List.replicate w true,?_,?_⟩
      · simp; omega
      · simp [gain_append,gain_stays,gain_switches,gain,List.count_replicate]
        nlinarith [Nat.mul_sub c z x,Nat.sub_add_cancel (Nat.mul_le_mul_left c le)]

def possible (c r u : Nat) : Bool :=
  (List.range (r+1)).any (fun z => decide (c*z≤u ∧ u≤(c+(r-z))*z))

theorem possible_iff (c r u : Nat) : possible c r u=true ↔
    ∃ xs : List Bool, xs.length=r ∧ gain c xs=u := by
  simp only [possible,List.any_eq_true,List.mem_range,decide_eq_true_eq]
  constructor
  · rintro ⟨z,hz,lo,hi⟩
    obtain ⟨xs,len,v⟩ := fill (r-z) z c (u-c*z) (by nlinarith [Nat.sub_add_cancel lo])
    exact ⟨xs,by omega,by omega⟩
  · rintro ⟨xs,rfl,rfl⟩
    have cnt := counts xs
    have b := gain_bounds c xs
    refine ⟨xs.count false,by omega,b.1,?_⟩
    simpa [show xs.length-xs.count false=xs.count true by omega] using b.2

theorem code_bounds (acc : Nat) (previous : Bool) (xs : List Bool) :
    acc*2^xs.length ≤ appendMoves acc previous xs ∧ appendMoves acc previous xs < (acc+1)*2^xs.length := by
  induction xs generalizing acc previous with
  | nil => simp [appendMoves]
  | cons a xs ih =>
    generalize e : afterBit previous a=b
    have bounds := ih (2*acc+b.toNat) b
    simp only [appendMoves,e,List.length_cons,pow_succ]
    cases b <;> simp only [Bool.toNat_false,Bool.toNat_true,Nat.add_zero] at bounds ⊢ <;> constructor <;> nlinarith only [bounds.1,bounds.2,Nat.zero_le (2^xs.length)]

theorem code_size (xs : List Bool) : (code xs).size=xs.length+1 := by
  have b := code_bounds 1 true xs
  change 1*2^xs.length ≤ code xs ∧ code xs < (1+1)*2^xs.length at b
  have lo := Nat.lt_size.mpr (show 2^xs.length ≤ code xs by omega)
  have hi := Nat.size_le.mpr (show code xs < 2^(xs.length+1) by rw [pow_succ]; omega)
  omega

def price (c : Nat) (sw : Bool) := if sw then 0 else c
def advance (c : Nat) (sw : Bool) := if sw then c+1 else c

private theorem gain_cons (c : Nat) (b : Bool) (xs : List Bool) :
    gain c (b::xs)=price c b+gain (advance c b) xs := by cases b <;> simp [gain,price,advance]

def starts (c r u : Nat) (b : Bool) :=
  decide (price c b ≤ u) && possible (advance c b) r (u-price c b)

theorem starts_iff (c r u : Nat) (b : Bool) : starts c r u b=true ↔
    ∃ xs : List Bool, xs.length=r ∧ gain c (b::xs)=u := by
  rw [starts,Bool.and_eq_true,decide_eq_true_eq,possible_iff]
  simp only [gain_cons]
  constructor
  · rintro ⟨low,xs,len,eq⟩
    exact ⟨xs,len,by omega⟩
  · rintro ⟨xs,len,eq⟩
    exact ⟨by omega,xs,len,by omega⟩

/-- At each step try appending a zero bit. The bounded interval
test decides whether some completion still gives the required sum. -/
def greedy : Nat → Nat → Nat → Bool → List Bool
  | 0,_,_,_ => []
  | r+1,c,u,old =>
    let sw := if starts c r u old then old else !old
    sw::greedy r (advance c sw) (u-price c sw) (afterBit old sw)

private theorem smaller_head (acc : Nat) (xs ys : List Bool) (len : xs.length=ys.length) :
    appendMoves (2*acc) false xs < appendMoves (2*acc+1) true ys := by
  have a := (code_bounds (2*acc) false xs).2
  have b := (code_bounds (2*acc+1) true ys).1
  rw [len] at a
  exact a.trans_le b

theorem greedy_best (r c u : Nat) (old : Bool) (ok : possible c r u=true) :
    (greedy r c u old).length=r ∧ gain c (greedy r c u old)=u ∧
      ∀ (xs : List Bool) (acc : Nat), xs.length=r → gain c xs=u →
        appendMoves acc old (greedy r c u old) ≤ appendMoves acc old xs := by
  induction r generalizing c u old with
  | zero =>
    obtain ⟨xs,len,eq⟩ := (possible_iff ..).mp ok
    have nil := List.length_eq_zero_iff.mp len
    simp [nil,gain] at eq
    subst u
    refine ⟨rfl,rfl,?_⟩
    intro ys acc h _
    rw [List.length_eq_zero_iff.mp h]
    exact le_rfl
  | succ r ih =>
    obtain ⟨xs,len,eq⟩ := (possible_iff ..).mp ok
    cases xs with
    | nil => simp at len
    | cons first tail =>
      have lt : tail.length=r := by simpa using len
      let sw := if starts c r u old then old else !old
      have avail : starts c r u sw=true := by
        by_cases h : starts c r u old=true
        · simp [sw,h]
        · have ready := (starts_iff ..).mpr ⟨tail,lt,eq⟩
          have distinct : first≠old := by rintro rfl; contradiction
          have ff : first = !old := by cases first <;> cases old <;> simp_all
          simpa [sw,h,ff] using ready
      obtain ⟨low,ok'⟩ := Bool.and_eq_true_iff.mp avail
      have low' := decide_eq_true_eq.mp low
      obtain ⟨lg,ag,minimal⟩ := ih (advance c sw) (u-price c sw) (afterBit old sw) ok'
      change (sw::_).length=_ ∧ gain _ (sw::_)=_ ∧ _
      refine ⟨by exact congrArg Nat.succ lg,by rw [gain_cons,ag]; omega,?_⟩
      intro ys acc ly ay
      cases ys with
      | nil => simp at ly
      | cons b bs =>
        have l : bs.length=r := by simpa using ly
        by_cases same : b=sw
        · subst b
          change appendMoves (2*acc+(afterBit old sw).toNat) (afterBit old sw) _ ≤ _
          apply minimal _ _ l
          rw [gain_cons] at ay
          omega
        · have can := (starts_iff ..).mpr ⟨bs,l,ay⟩
          have bits : afterBit old sw=false ∧ afterBit old b=true := by
            by_cases h : starts c r u old=true <;> cases old <;> cases b <;> simp_all [sw,afterBit]
          change appendMoves (2*acc+(afterBit old sw).toNat) (afterBit old sw) _ ≤
            appendMoves (2*acc+(afterBit old b).toNat) (afterBit old b) _
          simp only [bits.1,bits.2,Bool.toNat_false,Bool.toNat_true,Nat.add_zero]
          exact (smaller_head acc _ _ (lg.trans l.symm)).le

/-- The largest partition sum at a fixed width is bounded by the
area of a rectangle whose two side lengths sum to width+1. -/
theorem area_bound (xs : List Bool) : 4*(partitionData xs).2 ≤ (xs.length+2)^2 := by
  have b := (gain_bounds 0 xs).2
  have s := (partition_gain xs 0).2
  simp only [Nat.zero_add,Nat.zero_mul,Nat.add_zero] at b s
  have c := counts xs
  have amgm (f t : Nat) : 4*t*f ≤ (f+t)^2 := by
    zify
    nlinarith [sq_nonneg ((f:ℤ)-(t:ℤ))]
  calc
    4*(partitionData xs).2 ≤ 4*(xs.length+1)+4*(xs.count true)*(xs.count false) := by
      nlinarith only [b,s]
    _ ≤ (xs.length+2)^2 := by
      rw [← c]
      nlinarith only [amgm (xs.count false) (xs.count true)]

private theorem target_width (n : Nat) :
    let L := Nat.sqrt (4*n+1)
    0<L ∧ L≤n+1 ∧ possible 0 (L-1) (n+1-L)=true := by
  let L := Nat.sqrt (4*n+1)
  have pos : 0<L := Nat.sqrt_pos.mpr (by omega)
  have small : L≤n+1 := by
    have h : L<n+2 := Nat.sqrt_lt.mpr (by nlinarith [Nat.zero_le (n*n)])
    omega
  refine ⟨pos,small,?_⟩
  change possible 0 (L-1) (n+1-L)=true
  apply (possible_iff ..).mpr
  have ceil : 4*n+1 < (L+1)^2 := Nat.lt_succ_sqrt' _
  let k := (L-1)/2
  have cases : L=2*k+1 ∨ L=2*k+2 := by dsimp [k]; omega
  rcases cases with h|h
  · have bound : n+1-L ≤ k*k := by nlinarith only [ceil,h,Nat.sub_add_cancel small,congrArg (·^2) (show L+1=2*k+2 by omega)]
    obtain ⟨xs,len,mass⟩ := fill k k 0 _ bound
    exact ⟨xs,by omega,by simpa using mass⟩
  · have bound : n+1-L ≤ (k+1)*k := by nlinarith only [ceil,h,Nat.sub_add_cancel small,congrArg (·^2) (show L+1=2*k+3 by omega)]
    obtain ⟨xs,len,mass⟩ := fill (k+1) k 0 _ bound
    exact ⟨xs,by omega,by simpa using mass⟩

/-- Compute a minimum positive code by trying one bit at a time.
Each bit test examines at most the remaining word length plus one
choices for the number of stays. -/
def fastCode (m : Nat) : Nat :=
  if m=0 then 0 else
    let L := Nat.sqrt (4*(m-1)+1)
    code (greedy (L-1) 0 (m-L) true)

theorem fast_minimum (n : Nat) : minimumCode (n+1)=fastCode (n+1) ∧
    (fastCode (n+1)).size=Nat.sqrt (4*n+1) := by
  let L := Nat.sqrt (4*n+1)
  let xs := greedy (L-1) 0 (n+1-L) true
  obtain ⟨pos,small,can⟩ := target_width n
  obtain ⟨len,eq,least⟩ := greedy_best (L-1) 0 (n+1-L) true can
  change xs.length=L-1 at len
  change gain 0 xs=n+1-L at eq
  have are := (partition_gain xs 0).2
  simp only [Nat.zero_mul,Nat.add_zero] at are
  change 0<L at pos
  change L≤n+1 at small
  have bound : (partitionData xs).2=n+1 := by omega
  have value : fastCode (n+1)=code xs := by simp [fastCode,xs,L]
  have width : (code xs).size=L := by rw [code_size,len]; omega
  rw [value]
  refine ⟨?_,width⟩
  let S := {v | ∃ ys : List Bool, (partitionData ys).2=n+1 ∧ code ys=v}
  have mem : code xs ∈ S := ⟨xs,bound,rfl⟩
  apply Nat.le_antisymm (Nat.sInf_le mem)
  obtain ⟨ys,hy,rep⟩ := Nat.sInf_mem (s:=S) ⟨_,mem⟩
  rw [← rep]
  have lo : L-1 ≤ ys.length := by
    by_contra! under
    have a := area_bound ys
    rw [hy] at a
    have t : ys.length+2 ≤ L := by omega
    have top : L^2 ≤ 4*n+1 := Nat.sqrt_le' _
    have contra := Nat.pow_le_pow_left t 2
    omega
  rcases eq_or_lt_of_le lo with equal|gt
  · have w := (partition_gain ys 0).2
    simp only [Nat.zero_mul,Nat.add_zero,hy] at w
    exact least ys 1 equal.symm (by omega)
  · by_contra! less
    have ord := Nat.size_le_size less.le
    rw [width,code_size] at ord
    omega

theorem minimum_width (n : Nat) : (minimumCode (n+1)).size=Nat.sqrt (4*n+1) := by
  obtain ⟨eq,h⟩ := fast_minimum n
  rwa [eq]

end Conjectures.PartitionCodes
