import MobiusLeaves
namespace FiroozCount
open Finset

theorem rough_index {m a : ℕ} (pos : 1≤m) :
    m.Coprime a.factorial ↔ m=1 ∨ a<m.minFac := by
  by_cases one : m=1
  · simp [one]
  · simp only [one,false_or]
    refine ⟨minFac_gt (by omega),fun lower => ?_⟩
    apply Nat.coprime_of_dvd
    intro q prime qm qa
    have le:=Nat.minFac_le_of_dvd prime.two_le qm
    have :=prime.dvd_factorial.mp qa
    omega

/-- Descending enumeration of squarefree weights with no small prime factor.
The inputs can be certified lookup tables for the minimum factor and sign. -/
def weightedBand (least : ℕ→ℕ) (weight : ℕ→ℤ) (f : ℕ→ℤ) (a lo : ℕ) : ℕ→ℤ
  | 0 => 0
  | k+1 =>
    let m:=lo+k+1
    let tail:=weightedBand least weight f a lo k
    if m=1 ∨ a<least m then tail+weight m*f m else tail

theorem weighted_grow (k w : ℕ) (f : ℕ→ℤ) :
    weighted (k+1) w f=weighted k w f+
      (if (k+1).Coprime w then factorSign (k+1)*f (k+1) else 0) := by
  classical
  by_cases h : (k+1).Coprime w
  · have eq : rough (k+1) w=insert (k+1) (rough k w) := by
      ext t;rw [mem_rough,mem_insert,mem_rough]
      constructor
      · rintro ⟨hl,hu,c⟩;by_cases e : t=k+1
        · exact Or.inl e
        · exact Or.inr ⟨hl,by omega,c⟩
      · rintro (rfl | ⟨hl,hu,c⟩)
        · exact ⟨by omega,le_rfl,h⟩
        · exact ⟨hl,by omega,c⟩
    have ne : k+1∉rough k w:=fun bad=>by have := (mem_rough.mp bad).2.1;omega
    rw [weighted,eq,sum_insert ne,if_pos h,weighted,add_comm]
  · have eq : rough (k+1) w=rough k w := by
      ext t;rw [mem_rough,mem_rough]
      constructor
      · rintro ⟨hl,hu,c⟩;have ne : t≠k+1:=fun e=>h (e ▸ c)
        exact ⟨hl,by omega,c⟩
      · rintro ⟨hl,hu,c⟩;exact ⟨hl,by omega,c⟩
    rw [weighted,eq,weighted,if_neg h,add_zero]

theorem weightedBand_spec {least : ℕ→ℕ} {weight f : ℕ→ℤ} {cap : ℕ}
    (lpf : ∀ m≤cap,least m=m.minFac) (mu : ∀ m≤cap,weight m=factorSign m)
    (a lo k : ℕ) (fit : lo+k≤cap) :
    weightedBand least weight f a lo k =
      weighted (lo+k) a.factorial f-weighted lo a.factorial f := by
  induction k with
  | zero => simp [weightedBand]
  | succ k ih =>
    rw [weightedBand,ih (by omega),show lo+(k+1)=lo+k+1 by omega,weighted_grow,
      lpf (lo+k+1) (by omega),mu (lo+k+1) (by omega)]
    simp only [rough_index (by omega : 1≤lo+k+1)]
    split <;> ring

def ordinary (x y : ℕ) := weighted y (7:ℕ).factorial (fun m => (phi210 (x/m):ℤ))

def crossed (x y p : ℕ) := weightedBand Nat.minFac factorSign
  (fun m => (phi (x/(p*m)) (p-1).factorial:ℤ)) p (y/p) (y-y/p)

theorem weighted_base (x y : ℕ) (pos : 1≤y) :
    weighted y y.factorial (fun m => (phi (x/m) y.factorial:ℤ)) = phi x y.factorial := by
  have one : rough y y.factorial={1} := by
    ext m; rw [mem_rough,mem_singleton]
    constructor
    · rintro ⟨hl,hu,c⟩
      rcases (rough_index hl).mp c with h|h
      · exact h
      · have := Nat.minFac_le hl;omega
    · rintro rfl; exact ⟨le_rfl,pos,by simp⟩
  have sign : factorSign 1=1 := by rw [factorSign];simp
  simp [weighted,one,sign]

theorem crossed_spec (x y : ℕ) {a : ℕ} (p : (a+1).Prime) :
    weighted y (a+1).factorial (fun m => (phi (x/m) (a+1).factorial:ℤ)) =
    weighted y a.factorial (fun m => (phi (x/m) a.factorial:ℤ))-crossed x y (a+1) := by
  have le:=Nat.div_le_self y (a+1)
  unfold crossed
  rw [weightedBand_spec (cap:=y) (fun _ _=>rfl) (fun _ _=>rfl) _ _ _ (by omega),
    Nat.add_sub_of_le le,Nat.add_sub_cancel]
  exact special_layer x y a p

theorem no_layer (x y a : ℕ) (np : ¬(a+1).Prime) :
    weighted y (a+1).factorial (fun m=>(phi (x/m) (a+1).factorial:ℤ))=
    weighted y a.factorial (fun m=>(phi (x/m) a.factorial:ℤ)) := by
  have cop (m : ℕ) (pos : 1≤m) : m.Coprime (a+1).factorial ↔ m.Coprime a.factorial := by
    rw [rough_index pos,rough_index pos]
    by_cases h : m=1 <;> simp only [h,true_or,false_or]
    have prime:=Nat.minFac_prime h
    have ne : a+1≠m.minFac:=fun e=>np (e ▸ prime)
    omega
  have eq : rough y (a+1).factorial=rough y a.factorial := by
    ext m;rw [mem_rough,mem_rough]
    constructor <;> rintro ⟨hl,hu,h⟩
    · exact ⟨hl,hu,(cop m hl).mp h⟩
    · exact ⟨hl,hu,(cop m hl).mpr h⟩
  unfold weighted
  simp only [eq,phi_composite np _ (Nat.succ_pos a),Nat.add_sub_cancel]

def layers (x y : ℕ) : ℕ→ℤ
  | 0 => ordinary x y
  | k+1 => layers x y k - (if fastPrime (8+k) then crossed x y (8+k) else 0)

theorem layers_spec (x y k : ℕ) :
    layers x y k=weighted y (7+k).factorial (fun m=>(phi (x/m) (7+k).factorial:ℤ)) := by
  induction k with
  | zero => simp only [layers,ordinary,Nat.add_zero,phi_seven,phi210_spec]
  | succ k ih =>
    rw [layers,ih,show 8+k=7+k+1 by omega]
    by_cases prime : (7+k+1).Prime
    · rw [if_pos ((fastPrime_spec _).mpr prime)]
      exact (crossed_spec x y prime).symm
    · have off : fastPrime (7+k+1)=false := by cases b : fastPrime (7+k+1) <;> simp_all [fastPrime_spec]
      simp only [off,Bool.false_eq_true,if_false,sub_zero]
      exact (no_layer x y (7+k) prime).symm

theorem lmo_sieve (x y : ℕ) (h : 7≤y) : layers x y (y-7)=(phi x y.factorial:ℤ) := by
  rw [layers_spec,Nat.add_sub_of_le h,weighted_base x y (by omega)]

end FiroozCount
#print axioms FiroozCount.lmo_sieve
