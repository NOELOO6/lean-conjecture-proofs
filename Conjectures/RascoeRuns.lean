module

public import Conjectures.RascoeMotzkin

/-! # Dyck paths in run coordinates

A nonempty Dyck path begins with an ascent and ends with a descent.
Its successive positive up- and down-run lengths determine it uniquely.
The lowest vertex of each down-run is its endpoint.
-/
@[expose] public section
namespace Conjectures.Rascoe
noncomputable section

abbrev Runs := List (ℕ × ℕ)

def sign (b : Bool) : ℤ := if b then 1 else -1

def height (w : List Bool) : ℤ := (w.map sign).sum

@[simp] theorem height_nil : height []=0 := rfl
@[simp] theorem height_cons (b : Bool) (w : List Bool) : height (b::w)=sign b+height w := rfl
@[simp] theorem height_append (w t : List Bool) : height (w++t)=height w+height t := by simp [height]

def valid (z : ℤ) : List Bool → Prop
  | [] => 0≤z
  | b::w => 0≤z ∧ valid (z+sign b) w

theorem valid_start {z : ℤ} {w : List Bool} (hw : valid z w) : 0≤z := by cases w <;> simp_all [valid]

theorem valid_prefix (z : ℤ) (w : List Bool) :
    valid z w ↔ ∀ i : ℕ, 0 ≤ z+height (w.take i) := by
  induction w generalizing z with
  | nil => simp [valid]
  | cons b w ih =>
    rw [valid,ih];constructor
    · rintro ⟨hz,h⟩ i;cases i with
      | zero => simpa using hz
      | succ i => simpa [add_assoc] using h i
    · intro h;exact ⟨by simpa using h 0, fun i => by simpa [add_assoc] using h (i+1)⟩

def peaks (z : ℤ) : List Bool → ℤ
  | [] => 0
  | b::w => (if b=true ∧ w.head?=some false then z+1 else 0) + peaks (z+sign b) w

def rep (b : Bool) (n : ℕ) := List.replicate n b

def bits : Runs → List Bool
  | [] => []
  | (u,d)::r => rep true (u+1) ++ rep false (d+1) ++ bits r

def total (s : List ℕ) : ℕ := (s.map (·+1)).sum

def endHt (r : Runs) : ℤ := (total (r.map Prod.fst):ℤ) - (total (r.map Prod.snd):ℤ)

@[simp] theorem total_nil : total []=0 := rfl
@[simp] theorem total_cons (a : ℕ) (l : List ℕ) : total (a::l) = (a+1)+total l := rfl
@[simp] theorem endHt_nil : endHt []=0 := by simp [endHt]
@[simp] theorem endHt_cons (u d : ℕ) (r : Runs) : endHt ((u,d)::r)=(u:ℤ)-d+endHt r := by
  simp [endHt];ring

theorem height_rep (b : Bool) (n : ℕ) : height (rep b n)=n*sign b := by
  induction n with
  | zero => simp [rep]
  | succ n ih => simp [rep,List.replicate_succ,height_cons] at *;push_cast;linear_combination ih

theorem bits_height (r : Runs) : height (bits r)=endHt r := by
  induction r with
  | nil => rfl
  | cons p r ih => rcases p with ⟨u,d⟩;simp [bits,height_rep,sign,ih];ring

theorem bits_length (r : Runs) : (bits r).length=total (r.map Prod.fst)+total (r.map Prod.snd) := by
  induction r with
  | nil => rfl
  | cons p r ih => rcases p with ⟨u,d⟩;simp [bits,rep,ih];omega

def runSafe (z : ℤ) : Runs → Prop
  | [] => 0≤z
  | (u,d)::r => 0≤z ∧ runSafe (z+u-d) r

