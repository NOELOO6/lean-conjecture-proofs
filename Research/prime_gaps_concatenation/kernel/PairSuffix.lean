import TrivialTail
namespace FiroozCount

theorem trivial_at {x y p q : ℕ} (p1 : 0<p) (q1 : 0<q) (in1 : p≤y) (in2 : q≤y)
    (room : y*y≤x) (small : x<p*(p*q)) : phi (x/(p*q)) (p-1).factorial=1 := by
  have pq:=Nat.mul_pos p1 q1
  have lo : 1≤x/(p*q) := (Nat.le_div_iff_mul_le pq).mpr
    (by simpa using (Nat.mul_le_mul in1 in2).trans room)
  have hi : x/(p*q)<p := (Nat.div_lt_iff_lt_mul pq).mpr small
  exact phi_small lo (by omega)

theorem tail_ones {x y p cut : ℕ} {sel : ℕ→Bool} (p1 : 0<p) (lo : p≤cut) (hi : cut≤y)
    (room : y*y≤x) (stop : cut=y ∨ x<p*(p*(cut+1)))
    (bits : ∀ n≤y,sel n=decide n.Prime) :
    intSum (fun q=>(phi (x/(p*q)) (p-1).factorial:ℤ)) (desc sel (cut+1) (y-cut))=
      ((y.primeCounting-cut.primeCounting:ℕ):ℤ) := by
  have each (q : ℕ) (h : q∈desc sel (cut+1) (y-cut)) :
      (phi (x/(p*q)) (p-1).factorial:ℤ)=1 := by
    have mem:=list_range sel (cut+1) (y-cut) h
    have l : cut+1≤q:=by omega
    have u : q≤y:=by omega
    rcases stop with same|small
    · omega
    · exact_mod_cast trivial_at p1 (by omega : 0<q) (lo.trans hi) u room
        (small.trans_le (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ l)))
  rw [intSum_const each,mul_one]
  have size := length_range (sel:=sel) (cut+1) (y-cut) (fun i h=> bits _ (by omega))
  rw [show cut+1+(y-cut)=y+1 by omega] at size
  change _+cut.primeCounting=y.primeCounting at size
  omega

theorem split_pair_row {pc : ℕ→ℕ} {sel : ℕ→Bool} {atPrime : ℕ→ℕ}
    {x y p cut limit base mid top : ℕ} {v : ℤ} (field : ℕ→ℕ)
    (oracle : ∀ t≤limit,pc t=t.primeCounting) (pos : 1≤p) (low : p≤cut) (high : cut≤y)
    (safe : y≤limit) (square : y<p*p) (room : y*y≤x) (stop : cut=y ∨ x<p*(p*(cut+1)))
    (r0 : pc p=base) (rc : pc cut=mid) (rt : pc y=top)
    (bits : ∀ n≤y,sel n=decide n.Prime) (index : ∀ n≤y,n.Prime → atPrime (pc n-1)=n)
    (sound : ∀ t,field t=phi t (p-1).factorial)
    (total : sliceValues atPrime (fun q=>(field (x/(p*q)):ℤ)) base (mid-base)=v) :
    crossed x y p= -(v+((top-mid:ℕ):ℤ)) := by
  rw [crossed_pairs (sel:=sel) x pos (low.trans high) square (fun i h=>bits _ (by omega)),
    show y-p=(cut-p)+(y-cut) by omega,desc_append,intSum_append,show p+1+(cut-p)=cut+1 by omega,
    tail_ones pos low high room stop bits]
  rw [primeSlice_desc p (cut-p) (fun i h=>bits _ (by omega)) (fun n _ hn hp=>by
    rw [←oracle n (by omega)];exact index n (by omega) hp),Nat.add_sub_of_le low]
  rw [←oracle y safe,←oracle cut (high.trans safe),←oracle p (low.trans (high.trans safe)),r0,rc,rt]
  have eq:=intSum_congr (qs:=primeSlice atPrime base (mid-base)) (fun q _=>congrArg (fun z : ℕ=>(z:ℤ)) (sound (x/(p*q))).symm)
  change intSum _ _=sliceValues atPrime _ base (mid-base) at eq
  rw [eq,total,add_comm]

end FiroozCount
#print axioms FiroozCount.split_pair_row
