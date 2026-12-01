import ShiftedStart
namespace FiroozCount

def extraLevel (cache : ℕ→ℕ→Option ℕ) (p : ℕ) (f : ℕ→ℕ) (a x : ℕ) :=
  if a=p then some (f x) else cache a x

theorem extra_level_ok (p : ℕ) (f : ℕ→ℕ) {cache : ℕ→ℕ→Option ℕ}
    (valid : CacheSound cache) (correct : ∀ t,f t=phi t p.factorial) : CacheSound (extraLevel cache p f) := by
  intro a x v hp h
  unfold extraLevel at h
  split at h
  · rename_i eq;subst a
    exact (Option.some.inj h).symm.trans (correct x)
  · exact valid _ _ _ hp h

def through19 (w : ℕ→ℕ) := nextRough w 19
def through23 (w : ℕ→ℕ) := nextRough (through19 w) 23
def through29 (w : ℕ→ℕ) := nextRough (through23 w) 29
def through31 (w : ℕ→ℕ) := nextRough (through29 w) 31
def through37 (w : ℕ→ℕ) := nextRough (through31 w) 37

def extendedWheel (w : ℕ→ℕ) :=
  extraLevel (extraLevel (extraLevel (extraLevel (extraLevel (extraLevel (fun _ _=>none) 17 w)
    19 (through19 w)) 23 (through23 w)) 29 (through29 w)) 31 (through31 w)) 37 (through37 w)

theorem extended_wheel_ok {w : ℕ→ℕ} (sound : ∀ t,w t=phi t (17:ℕ).factorial) :
    CacheSound (extendedWheel w) := by
  have p19 := nextRough_ok (p:=19) (q:=17) sound (by decide) (by decide) (by decide +kernel)
  have p23 := nextRough_ok (p:=23) (q:=19) p19 (by decide) (by decide) (by decide +kernel)
  have p29 := nextRough_ok (p:=29) (q:=23) p23 (by decide) (by decide) (by decide +kernel)
  have p31 := nextRough_ok (p:=31) (q:=29) p29 (by decide) (by decide) (by decide +kernel)
  have p37 := nextRough_ok (p:=37) (q:=31) p31 (by decide) (by decide) (by decide +kernel)
  apply extra_level_ok _ _ _ p37
  apply extra_level_ok _ _ _ p31
  apply extra_level_ok _ _ _ p29
  apply extra_level_ok _ _ _ p23
  apply extra_level_ok _ _ _ p19
  apply extra_level_ok _ _ _ sound
  intro a t v hp h;cases h
end FiroozCount
#print axioms FiroozCount.extended_wheel_ok