theorem run_prefix (z : ℤ) (r : Runs) : runSafe z r ↔ ∀ i : ℕ, 0≤z+endHt (r.take i) := by
  induction r generalizing z with
  | nil => simp [runSafe]
  | cons p r ih =>
    obtain ⟨u,d⟩:=p;rw [runSafe,ih]
    constructor
    · rintro ⟨hz,h⟩ i;cases i with
      | zero => simpa using hz
      | succ i => simpa [add_sub_assoc,add_assoc] using h i
    · intro h
      exact ⟨by simpa using h 0,fun i => by simpa [add_sub_assoc,add_assoc] using h (i+1)⟩

theorem valid_ups (z : ℤ) (n : ℕ) (w : List Bool) :
    valid z (rep true n++w) ↔ 0≤z ∧ valid (z+n) w := by
  induction n generalizing z with
  | zero => simp [rep];exact fun h => valid_start h
  | succ n ih =>
    change (0≤z ∧ valid (z+1) (rep true n++w)) ↔ _
    rw [ih]
    have e : z+1+n=z+(n+1:ℕ) := by push_cast;ring
    rw [e];constructor
    · rintro ⟨hz,_,hw⟩;exact ⟨hz,hw⟩
    · rintro ⟨hz,hw⟩;exact ⟨hz,by omega,hw⟩

theorem valid_downs (z : ℤ) (n : ℕ) (w : List Bool) :
    valid z (rep false n++w) ↔ valid (z-n) w := by
  induction n generalizing z with
  | zero => simp [rep]
  | succ n ih =>
    change (0≤z ∧ valid (z+sign false) (rep false n++w)) ↔ _
    rw [ih];simp [sign,show z+-1-n=z-(n+1) by ring]
    exact fun h => by have := valid_start h;omega

theorem bits_valid (r : Runs) (z : ℤ) : valid z (bits r) ↔ runSafe z r := by
  induction r generalizing z with
  | nil => rfl
  | cons p r ih =>
    obtain ⟨u,d⟩:=p
    simp only [bits,List.append_assoc,valid_ups,valid_downs,ih,runSafe]
    push_cast;ring_nf

def peakRuns (z : ℤ) : Runs → ℤ
  | [] => 0
  | (u,d)::r => (z+u+1) + peakRuns (z+u-d) r

theorem peaks_downs (z : ℤ) (n : ℕ) (w : List Bool) :
    peaks z (rep false n++w)=peaks (z-n) w := by
  induction n generalizing z with
  | zero => simp [rep]
  | succ n ih =>
    change 0+peaks (z-1) (rep false n++w)=_
    rw [zero_add,ih];congr 1;push_cast;ring

theorem peaks_ups (z : ℤ) (n : ℕ) (w : List Bool) :
    peaks z (rep true (n+1)++false::w)=(z+(n+1))+peaks (z+(n+1)) (false::w) := by
  induction n generalizing z with
  | zero => simp [rep,peaks,sign]
  | succ n ih =>
    change (if true=true ∧ (rep true (n+1)++false::w).head?=some false then _ else _)+ _=_
    have hh : (rep true (n+1)++false::w).head?=some true := by simp [rep,List.replicate_succ]
    have hn : ¬ (true=true ∧ (rep true (n+1)++false::w).head?=some false) := by simp [hh]
    rw [if_neg hn,zero_add]
    change peaks (z+1) (rep true (n+1)++false::w)=_
    rw [ih];push_cast;ring_nf

theorem bits_peaks (r : Runs) (z : ℤ) : peaks z (bits r)=peakRuns z r := by
  induction r generalizing z with
  | nil => rfl
  | cons p r ih =>
    obtain ⟨u,d⟩:=p
    rw [bits,List.append_assoc]
    change peaks z (rep true (u+1)++false::(rep false d++bits r))=_
    rw [peaks_ups]
    change _ + peaks _ (rep false (d+1)++bits r)=_
    rw [peaks_downs,ih,peakRuns];push_cast;ring_nf

def lead (b : Bool) (w : List Bool) := (w.takeWhile (· == b)).length

theorem lead_rep (b : Bool) (n : ℕ) (w : List Bool) (h : w.head?≠some b) :
    lead b (rep b n++w)=n := by
  unfold lead rep
  rw [List.takeWhile_append_of_pos (by simp_all)]
  cases w <;> simp_all

