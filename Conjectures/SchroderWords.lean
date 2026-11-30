import Conjectures.SchroderPeaks

namespace Conjectures.SchroderPeaks

inductive Step where
  | up | down | flat
  deriving DecidableEq, Repr

def Path.word : Path → List Step
  | .empty => []
  | .level t => .flat :: t.word
  | .arch u t => .up :: (u.word ++ .down :: t.word)

def Path.join : Path → Path → Path
  | .empty,t => t
  | .level u,t => .level (u.join t)
  | .arch u v,t => .arch u (v.join t)

@[simp] lemma Path.join_empty (p : Path) : p.join .empty=p := by induction p <;> simp_all [Path.join]

def displacement (w : List Step) : ℕ :=
  (w.map (fun s => if s=Step.flat then 2 else 1)).sum

theorem word_size (p : Path) : displacement p.word=2*p.size ∧ p.word.length=p.size+p.rises := by
  induction p with
  | empty => simp [Path.word,displacement,Path.size,Path.rises]
  | level t ih =>
    simp [displacement,Path.word,Path.size,Path.rises] at *
    omega
  | arch u t hu ht =>
    simp [displacement,Path.word,Path.size,Path.rises] at *
    omega

/-- A raw word is a nonnegative path from height h to zero. A down-step
from zero is excluded by the positive-height condition. -/
def returns : ℕ → List Step → Prop
  | h, [] => h=0
  | h, .flat::w => returns h w
  | h, .up::w => returns (h+1) w
  | h, .down::w => ∃ j, h=j+1 ∧ returns j w

abbrev Stack := Path × List Path

def advance : Step → Stack → Option Stack
  | .down,(p,ps) => some (.empty,p::ps)
  | .flat,(p,ps) => some (.level p,ps)
  | .up, (u,t::ps) => some (.arch u t,ps)
  | .up, (_,[]) => none

/-- Parse the word from its right end, starting at height zero. -/
def decode : List Step → Option Stack
  | [] => some (.empty,[])
  | s::w => (decode w).bind (advance s)

lemma parse_word (p : Path) (w : List Step) (t : Path) (ps : List Path)
    (hw : decode w=some (t,ps)) :
    decode (p.word++w)=some (p.join t,ps) := by
  induction p generalizing w t ps with
  | empty => simpa [Path.word,Path.join] using hw
  | level p ih => simp [Path.word,Path.join,decode,ih _ _ _ hw,advance]
  | arch u v hu hv =>
    have hv' := hv w t ps hw
    have hdown : decode (.down :: (v.word++w))=some (.empty,v.join t::ps) := by simp [decode,hv',advance]
    have hu' := hu _ _ _ hdown
    simp [Path.word,Path.join,List.append_assoc,decode,hu',advance]

lemma decode_word (p : Path) : decode p.word=some (p,[]) := by
  simpa using parse_word p [] .empty [] rfl

def stackWord (s : Stack) := s.1.word ++ s.2.flatMap (fun t => Step.down::t.word)

lemma advance_word (s : Step) (a b : Stack) (h : advance s a=some b) :
    stackWord b=s::stackWord a := by
  obtain ⟨p,ps⟩ := a
  cases s <;> cases ps <;> simp only [advance,Option.some.injEq] at h
  all_goals try contradiction
  all_goals subst b; simp [stackWord,Path.word,List.append_assoc]

theorem parse_sound (w : List Step) (a : Stack) (h : decode w=some a) : stackWord a=w := by
  induction w generalizing a with
  | nil => simp [decode] at h; subst a; rfl
  | cons s w ih =>
    cases hd : decode w with
    | none => simp [decode,hd] at h
    | some b =>
      simp only [decode,hd,Option.bind_some] at h
      rw [advance_word _ _ _ h,ih b hd]

lemma accepts (w : List Step) (h : ℕ) :
    returns h w ↔ ∃ p ps, decode w=some (p,ps) ∧ ps.length=h := by
  induction w generalizing h with
  | nil => simp [returns,decode,eq_comm]
  | cons s w ih =>
    cases hd : decode w with
    | none =>
      have hh : ∀ j, ¬ returns j w := fun j => by rw [ih]; simp [hd]
      cases s <;> simp [returns,hh,decode,hd]
    | some b =>
      obtain ⟨p,ps⟩ := b
      have hh (j : ℕ) : returns j w ↔ ps.length=j := by rw [ih]; simp [hd]
      cases s <;> cases ps <;> simp [returns,hh,decode,hd,advance] <;> omega

/-- The first-return representation counts exactly the grid walks in the question. -/
theorem grid_bijection (w : List Step) : returns 0 w ↔ ∃! p : Path, p.word=w := by
  constructor
  · intro h
    obtain ⟨p,ps,hd,hlen⟩ := (accepts w 0).mp h
    have he : ps=[] := List.length_eq_zero_iff.mp hlen
    subst ps
    have hw : p.word=w := by simpa [stackWord] using parse_sound w (p,[]) hd
    refine ⟨p,hw,?_⟩
    intro t ht
    have hh := decode_word t
    rw [ht,hd] at hh
    simpa using hh.symm
  · rintro ⟨p,hp,_⟩
    exact (accepts w 0).mpr ⟨p,[],hp ▸ decode_word p,rfl⟩

end Conjectures.SchroderPeaks
