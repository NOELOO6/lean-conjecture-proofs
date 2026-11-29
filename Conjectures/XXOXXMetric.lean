module

public import Conjectures.XXOXXBlueSouthChecks

/-! # Graph distance from the three XXOXX base tiles

Local edge bounds and descending walks identify the chart labels with
shortest-path distance at every lattice point. -/

@[expose] public section
namespace Conjectures.XXOXX

private theorem samples (f : Face) (o : Base) (t : Kind) (i j : Fin 8) :
    testMetric o t (.face f i.val j.val)=true := by
  cases f
  case east =>
    fin_cases o
    · fin_cases t
      · exact check_0_east_0 i j
      · exact check_0_east_1 i j
      · exact check_0_east_2 i j
      · exact check_0_east_3 i j
      · exact check_0_east_4 i j
      · exact check_0_east_5 i j
    · fin_cases t
      · exact check_1_east_0 i j
      · exact check_1_east_1 i j
      · exact check_1_east_2 i j
      · exact check_1_east_3 i j
      · exact check_1_east_4 i j
      · exact check_1_east_5 i j
    · fin_cases t
      · exact check_2_east_0 i j
      · exact check_2_east_1 i j
      · exact check_2_east_2 i j
      · exact check_2_east_3 i j
      · exact check_2_east_4 i j
      · exact check_2_east_5 i j
  case rise2 =>
    fin_cases o
    · fin_cases t
      · exact check_0_rise2_0 i j
      · exact check_0_rise2_1 i j
      · exact check_0_rise2_2 i j
      · exact check_0_rise2_3 i j
      · exact check_0_rise2_4 i j
      · exact check_0_rise2_5 i j
    · fin_cases t
      · exact check_1_rise2_0 i j
      · exact check_1_rise2_1 i j
      · exact check_1_rise2_2 i j
      · exact check_1_rise2_3 i j
      · exact check_1_rise2_4 i j
      · exact check_1_rise2_5 i j
    · fin_cases t
      · exact check_2_rise2_0 i j
      · exact check_2_rise2_1 i j
      · exact check_2_rise2_2 i j
      · exact check_2_rise2_3 i j
      · exact check_2_rise2_4 i j
      · exact check_2_rise2_5 i j
  case rise3 =>
    fin_cases o
    · fin_cases t
      · exact check_0_rise3_0 i j
      · exact check_0_rise3_1 i j
      · exact check_0_rise3_2 i j
      · exact check_0_rise3_3 i j
      · exact check_0_rise3_4 i j
      · exact check_0_rise3_5 i j
    · fin_cases t
      · exact check_1_rise3_0 i j
      · exact check_1_rise3_1 i j
      · exact check_1_rise3_2 i j
      · exact check_1_rise3_3 i j
      · exact check_1_rise3_4 i j
      · exact check_1_rise3_5 i j
    · fin_cases t
      · exact check_2_rise3_0 i j
      · exact check_2_rise3_1 i j
      · exact check_2_rise3_2 i j
      · exact check_2_rise3_3 i j
      · exact check_2_rise3_4 i j
      · exact check_2_rise3_5 i j
  case rise4 =>
    fin_cases o
    · fin_cases t
      · exact check_0_rise4_0 i j
      · exact check_0_rise4_1 i j
      · exact check_0_rise4_2 i j
      · exact check_0_rise4_3 i j
      · exact check_0_rise4_4 i j
      · exact check_0_rise4_5 i j
    · fin_cases t
      · exact check_1_rise4_0 i j
      · exact check_1_rise4_1 i j
      · exact check_1_rise4_2 i j
      · exact check_1_rise4_3 i j
      · exact check_1_rise4_4 i j
      · exact check_1_rise4_5 i j
    · fin_cases t
      · exact check_2_rise4_0 i j
      · exact check_2_rise4_1 i j
      · exact check_2_rise4_2 i j
      · exact check_2_rise4_3 i j
      · exact check_2_rise4_4 i j
      · exact check_2_rise4_5 i j
  case northEast =>
    fin_cases o
    · fin_cases t
      · exact check_0_northEast_0 i j
      · exact check_0_northEast_1 i j
      · exact check_0_northEast_2 i j
      · exact check_0_northEast_3 i j
      · exact check_0_northEast_4 i j
      · exact check_0_northEast_5 i j
    · fin_cases t
      · exact check_1_northEast_0 i j
      · exact check_1_northEast_1 i j
      · exact check_1_northEast_2 i j
      · exact check_1_northEast_3 i j
      · exact check_1_northEast_4 i j
      · exact check_1_northEast_5 i j
    · fin_cases t
      · exact check_2_northEast_0 i j
      · exact check_2_northEast_1 i j
      · exact check_2_northEast_2 i j
      · exact check_2_northEast_3 i j
      · exact check_2_northEast_4 i j
      · exact check_2_northEast_5 i j
  case north =>
    fin_cases o
    · fin_cases t
      · exact check_0_north_0 i j
      · exact check_0_north_1 i j
      · exact check_0_north_2 i j
      · exact check_0_north_3 i j
      · exact check_0_north_4 i j
      · exact check_0_north_5 i j
    · fin_cases t
      · exact check_1_north_0 i j
      · exact check_1_north_1 i j
      · exact check_1_north_2 i j
      · exact check_1_north_3 i j
      · exact check_1_north_4 i j
      · exact check_1_north_5 i j
    · fin_cases t
      · exact check_2_north_0 i j
      · exact check_2_north_1 i j
      · exact check_2_north_2 i j
      · exact check_2_north_3 i j
      · exact check_2_north_4 i j
      · exact check_2_north_5 i j
  case west =>
    fin_cases o
    · fin_cases t
      · exact check_0_west_0 i j
      · exact check_0_west_1 i j
      · exact check_0_west_2 i j
      · exact check_0_west_3 i j
      · exact check_0_west_4 i j
      · exact check_0_west_5 i j
    · fin_cases t
      · exact check_1_west_0 i j
      · exact check_1_west_1 i j
      · exact check_1_west_2 i j
      · exact check_1_west_3 i j
      · exact check_1_west_4 i j
      · exact check_1_west_5 i j
    · fin_cases t
      · exact check_2_west_0 i j
      · exact check_2_west_1 i j
      · exact check_2_west_2 i j
      · exact check_2_west_3 i j
      · exact check_2_west_4 i j
      · exact check_2_west_5 i j
  case fall4 =>
    fin_cases o
    · fin_cases t
      · exact check_0_fall4_0 i j
      · exact check_0_fall4_1 i j
      · exact check_0_fall4_2 i j
      · exact check_0_fall4_3 i j
      · exact check_0_fall4_4 i j
      · exact check_0_fall4_5 i j
    · fin_cases t
      · exact check_1_fall4_0 i j
      · exact check_1_fall4_1 i j
      · exact check_1_fall4_2 i j
      · exact check_1_fall4_3 i j
      · exact check_1_fall4_4 i j
      · exact check_1_fall4_5 i j
    · fin_cases t
      · exact check_2_fall4_0 i j
      · exact check_2_fall4_1 i j
      · exact check_2_fall4_2 i j
      · exact check_2_fall4_3 i j
      · exact check_2_fall4_4 i j
      · exact check_2_fall4_5 i j
  case fall3 =>
    fin_cases o
    · fin_cases t
      · exact check_0_fall3_0 i j
      · exact check_0_fall3_1 i j
      · exact check_0_fall3_2 i j
      · exact check_0_fall3_3 i j
      · exact check_0_fall3_4 i j
      · exact check_0_fall3_5 i j
    · fin_cases t
      · exact check_1_fall3_0 i j
      · exact check_1_fall3_1 i j
      · exact check_1_fall3_2 i j
      · exact check_1_fall3_3 i j
      · exact check_1_fall3_4 i j
      · exact check_1_fall3_5 i j
    · fin_cases t
      · exact check_2_fall3_0 i j
      · exact check_2_fall3_1 i j
      · exact check_2_fall3_2 i j
      · exact check_2_fall3_3 i j
      · exact check_2_fall3_4 i j
      · exact check_2_fall3_5 i j
  case fall2 =>
    fin_cases o
    · fin_cases t
      · exact check_0_fall2_0 i j
      · exact check_0_fall2_1 i j
      · exact check_0_fall2_2 i j
      · exact check_0_fall2_3 i j
      · exact check_0_fall2_4 i j
      · exact check_0_fall2_5 i j
    · fin_cases t
      · exact check_1_fall2_0 i j
      · exact check_1_fall2_1 i j
      · exact check_1_fall2_2 i j
      · exact check_1_fall2_3 i j
      · exact check_1_fall2_4 i j
      · exact check_1_fall2_5 i j
    · fin_cases t
      · exact check_2_fall2_0 i j
      · exact check_2_fall2_1 i j
      · exact check_2_fall2_2 i j
      · exact check_2_fall2_3 i j
      · exact check_2_fall2_4 i j
      · exact check_2_fall2_5 i j
  case southWest =>
    fin_cases o
    · fin_cases t
      · exact check_0_southWest_0 i j
      · exact check_0_southWest_1 i j
      · exact check_0_southWest_2 i j
      · exact check_0_southWest_3 i j
      · exact check_0_southWest_4 i j
      · exact check_0_southWest_5 i j
    · fin_cases t
      · exact check_1_southWest_0 i j
      · exact check_1_southWest_1 i j
      · exact check_1_southWest_2 i j
      · exact check_1_southWest_3 i j
      · exact check_1_southWest_4 i j
      · exact check_1_southWest_5 i j
    · fin_cases t
      · exact check_2_southWest_0 i j
      · exact check_2_southWest_1 i j
      · exact check_2_southWest_2 i j
      · exact check_2_southWest_3 i j
      · exact check_2_southWest_4 i j
      · exact check_2_southWest_5 i j
  case south =>
    fin_cases o
    · fin_cases t
      · exact check_0_south_0 i j
      · exact check_0_south_1 i j
      · exact check_0_south_2 i j
      · exact check_0_south_3 i j
      · exact check_0_south_4 i j
      · exact check_0_south_5 i j
    · fin_cases t
      · exact check_1_south_0 i j
      · exact check_1_south_1 i j
      · exact check_1_south_2 i j
      · exact check_1_south_3 i j
      · exact check_1_south_4 i j
      · exact check_1_south_5 i j
    · fin_cases t
      · exact check_2_south_0 i j
      · exact check_2_south_1 i j
      · exact check_2_south_2 i j
      · exact check_2_south_3 i j
      · exact check_2_south_4 i j
      · exact check_2_south_5 i j

