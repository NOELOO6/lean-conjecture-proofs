module

public import Conjectures.RascoeFraction

/-! # Pairing two consecutive continued-fraction levels

In a nonempty forest inspect the first root and its first child. The two
possibilities with only one residual forest give the two horizontal
colors. Two residual forests give an up-step, an excursion and a return.
-/
@[expose] public section
namespace Conjectures.Rascoe
noncomputable section

inductive Mot where
  | point
  | flat (color : Bool) (tail : Mot)
  | arch (inside tail : Mot)
  deriving DecidableEq, Repr

def Mot.pair : Mot → Forest × Forest
  | .point => (.nil,.nil)
  | .flat false t => (.nil,join t.pair)
  | .flat true t => (.node .nil t.pair.1,t.pair.2)
  | .arch s t => (.node (join s.pair) t.pair.1,t.pair.2)

def Forest.size : Forest → ℕ
  | .nil => 0
  | .node x y => x.size+y.size+1

def unpack : Forest → Forest → Mot
  | .nil, .nil => .point
  | .nil, .node a b => .flat false (unpack a b)
  | .node .nil a, b => .flat true (unpack a b)
  | .node (.node a b) c, d => .arch (unpack a b) (unpack c d)
termination_by a b => a.size+b.size
decreasing_by all_goals simp [Forest.size] <;> omega

theorem pair_unpack (a b : Forest) : (unpack a b).pair=(a,b) := by
  induction a,b using unpack.induct with
  | case1 => rw [unpack,Mot.pair]
  | case2 a b ih => rw [unpack,Mot.pair,ih];rfl
  | case3 a b ih => rw [unpack,Mot.pair,ih]
  | case4 a b c d ih jt => rw [unpack,Mot.pair,ih,jt];rfl

theorem unpack_pair (m : Mot) : unpack m.pair.1 m.pair.2=m := by
  induction m with
  | point => rw [Mot.pair,unpack]
  | flat c t ih => cases c <;> simp [Mot.pair,join,unpack,ih]
  | arch s t hs ht => simp [Mot.pair,join,unpack,hs,ht]

def Mot.cost (h : ℕ) : Mot → ℕ
  | .point => 2*h+1
  | .flat _ t => 2*h+1+t.cost h
  | .arch u t => 2*h+1+u.cost (h+1)+t.cost h

theorem Mot.cost_pair (m : Mot) (h : ℕ) : (join m.pair).cost oddPair (2*h)=m.cost h := by
  induction m generalizing h with
  | point => simp [join,pair,Forest.cost,cost,oddPair]
  | flat color t ih =>
    have hh:=ih h
    cases color <;> simp [join,pair,Forest.cost,cost,oddPair] at * <;> omega
  | arch s t hs ht =>
    have h₁:=hs (h+1);have h₂:=ht h
    simp [join,pair,Forest.cost,cost,oddPair,show 2*h+1+1=2*(h+1) by omega] at *
    omega

abbrev Flag := Bool × Bool

def delta (a : Flag) : ℤ := (if a.1 then 1 else 0) - (if a.2 then 1 else 0)

def bal (w : List Flag) : ℤ := (w.map delta).sum

@[simp] theorem bal_nil : bal []=0 := rfl
@[simp] theorem bal_cons (a : Flag) (w : List Flag) : bal (a::w)=delta a+bal w := rfl
@[simp] theorem bal_append (u v : List Flag) : bal (u++v)=bal u+bal v := by simp [bal]

def safe (z : ℤ) : List Flag → Prop
  | [] => 0 ≤ z
  | a::w => 0 ≤ z ∧ safe (z+delta a) w

def excursion (w : List Flag) := safe 0 w ∧ bal w=0

theorem safe_start {z : ℤ} {w : List Flag} (h : safe z w) : 0≤z := by cases w <;> simp_all [safe]

theorem safe_append (z : ℤ) (u v : List Flag) :
    safe z (u++v) ↔ safe z u ∧ safe (z+bal u) v := by
  induction u generalizing z with
  | nil => simp [safe];exact fun h => safe_start h
  | cons a u ih => simp [safe,ih,Int.add_assoc,and_assoc]

theorem safe_mono {z t : ℤ} (hz : z≤t) (w : List Flag) (hw : safe z w) : safe t w := by
  induction w generalizing z t with
  | nil => exact hw.trans hz
  | cons a w ih => exact ⟨hw.1.trans hz,ih (by omega : z+delta a≤t+delta a) hw.2⟩

def Mot.steps : Mot → List Flag
  | .point => []
  | .flat c t => (c,c)::t.steps
  | .arch u t => (true,false)::(u.steps++(false,true)::t.steps)

theorem Mot.exc (m : Mot) : excursion m.steps := by
  induction m with
  | point => exact ⟨le_rfl,rfl⟩
  | flat c t ih => simpa [steps,excursion,safe,delta] using ih
  | arch u t hu ht =>
    obtain ⟨h₁,e₁⟩:=hu;obtain ⟨h₂,e₂⟩:=ht
    simp [steps,excursion,safe,delta,safe_append,e₁,e₂,h₂,safe_mono (by decide : (0:ℤ)≤1) _ h₁]