theorem bits_head (r : Runs) : (bits r).head? ≠ some false := by
  cases r with
  | nil => simp [bits]
  | cons p r => rcases p with ⟨u,d⟩;simp [bits,rep,List.replicate_succ]

theorem bits_injective : Function.Injective bits := by
  intro r
  induction r with
  | nil => intro s h;cases s with
           | nil => rfl
           | cons p s => rcases p with ⟨u,d⟩;simp [bits,rep,List.replicate_succ] at h
  | cons p r ih =>
    obtain ⟨u,d⟩:=p
    intro s h;cases s with
    | nil => simp [bits,rep,List.replicate_succ] at h
    | cons q s =>
      obtain ⟨v,e⟩:=q
      simp only [bits,List.append_assoc] at h
      have hu := congrArg (lead true) h
      rw [lead_rep _ _ _ (by simp [rep,List.replicate_succ]),lead_rep _ _ _ (by simp [rep,List.replicate_succ])] at hu
      have uv : u=v:=by omega
      subst v;have ht:=List.append_cancel_left h
      have hd:=congrArg (lead false) ht
      rw [lead_rep _ _ _ (bits_head r),lead_rep _ _ _ (bits_head s)] at hd
      have de : d=e:=by omega
      subst e;rw [ih (List.append_cancel_left ht)]

theorem initial_run (b : Bool) (w : List Bool) :
    ∃ n r, w=rep b n++r ∧ r.head?≠some b := by
  induction w with
  | nil => exact ⟨0,[],rfl,by simp⟩
  | cons a w ih =>
    by_cases e : a=b
    · subst a;obtain ⟨n,r,h,hr⟩:=ih
      exact ⟨n+1,r,by simp [rep,List.replicate_succ,h],hr⟩
    · exact ⟨0,a::w,rfl,by simpa using e⟩

theorem has_runs (w : List Bool) (first : w.head?≠some false) (last : w.getLast?≠some true) :
    ∃ r : Runs, bits r=w := by
  match w with
  | [] => exact ⟨[],rfl⟩
  | b::t =>
    have e : b=true := by cases b <;> simp_all
    subst b
    obtain ⟨u,v,et,hv⟩:=initial_run true t
    have en : true::t=rep true (u+1)++v := by simp [et,rep,List.replicate_succ]
    cases ev : v with
    | nil =>
      rw [en,ev] at last;simp [rep,List.replicate_succ'] at last
    | cons c v' =>
      have cf : c=false := by cases c <;> simp_all
      subst c
      obtain ⟨d,s,ev',hs⟩:=initial_run false v'
      have eqn : true::t=rep true (u+1)++rep false (d+1)++s := by
        rw [en,ev,ev'];simp [rep,List.replicate_succ,List.append_assoc]
      have ends : s.getLast?≠some true := by
        intro q
        have ne : s≠[] := by intro es;simp [es] at q
        apply last;rw [eqn,List.getLast?_append_of_ne_nil _ ne];exact q
      obtain ⟨r,hr⟩:=has_runs s hs ends
      exact ⟨(u,d)::r,by simpa [bits,hr] using eqn.symm⟩
termination_by w.length
decreasing_by
  have hl:=congrArg List.length eqn
  simp [rep] at hl;simp only [List.length_cons];omega

theorem dyck_has_runs (w : List Bool) (hs : valid 0 w) (he : height w=0) :
    ∃ r : Runs, bits r=w := by
  apply has_runs
  · cases w with
    | nil => simp
    | cons b t => cases b with
      | false => have hn:=valid_start hs.2;norm_num [sign] at hn
      | true => simp
  · intro h
    obtain ⟨l,eqn⟩ := List.getLast?_eq_some_iff.mp h
    have hp := (valid_prefix 0 w).mp hs l.length
    rw [eqn] at hp he
    simp [sign] at hp he;omega

end
end Conjectures.Rascoe