/-- The two local metric conditions on a bounded set of representatives. -/
def Checked (o : Base) : Prop := ∀ (f : Face) (t : Kind) (i j : Fin 8),
    testMetric o t (.face f i.val j.val)=true

private theorem read_test {o : Base} {t : Kind} {w : Coord} (h : testMetric o t w=true) :
    (∀ e∈moves t, potential o t w ≤ potential o e.1 (decode (shifted (point w) e.2.1 e.2.2))+1) ∧
    ((t=baseKind o ∧ w=.center) ∨ ∃ e∈moves t,
      potential o e.1 (decode (shifted (point w) e.2.1 e.2.2))+1=potential o t w) := by
  simpa [testMetric,List.all_map,List.any_map,Function.comp_def] using h

theorem labels (o : Base) (verified : Checked o) (v : Vertex) :
    (∀ e ∈ moves v.1, label o v ≤ label o (move v e)+1) ∧
    (v=origin (baseKind o) ∨ ∃ e∈moves v.1,label o (move v e)+1=label o v) := by
  obtain ⟨t,p⟩ := v
  rw [← point_decode p]
  generalize decode p=w
  cases w with
  | center =>
    simpa only [label,decode_point,move,shifted,origin,point,show decode (0,0)=Coord.center by decide,Prod.mk.injEq,and_true] using
      read_test (centers o t)
  | face f i j =>
    let I : Fin 8 := ⟨min i 7,by omega⟩
    let J : Fin 8 := ⟨min j 7,by omega⟩
    obtain ⟨hb,ha⟩ := read_test (verified f t I J)
    have self (u v : ℕ) : chart f u v 1 1=.face f u v := by
      unfold chart
      rw [show shifted (point (.face f u v)) 1 1=point (.face f u v) by simp [shifted,offset],decode_point]
    have hself := extend_chart o t f i j 1 1
    rw [self,self] at hself
    have move_eq (e : Edge) : label o (move (t,point (.face f i j)) e)=
        potential o e.1 (chart f i j e.2.1 e.2.2) := rfl
    have lab_eq : label o (t,point (.face f i j))=potential o t (.face f i j) := by
      simp only [label,decode_point]
    constructor
    · intro e he
      have h := hb e he
      change potential o t (.face f I.val J.val) ≤ potential o e.1 (chart f I.val J.val e.2.1 e.2.2)+1 at h
      rw [move_eq,lab_eq,extend_chart,hself]
      dsimp only [I,J] at h
      omega
    · right
      rcases ha with ⟨_,bad⟩|⟨e,he,hd⟩
      · cases bad
      refine ⟨e,he,?_⟩
      change potential o e.1 (chart f I.val J.val e.2.1 e.2.2)+1=potential o t (.face f I.val J.val) at hd
      rw [move_eq,lab_eq,extend_chart,hself]
      dsimp only [I,J] at hd
      omega

