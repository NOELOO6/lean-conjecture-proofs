module

public import Conjectures.FourSquareUniform
public import Conjectures.FourSquareEnvelope
public import Conjectures.FourSquareCertificates

/-! # Excluding every other positive integer from the record set -/

@[expose] public section
namespace Conjectures.FourSquareBalance

def record (n : ℕ) := 0<n ∧ ∀ j,0<j → j<n → gap j<gap n
def listed (n : ℕ) := n=1 ∨ n=11 ∨ n=53 ∨ (∃ k : ℕ,n=96*4^k) ∨
  (∃ k : ℕ,n=224*4^k) ∨ ∃ k : ℕ,n=2816*4^k

theorem gap1 : gap 1=0 := by rw [gap,min1];decide +kernel
theorem gap11 : gap 11=1 := by rw [gap,min11];decide +kernel
theorem gap53 : gap 53=2 := by rw [gap,min53];decide +kernel
theorem gap96 : gap 96=3 := by rw [gap,min96];decide +kernel
theorem gap224 : gap 224=4 := by rw [gap,min224];decide +kernel
theorem gap384 : gap 384=6 := by rw [gap,min384];decide +kernel
theorem gap896 : gap 896=9 := by rw [gap,show 896=4*224 by decide,four_scale _ (by decide),min224];decide +kernel
theorem gap1536 : gap 1536=12 := by rw [gap,show 1536=4*384 by decide,four_scale _ (by decide),min384];decide +kernel

theorem first_candidates {n : ℕ} (hn : 0<n) :
    ∃ j,0<j ∧ j≤n ∧ listed j ∧ gap j=earlyMax n := by
  unfold earlyMax
  split_ifs
  · exact ⟨1,by decide,by omega,Or.inl rfl,gap1⟩
  · exact ⟨11,by decide,by omega,Or.inr (Or.inl rfl),gap11⟩
  · exact ⟨53,by decide,by omega,Or.inr (Or.inr (Or.inl rfl)),gap53⟩
  · exact ⟨96,by decide,by omega,Or.inr (Or.inr (Or.inr (Or.inl ⟨0,rfl⟩))),gap96⟩
  · exact ⟨224,by decide,by omega,Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨0,rfl⟩)))),gap224⟩
  · exact ⟨384,by decide,by omega,Or.inr (Or.inr (Or.inr (Or.inl ⟨1,rfl⟩))),gap384⟩
  · exact ⟨896,by decide,by omega,Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨1,rfl⟩)))),gap896⟩
  · exact ⟨1536,by decide,by omega,Or.inr (Or.inr (Or.inr (Or.inl ⟨2,rfl⟩))),gap1536⟩

theorem early_record {n : ℕ} (hn : n<2816) (r : record n) : listed n := by
  have b:=early_bound hn
  obtain ⟨j,pos,le,mem,e⟩:=first_candidates r.1
  have eq : j=n := by by_contra h;have:=r.2 j pos (by omega);omega
  rwa [←eq]

theorem from6 (k : ℕ) (h : 2816≤6*4^k) : listed (6*4^k) := by
  cases k with | zero => norm_num at h | succ k => cases k with
    | zero => norm_num at h
    | succ k => exact Or.inr (Or.inr (Or.inr (Or.inl ⟨k,by ring⟩)))
theorem from14 (k : ℕ) (h : 2816≤14*4^k) : listed (14*4^k) := by
  cases k with | zero => norm_num at h | succ k => cases k with
    | zero => norm_num at h
    | succ k => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨k,by ring⟩))))
theorem from44 (k : ℕ) (h : 2816≤44*4^k) : listed (44*4^k) := by
  rcases k with _|k;norm_num at h
  rcases k with _|k;norm_num at h
  rcases k with _|k;norm_num at h
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨k,by ring⟩))))

theorem from176 (k : ℕ) (h : 2816≤176*4^k) : listed (176*4^k) := by
  rcases k with _|k;norm_num at h
  rcases k with _|k;norm_num at h
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨k,by ring⟩))))

theorem suppress {a b : ℕ} (ha : a%2=0) (hb : b%2=0) (pa : 0<a) (lt : a<b)
    (h : raw b≤raw a) (k : ℕ) : ¬record (b*4^k) := by
  intro r
  have p : 0<4^k := by positivity
  have old:=r.2 (a*4^k) (Nat.mul_pos pa p) (Nat.mul_lt_mul_of_pos_right lt p)
  have cmp : gap (b*4^k)≤gap (a*4^k) := by
    apply gap_mono_raw;rw [raw_pow_four _ hb,raw_pow_four _ ha];gcongr
  omega

theorem small_record {n : ℕ} (hn : 2816≤n) (small : raw n≤(2/9:ℝ)*Real.sqrt n)
    (rec : record n) : listed n := by
  obtain ⟨k,l,u⟩:=band (by omega : 96≤n)
  have p : 0<4^k := by positivity
  by_cases h : n<176*4^k
  · have g:=scaled_room (a:=96) (b:=176) (by decide) k h.le small room_right
    have e : n=96*4^k := by by_contra ne;have:=rec.2 (96*4^k) (by omega) (by omega);omega
    exact Or.inr (Or.inr (Or.inr (Or.inl ⟨k,e⟩)))
  by_cases j : n<224*4^k
  · have g:=scaled_room (a:=176) (b:=224) (by decide) k j.le small room_middle
    have e : n=176*4^k := by by_contra ne;have:=rec.2 (176*4^k) (by omega) (by omega);omega
    rw [e] at hn ⊢;exact from176 k hn
  · have g:=scaled_room (a:=224) (b:=384) (by decide) k u.le small room_last
    have e : n=224*4^k := by by_contra ne;have:=rec.2 (224*4^k) (by omega) (by omega);omega
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨k,e⟩))))

theorem record_listed (three : ThreeSquares) {n : ℕ} (rec : record n) : listed n := by
  by_cases early : n<2816
  · exact early_record early rec
  obtain ⟨b,k,pos,good,hk,e⟩:=strip rec.1
  subst n
  have choice : exception b ∨ 324*(minimum b)^2≤169*b := by
    by_cases h : b<4608
    · obtain ⟨v,hv⟩:=finite_witness h
      exact (bounds_of_cert hv).1.resolve_left good
    · exact Or.inr (large_bound three (by omega) good)
  rcases choice with ((odd|rfl|rfl|rfl|rfl|rfl|rfl))|bound
  · rcases hk with rfl|g <;> simp_all
    omega
  · exact from6 _ (by omega)
  · exact from14 _ (by omega)
  · exact (suppress (a:=24) (b:=30) (by decide) (by decide) (by decide) (by decide) exceptional30 k rec).elim
  · exact from44 _ (by omega)
  · exact (suppress (a:=44) (b:=46) (by decide) (by decide) (by decide) (by decide) exceptional46 k rec).elim
  · exact (suppress (a:=56) (b:=62) (by decide) (by decide) (by decide) (by decide) exceptional62 k rec).elim
  · apply small_record (by omega) _ rec
    rcases hk with rfl|ev
    · simpa using raw_small bound
    · rw [raw_pow_four _ ev,sqrt_pow_four]
      have h:=mul_le_mul_of_nonneg_left (raw_small bound) (by positivity : (0:ℝ)≤2^k)
      linarith

end Conjectures.FourSquareBalance
