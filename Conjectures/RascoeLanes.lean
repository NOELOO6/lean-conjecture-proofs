module

public import Conjectures.RascoeRuns

/-! # Encoding ascent and descent run endpoints

A lane marks the last position of each run. At time t the number of
marks seen is the number of complete runs of that lane. Comparing the
two lane prefixes is equivalent to comparing every pair of endpoints.
-/
@[expose] public section
namespace Conjectures.Rascoe
noncomputable section

def lane : List ℕ → List Bool
  | [] => []
  | n::l => rep false n++true::lane l

@[simp] theorem lane_len (l : List ℕ) : (lane l).length=total l := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [lane,rep,ih,List.count_replicate];omega

@[simp] theorem lane_count (l : List ℕ) : (lane l).count true=l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [lane,rep,ih,List.count_replicate]

def parse (a : ℕ) : List Bool → List ℕ
  | [] => []
  | false::w => parse (a+1) w
  | true::w => a::parse 0 w

theorem parse_rep (a n : ℕ) (w : List Bool) : parse a (rep false n++w)=parse (a+n) w := by
  induction n generalizing a with
  | zero => simp [rep]
  | succ n ih => change parse (a+1) (rep false n++w)=_;rw [ih];congr 1;omega

theorem parse_lane (l : List ℕ) : parse 0 (lane l)=l := by
  induction l with
  | nil => rfl
  | cons n l ih => simp [lane,parse_rep,parse,ih]

theorem lane_inj : Function.Injective lane := by
  intro a b h;simpa only [parse_lane] using congrArg (parse 0) h

theorem lane_parse (a : ℕ) (w : List Bool) : lane (parse a (w++[true]))=rep false a++w++[true] := by
  induction w generalizing a with
  | nil => simp [parse,lane]
  | cons b w ih =>
    cases b with
    | false =>
      simp only [List.cons_append,parse,ih]
      simp [rep,List.replicate_succ',List.append_assoc]
    | true => simp [parse,lane,ih,rep,List.append_assoc]

theorem lane_ends (l : List ℕ) (h : l≠[]) : (lane l).getLast?=some true := by
  induction l with
  | nil => contradiction
  | cons a l ih =>
    by_cases e : l=[]
    · simp [e,lane]
    · have endh:=ih e
      have ne : lane l≠[] := by intro q;simp [q] at endh
      simp [lane,endh,List.getLast?_cons_of_ne_nil ne]

theorem lane_peel (l : List ℕ) (h : l≠[]) : (lane l).dropLast++[true]=lane l := by
  obtain ⟨v,ev⟩:=List.getLast?_eq_some_iff.mp (lane_ends l h)
  simp [ev]

theorem taken_endpoint (l : List ℕ) (i t : ℕ) (hi : i≤l.length) :
    i ≤ ((lane l).take t).count true ↔ total (l.take i) ≤ t := by
  induction l generalizing i t with
  | nil => simp_all
  | cons a l ih =>
    cases i with
    | zero => simp
    | succ i =>
      have hl : i≤l.length := by simpa using hi
      by_cases ht : t ≤ a
      · have eqn : (lane (a::l)).take t=rep false t := by
          simp [lane,rep,List.take_append,List.take_replicate,min_eq_left ht,Nat.sub_eq_zero_of_le ht]
        simp [eqn,rep,List.count_replicate];omega
      · have hle : a+1≤t := by omega
        obtain ⟨s,rfl⟩:=Nat.exists_eq_add_of_le hle
        have eqn : (lane (a::l)).take (a+1+s)=rep false a++true::(lane l).take s := by
          simp [lane,rep,List.take_append,List.take_replicate,min_eq_right (by omega : a≤a+1+s),
            show a+1+s-a=s+1 by omega]
        have prior:=ih i s hl
        simp [eqn,rep,List.count_replicate] at *;omega

theorem marks_iff (u d : List ℕ) (len : u.length=d.length) :
    (∀ t : ℕ, ((lane u).take t).count true ≤ ((lane d).take t).count true) ↔
    ∀ j : ℕ, total (d.take j) ≤ total (u.take j) := by
  constructor
  · intro h j
    let i:=min j u.length
    have hi : i≤u.length:=Nat.min_le_right .. 
    have eu : u.take j=u.take i := by simp [i]
    have ed : d.take j=d.take i := by simp [i,len]
    rw [eu,ed]
    apply (taken_endpoint d i _ (len ▸ hi)).mp
    exact ((taken_endpoint u i _ hi).mpr le_rfl).trans (h _)
  · intro h t
    let i:=((lane u).take t).count true
    have hi : i≤u.length := by
      rw [←lane_count];exact (List.take_sublist ..).count_le true
    apply (taken_endpoint d i t (len ▸ hi)).mpr
    exact (h i).trans ((taken_endpoint u i t hi).mp le_rfl)

end
end Conjectures.Rascoe