theorem base_zero : ∀ o : Base, label o (origin (baseKind o))=0 := by decide

theorem exists_walk (o : Base) (verified : Checked o) (v : Vertex) :
    ∃ w : graph.Walk v (origin (baseKind o)), w.length=label o v := by
  generalize he : label o v=n
  induction n using Nat.strong_induction_on generalizing v with
  | h n ih =>
    rcases (labels o verified v).2 with rfl|⟨e,he',hd⟩
    · exact ⟨.nil,(base_zero o).symm.trans he⟩
    obtain ⟨w,hw⟩ := ih _ (by omega : label o (move v e)<n) (move v e) rfl
    exact ⟨.cons ((adj_move _ _).mpr he') w,by simp only [SimpleGraph.Walk.length_cons,hw]; omega⟩

theorem walk_bound (o : Base) (verified : Checked o) {u v : Vertex} (w : graph.Walk u v) :
    label o u ≤ w.length+label o v := by
  induction w with
  | nil => simp
  | cons ha w ih =>
    obtain ⟨e,he,hv⟩ := (adj_iff _ _).mp ha
    have hh := (labels o verified _).1 e he
    rw [hv] at hh
    simp only [SimpleGraph.Walk.length_cons]
    omega

theorem metric_of_checks (o : Base) (verified : Checked o) (v : Vertex) : graph.dist (origin (baseKind o)) v=label o v := by
  rw [SimpleGraph.dist_comm]
  obtain ⟨w,hw⟩ := exists_walk o verified v
  apply le_antisymm (hw ▸ graph.dist_le w)
  obtain ⟨u,hu⟩ := SimpleGraph.Reachable.exists_walk_length_eq_dist
    (show graph.Reachable v (origin (baseKind o)) from ⟨w⟩)
  simpa only [hu,base_zero,add_zero] using walk_bound o verified u

theorem metric (o : Base) (v : Vertex) : graph.dist (origin (baseKind o)) v=label o v :=
  metric_of_checks o (fun f t i j => samples f o t i j) v

#print axioms metric
end Conjectures.XXOXX
