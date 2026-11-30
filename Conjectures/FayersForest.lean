import Conjectures.FayersModel

namespace Conjectures.Fayers

/-- The first root has a forest of children and a forest of later siblings. -/
inductive Forest where
  | nil
  | node (children siblings : Forest)
  deriving DecidableEq

namespace Forest

def size : Forest → ℕ
  | .nil => 0
  | .node a b => a.size + 1 + b.size

/-- Number of increasing labellings with the vertex labels 1 through size. -/
def ways : Forest → ℕ
  | .nil => 1
  | .node a b => (a.size + 1 + b.size).choose (a.size + 1) * a.ways * b.ways

/-- Number of unordered pairs of vertices in an ancestor–descendant relation. -/
def comparable : Forest → ℕ
  | .nil => 0
  | .node a b => a.comparable + b.comparable + a.size

/-- Earlier incomparable vertices for each vertex in reverse preorder. -/
def code : Forest → List ℕ
  | .nil => []
  | .node a b => (b.code.map (· + (a.size + 1))) ++ (a.code ++ [0])

/-- The partition corresponding to a forest, with its trailing zero rows removed. -/
def diagram (t : Forest) : List ℕ := t.code.filter (0 < ·)

@[simp] theorem length_code (t : Forest) : t.code.length = t.size := by
  induction t with
  | nil => rfl
  | node a b ha hb => simp [code, size, ha, hb]; omega

@[simp] theorem size_eq_zero {t : Forest} : t.size = 0 ↔ t = .nil := by
  cases t with
  | nil => simp [size]
  | node a b => simp [size]; omega

@[simp] theorem diagram_nil : diagram .nil = [] := rfl
@[simp] theorem diagram_node (a b : Forest) :
    (Forest.node a b).diagram = b.code.map (· + (a.size + 1)) ++ a.diagram := by
  simp only [diagram, code, List.filter_append]
  rw [List.filter_eq_self.mpr]
  · simp
  · intro n hn
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hn
    simp

theorem code_bound (t : Forest) (i : ℕ) (hi : i < t.size) :
    i + 1 + t.code.getD i 0 ≤ t.size := by
  induction t generalizing i with
  | nil => simp [size] at hi
  | node a b ha hb =>
    change i < a.size + 1 + b.size at hi
    change _ ≤ a.size + 1 + b.size
    by_cases h : i < b.size
    · have hm : i < (b.code.map (· + (a.size+1))).length := by simpa using h
      simp only [code, List.getD_eq_getElem?_getD, List.getElem?_append_left hm,
        List.getElem?_map, List.getElem?_eq_getElem (show i < b.code.length by simpa using h),
        Option.map_some, Option.getD_some]
      have hb' := hb i h
      simp only [List.getD_eq_getElem?_getD,
        List.getElem?_eq_getElem (show i < b.code.length by simpa using h),
        Option.getD_some] at hb'
      omega
    · have hm : (b.code.map (· + (a.size+1))).length ≤ i := by simp; omega
      simp only [code, List.getD_eq_getElem?_getD, List.getElem?_append_right hm,
        List.length_map, length_code]
      by_cases j : i-b.size < a.size
      · have jm : i-b.size < a.code.length := by simpa using j
        rw [List.getElem?_append_left jm]
        have ha' := ha (i-b.size) j
        simp only [List.getD_eq_getElem?_getD] at ha'
        omega
      · have e : i-b.size = a.size := by omega
        rw [e, List.getElem?_append_right (by simp)]
        simp
        omega

theorem code_last (t : Forest) (ht : 0 < t.size) : t.code.getD (t.size-1) 0 = 0 := by
  have h := code_bound t (t.size-1) (by omega)
  omega

end Forest
end Conjectures.Fayers