def scan (z : ℤ) : List Flag → ℕ
  | [] => 0
  | a::w => if 0≤z+delta a then 1+scan (z+delta a) w else 0

theorem scan_stop (z : ℤ) (w t : List Flag) (hs : safe z w) (he : z+bal w=0) :
    scan z (w++(false,true)::t)=w.length := by
  induction w generalizing z with
  | nil => simp [bal] at he;subst z;simp [scan,delta]
  | cons a w ih =>
    simp only [List.cons_append,scan,List.length_cons,if_pos (safe_start hs.2)]
    rw [ih _ hs.2 (by simpa [bal_cons,add_assoc] using he),Nat.add_comm]

theorem split_exc {u v x y : List Flag} (hu : excursion u) (hx : excursion x)
    (eqn : u++(false,true)::v=x++(false,true)::y) : u=x ∧ v=y := by
  have size : u.length=x.length :=
    (scan_stop 0 u v hu.1 (by simp [hu.2])).symm.trans
      ((congrArg (scan 0) eqn).trans (scan_stop 0 x y hx.1 (by simp [hx.2])))
  have first := congrArg (List.take u.length) eqn
  have ux : u=x := by simpa [size] using first
  subst x;exact ⟨rfl,(List.cons.inj (List.append_cancel_left eqn)).2⟩

theorem Mot.steps_injective : Function.Injective Mot.steps := by
  intro m
  induction m with
  | point =>
    intro n h;cases n <;> simp_all [steps]
  | flat c t ih =>
    intro n h;cases n with
    | point => simp [steps] at h
    | flat c' t' => simp only [steps,List.cons.injEq,Prod.mk.injEq,and_self] at h
                    obtain ⟨rfl,ht⟩:=h;rw [ih ht]
    | arch => cases c <;> simp [steps] at h
  | arch u t hu ht =>
    intro n h;cases n with
    | point => simp [steps] at h
    | flat c t' => cases c <;> simp [steps] at h
    | arch a b =>
      obtain ⟨h₁,h₂⟩:=split_exc u.exc a.exc (List.cons.inj h).2
      rw [hu h₁,ht h₂]

theorem first_down (z : ℤ) (w : List Flag) (hz : 0≤z) (he : z+bal w<0) :
    ∃ u t, w=u++(false,true)::t ∧ safe z u ∧ z+bal u=0 := by
  induction w generalizing z with
  | nil => simp at he;omega
  | cons a w ih =>
    by_cases hh : 0≤z+delta a
    · obtain ⟨u,t,eqn,hs,e⟩:=ih (z+delta a) hh (by simpa [add_assoc] using he)
      exact ⟨a::u,t,by simp [eqn],⟨hz,hs⟩,by simpa [add_assoc] using e⟩
    · have flag : a=(false,true) := by
        rcases a with ⟨l,r⟩;cases l <;> cases r <;> norm_num [delta] at hh ⊢ <;> omega
      subst a
      have z0 : z=0 := by norm_num [delta] at hh;omega
      exact ⟨[],w,rfl,hz,by simp [z0]⟩

theorem excursion_of_steps (w : List Flag) (hw : excursion w) : ∃ m : Mot,m.steps=w := by
  match w with
  | [] => exact ⟨.point,rfl⟩
  | (b,c)::t =>
    obtain ⟨hs,he⟩:=hw
    cases b <;> cases c
    · obtain ⟨m,hm⟩:=excursion_of_steps t (by simpa [excursion,safe,delta] using And.intro hs he)
      exact ⟨.flat false m,by simp [Mot.steps,hm]⟩
    · have h:=safe_start hs.2;norm_num [delta] at h
    · have e : bal t = -1 := by simp [delta] at he;omega
      obtain ⟨u,v,et,hu,hb⟩:=first_down 0 t le_rfl (by omega)
      have hx : excursion u:=⟨hu,by omega⟩
      have safeTail := (safe_append 1 u ((false,true)::v)).mp (by simpa [et,delta] using hs.2)
      have hy : excursion v := by
        constructor
        · simpa [safe,delta,hx.2] using safeTail.2.2
        · rw [et,bal_append,hx.2,bal_cons] at e;simp [delta] at e;omega
      obtain ⟨a,ha⟩:=excursion_of_steps u hx
      obtain ⟨b,hb⟩:=excursion_of_steps v hy
      exact ⟨.arch a b,by simp [Mot.steps,ha,hb,et]⟩
    · obtain ⟨m,hm⟩:=excursion_of_steps t (by simpa [excursion,safe,delta] using And.intro hs he)
      exact ⟨.flat true m,by simp [Mot.steps,hm]⟩
termination_by w.length
decreasing_by all_goals simp_all [List.length_append] <;> omega

end
end Conjectures.Rascoe
