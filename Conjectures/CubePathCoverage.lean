import Conjectures.CubePathOrient

namespace Conjectures.CubePath

def remaining (p : List (Fin 8)) := (List.finRange 8).filter (fun v => decide (v∉p))

def prefixCheck (cases : Array Configuration) (ids : OrderCodes) (a b c d : Fin 8) : Bool :=
  let p := [a,b,c,d]
  if canonicalPrefix a b c d && decide p.Nodup then
    (remaining p).permutations'.all (fun suffix => orderCheck cases ids (p++suffix))
  else true

lemma remaining_perm (p s : List (Fin 8)) (full : (p++s).Perm (List.finRange 8)) :
    s.Perm (remaining p) := by
  have nd := full.nodup_iff.mpr (List.nodup_finRange _)
  have dj := (List.nodup_append'.mp nd).2.2
  let f := fun x : Fin 8 => decide (x∉p)
  have a : p.filter f=[] := List.filter_eq_nil_iff.mpr (by intro x hx; simp [f,hx])
  have b : s.filter f=s := List.filter_eq_self.mpr (by
    intro x hx
    have hn : x∉p := fun hp => dj hp hx
    simp [f,hn])
  have h := full.filter f
  simpa only [List.filter_append,a,b,List.nil_append,remaining,f] using h

lemma from_prefixes (cases : Array Configuration) (ids : OrderCodes) (certs : Covered cases)
    (checked : ∀ a b c d, prefixCheck cases ids a b c d=true)
    (a b c d e f g h : Fin 8) (mem : [a,b,c,d,e,f,g,h] ∈ (List.finRange 8).permutations) :
    Obligation (quad a b c d) (quad e f g h) := by
  let m := orient a b c d
  let v := fastVertex m
  let p := [v a,v b,v c,v d]
  let s := [v e,v f,v g,v h]
  have eq (i : Fin 8) : v i=moveVertex (wordOf m) i := fast_vertex_correct m i
  have perm : (p++s).Perm (List.finRange 8) := by
    have W := word_perm (wordOf m)
    have P := (List.mem_permutations.mp mem).map (moveVertex (wordOf m))
    simpa only [p,s,List.cons_append,List.nil_append,List.map_cons,List.map_nil,←eq] using P.trans W
  have can : canonicalPrefix (v a) (v b) (v c) (v d)=true := orient_canonical a b c d
  have nd : p.Nodup := (perm.nodup_iff.mpr (List.nodup_finRange _)).of_append_left
  have checks : (remaining p).permutations'.all (fun suffix => orderCheck cases ids (p++suffix))=true := by
    simpa only [prefixCheck,can,nd,decide_true,Bool.and_self,if_true,p] using checked (v a) (v b) (v c) (v d)
  have pass := List.all_eq_true.mp checks s (List.mem_permutations'.mpr (remaining_perm p s perm))
  have ob : Obligation (quad (v a) (v b) (v c) (v d)) (quad (v e) (v f) (v g) (v h)) :=
    fun unit => from_order_check cases ids certs (p++s) pass unit
  apply word_back (wordOf m)
  simpa only [←eq] using ob

end Conjectures.CubePath
