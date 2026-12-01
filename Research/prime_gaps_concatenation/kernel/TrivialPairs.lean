import CrossPairs
namespace FiroozCount

theorem trivial_pair_phi {x y p q : ℕ} (p1 : 1≤p) (pcube : x<p^3)
    (above : p≤q) (in1 : p≤y) (in2 : q≤y) (room : y*y≤x) :
    phi (x/(p*q)) (p-1).factorial=1 := by
  have pq : 0<p*q:=Nat.mul_pos p1 (p1.trans above)
  have below : p*q≤x:=(Nat.mul_le_mul in1 in2).trans room
  have nonzero : 1≤x/(p*q):=(Nat.le_div_iff_mul_le pq).mpr (by simpa using below)
  have top : x/(p*q)<p := (Nat.div_lt_iff_lt_mul pq).mpr
    (pcube.trans_le (by calc p^3 = p*(p*p) := by ring
                            _ ≤ p*(p*q) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ above)))
  exact phi_small nonzero (by omega)

theorem trivial_row {x y p : ℕ} (pos : 1≤p) (within : p≤y)
    (small : y<p*p) (cube : x<p^3) (room : y*y≤x) :
    crossed x y p= -((y.primeCounting-p.primeCounting:ℕ):ℤ) := by
  let sel (q : ℕ) := decide q.Prime
  rw [crossed_pairs (sel:=sel) x pos within small (fun _ _ => rfl)]
  have check (q : ℕ) (mem : q∈desc sel (p+1) (y-p)) :
      (phi (x/(p*q)) (p-1).factorial:ℤ)=1 := by
    have e:=list_range sel (p+1) (y-p) mem
    exact_mod_cast trivial_pair_phi pos cube (by omega : p≤q) within (by omega : q≤y) room
  rw [intSum_const check,mul_one]
  have size := length_range (sel:=sel) (p+1) (y-p) (fun _ _=>rfl)
  have n : p+1+(y-p)=y+1 := by omega
  rw [n] at size
  change _+p.primeCounting=y.primeCounting at size
  omega

end FiroozCount
#print axioms FiroozCount.trivial_row
