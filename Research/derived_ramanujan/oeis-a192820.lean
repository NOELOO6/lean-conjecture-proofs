import OMAStatements.S_oeis_a192820
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Data.Rat.BigOperators
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Tactic.GCongr
import Mathlib.Order.Lattice.Nat
import Mathlib.NumberTheory.PrimeCounting
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# T. D. Noe's conjecture on derived Ramanujan primes (OEIS A192820)

Credit: @NOELOO6, with Codex, for this elementary formal proof.
T. D. Noe stated the conjecture. Sudharsan Rajendiran formalized the statement.
@diptobiswas previously gave a complete mathematical proof using explicit
prime-counting estimates and proposed reduction #158727. This proof instead
derives the needed dyadic estimates from weighted factorials and proves the
finite range by counting primes. The mathematical argument is recorded at
https://github.com/NOELOO6/lean-conjecture-proofs/tree/29388e4/Research/derived_ramanujan
-/

open Finset Real
namespace ProgressionEstimate
noncomputable section

def H (x : ℝ) : ℝ := x * Real.log x - x

theorem H_increment {x y : ℝ} (hx : 0 < x) (hxy : x ≤ y) :
    (y - x) * Real.log x ≤ H y - H x ∧ H y - H x ≤ (y - x) * Real.log y := by
  have hy : 0 < y := hx.trans_le hxy
  have h₁ := Real.log_le_sub_one_of_pos (div_pos hx hy)
  have h₂ := Real.log_le_sub_one_of_pos (div_pos hy hx)
  rw [Real.log_div hx.ne' hy.ne'] at h₁
  rw [Real.log_div hy.ne' hx.ne'] at h₂
  have h₃ := mul_le_mul_of_nonneg_right h₁ hy.le
  have h₄ := mul_le_mul_of_nonneg_right h₂ hx.le
  field_simp [hx.ne', hy.ne'] at h₃ h₄
  dsimp [H]
  constructor <;> nlinarith

def logAP (q r k : ℕ) : ℝ := ∑ j ∈ range k, Real.log (r + q*j : ℕ)

theorem logAP_bracket (q r k : ℕ) (hq : 0 < q) (hr : 0 < r) :
    let E : ℝ := (r:ℝ) + q*k
    H E - H r - (q:ℝ) * (Real.log E - Real.log r) ≤ q * logAP q r k ∧
    q * logAP q r k ≤ H E - H r := by
  induction k with
  | zero => simp [logAP]
  | succ k ih =>
    let x : ℝ := (r:ℝ) + q*k
    have hx : 0 < x := by dsimp [x]; positivity
    have hq' : 0 ≤ (q:ℝ) := by positivity
    have hi := H_increment hx (show x ≤ x + q by linarith)
    change H x - H r - (q:ℝ)*(Real.log x - Real.log r) ≤ _ ∧ _ ≤ H x - H r at ih
    have hs : logAP q r (k+1) = logAP q r k + Real.log x := by
      simp [logAP, sum_range_succ, x]
    dsimp only
    rw [hs, Nat.cast_succ, mul_add, mul_one, ← add_assoc]
    change _ ≤ (q:ℝ)*(_ + Real.log x) ∧ (q:ℝ)*(_ + Real.log x) ≤ _
    change (x+q-x)*Real.log x ≤ _ ∧ _ ≤ (x+q-x)*Real.log (x+q) at hi
    have hxe : (r:ℝ)+q*k+q = x+q := rfl
    rw [hxe]
    constructor <;> nlinarith [hi.1, hi.2, ih.1, ih.2]
end
end ProgressionEstimate

open Finset Real ArithmeticFunction ProgressionEstimate
namespace NoeDyadic
noncomputable section

def factLog (n : ℕ) := ∑ d ∈ Ioc 0 n, Real.log d

theorem factLog_progression (n : ℕ) : factLog n = logAP 1 1 n := by
  induction n with
  | zero => simp [factLog,logAP]
  | succ n ih =>
    rw [factLog,Finset.sum_Ioc_succ_top (Nat.zero_le _)]
    rw [← factLog,ih]
    simp [logAP,Finset.sum_range_succ,Nat.add_comm]

/- For 1 ≤ t the error is at most 1 + log(t+1). -/
theorem factLog_error {t : ℝ} (ht : 1 ≤ t) :
    |factLog ⌊t⌋₊ - H t| ≤ 1 + Real.log (t+1) := by
  let k := ⌊t⌋₊
  let e : ℝ := 1 + (k:ℝ)
  have he : t ≤ e := by dsimp [e,k]; linarith [Nat.lt_floor_add_one t]
  have he' : e ≤ t+1 := by dsimp [e,k]; linarith [Nat.floor_le (by linarith : 0 ≤ t)]
  have hepos : 0 < e := by linarith
  have heLog := Real.log_nonneg (ht.trans he)
  have htLog := Real.log_nonneg ht
  have hl := Real.log_le_log hepos he'
  have hb := logAP_bracket 1 1 k (by decide) (by decide)
  dsimp only at hb
  norm_num only [Nat.cast_one,one_mul,Real.log_one,sub_zero] at hb
  have hOne : H 1 = -1 := by norm_num [H]
  rw [hOne] at hb
  have hi := H_increment (show 0 < t by linarith) he
  have hdiff : H e - H t ≤ Real.log e :=
    hi.2.trans ((mul_le_mul_of_nonneg_right (by linarith : e-t≤1) heLog).trans_eq (one_mul _))
  have hmono : 0 ≤ H e-H t := (mul_nonneg (by linarith) htLog).trans hi.1
  change H e - -1 - Real.log e ≤ logAP 1 1 k ∧ logAP 1 1 k ≤ H e - -1 at hb
  rw [factLog_progression,abs_le]
  change -(1+Real.log (t+1)) ≤ logAP 1 1 k - H t ∧ _
  constructor <;> linarith only [hb.1,hb.2,hdiff,hmono,hl]

theorem divisible_count {d N : ℕ} (h : 0 < d) :
    ((Ioc 0 N).filter (fun n => d ∣ n)).card = N/d := by
  have he : (Ioc 0 N).filter (fun n => d∣n) = (Ioc 0 (N/d)).image (fun i => d*i) := by
    ext n; simp only [mem_filter,mem_Ioc,mem_image]
    constructor
    · rintro ⟨⟨hp,hl⟩,j,rfl⟩
      exact ⟨j,⟨by by_contra! hz; simp [show j=0 by omega] at hp,
        (Nat.le_div_iff_mul_le h).2 (by simpa [Nat.mul_comm] using hl)⟩,rfl⟩
    · rintro ⟨j,⟨hj,hl⟩,rfl⟩
      exact ⟨⟨Nat.mul_pos h hj,by simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le h).1 hl⟩,dvd_mul_right _ _⟩
  rw [he,card_image_of_injective]
  · simp
  · intro j k he; exact Nat.eq_of_mul_eq_mul_left h he

theorem convolution {N X : ℕ} (hn : N ≤ X) :
    factLog N = ∑ d ∈ Ioc 0 X, vonMangoldt d * (N/d : ℕ) := by
  classical
  have hdiv (n : ℕ) (h : n∈Ioc 0 N) : n.divisors = (Ioc 0 X).filter (fun d => d∣n) := by
    obtain ⟨h0,hN⟩ := mem_Ioc.mp h; ext d
    simp only [Nat.mem_divisors,mem_filter,mem_Ioc]
    constructor
    · rintro ⟨hd,_⟩; exact ⟨⟨Nat.pos_of_dvd_of_pos hd h0,(Nat.le_of_dvd h0 hd).trans (hN.trans hn)⟩,hd⟩
    · exact fun h => ⟨h.2,h0.ne'⟩
  calc
    _ = ∑ n ∈ Ioc 0 N, ∑ d ∈ Ioc 0 X, if d∣n then vonMangoldt d else 0 := by
      apply sum_congr rfl; intro n h; rw [← vonMangoldt_sum,hdiv n h,sum_filter]
    _ = ∑ d ∈ Ioc 0 X, ∑ n ∈ Ioc 0 N, if d∣n then vonMangoldt d else 0 := sum_comm
    _ = _ := by
      apply sum_congr rfl; intro d h
      rw [← sum_filter,sum_const,divisible_count (mem_Ioc.mp h).1,nsmul_eq_mul,mul_comm]
end
end NoeDyadic

namespace NoeDyadic

structure Term where
  scale : ℕ
  index : ℤ
  exponent : ℕ
  deriving DecidableEq, Repr

def Term.weight (w : Term) : ℤ := w.scale * w.index
def Term.score (w : Term) : ℤ := -w.index * ((w.exponent:ℤ) + if 0 < w.index then 1 else 0)
abbrev Gate := ℕ × ℕ

def kernel (ws : List Term) (r : ℕ) : ℤ :=
  (ws.map fun w => w.weight * ((r/w.scale : ℕ):ℤ)).sum

def budget (gs : List Gate) (r : ℕ) : ℤ :=
  (gs.map fun g => if g.1 ≤ r then (g.2:ℤ) else 0).sum

def wanted (u : ℤ) (r : ℕ) : ℤ := if r=1 then u else 0

def raw (ws : List Term) (gs : List Gate) (u : ℤ) (r : ℕ) : Bool :=
  decide (kernel ws r ≤ wanted u r + budget gs r)

def rows (f : ℕ → Bool) (start : ℕ) : ℕ → Bool
  | 0 => true
  | k+1 => rows f start k && f (start+k)

theorem rows_sound {f : ℕ → Bool} {start k : ℕ} (h : rows f start k) {j : ℕ}
    (hl : start ≤ j) (hu : j < start+k) : f j := by
  induction k with
  | zero => omega
  | succ k ih =>
    obtain ⟨prior,last⟩ := Bool.and_eq_true_iff.mp h
    by_cases hj : j = start+k
    · simpa only [hj] using last
    · exact ih prior (by omega)

def kernelCap (ws : List Term) : ℤ :=
  (ws.map fun w => max (-w.index) 0 * ((w.scale-1 : ℕ):ℤ)).sum

theorem far_row (w : Term) (r : ℕ) (h : 0 < w.scale) :
    w.weight * ((r/w.scale : ℕ):ℤ) ≤ w.index*(r:ℤ) + max (-w.index) 0 * ((w.scale-1 : ℕ):ℤ) := by
  have he := Nat.mod_add_div r w.scale
  have hmod := Nat.mod_lt r h
  have h1 : ((r%w.scale:ℕ):ℤ) + (w.scale:ℤ)*((r/w.scale:ℕ):ℤ) = r := by exact_mod_cast he
  have h2 : ((r%w.scale:ℕ):ℤ) ≤ ((w.scale-1:ℕ):ℤ) := by exact_mod_cast (show r%w.scale ≤ w.scale-1 by omega)
  have hc : 0 ≤ ((r%w.scale:ℕ):ℤ) := by positivity
  change (w.scale:ℤ)*w.index*((r/w.scale:ℕ):ℤ) ≤ _
  have hh := congrArg (fun z : ℤ => w.index*z) h1
  by_cases hn : 0 ≤ w.index
  · rw [max_eq_right (by omega : -w.index ≤ 0)]
    nlinarith only [hh,mul_nonneg hn hc]
  · rw [max_eq_left (by omega : 0 ≤ -w.index)]
    nlinarith only [hh,mul_nonneg (by omega : 0 ≤ -w.index) (sub_nonneg.mpr h2)]

theorem far_kernel (ws : List Term) (r : ℕ) (h : ∀ w ∈ ws, 0 < w.scale) :
    kernel ws r ≤ (ws.map Term.index).sum * (r:ℤ) + kernelCap ws := by
  induction ws with
  | nil => simp [kernel,kernelCap]
  | cons w t ih =>
    have hw := far_row w r (h w (by simp))
    have ht := ih (fun v hv => h v (by simp [hv]))
    simp only [kernel,kernelCap,List.map_cons,List.sum_cons,add_mul] at *
    linarith

theorem full_budget (gs : List Gate) {D r : ℕ} (h : ∀ g ∈ gs, g.1 ≤ D) (hr : D ≤ r) :
    budget gs r = ((gs.map Prod.snd).sum : ℕ) := by
  induction gs with
  | nil => simp [budget]
  | cons g t ih =>
    have hg := (h g (by simp)).trans hr
    have hh := ih (fun v hv => h v (by simp [hv]))
    simp only [budget,List.map_cons,List.sum_cons,if_pos hg,Nat.cast_add] at *
    rw [hh]
end NoeDyadic

namespace NoeDyadic.Lower

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
def ws : List Term := [
  ⟨1, 100000001, 0⟩,
  ⟨2, -100000000, 2048⟩,
  ⟨3, -33333333, 3246⟩,
  ⟨4, 25000000, 4096⟩,
  ⟨5, -20000000, 4755⟩,
  ⟨6, 33333333, 5294⟩,
  ⟨7, -14285714, 5749⟩,
  ⟨10, 20000000, 6803⟩,
  ⟨11, -9090909, 7084⟩,
  ⟨12, -8333333, 7342⟩,
  ⟨13, -7692308, 7578⟩,
  ⟨14, 14285714, 7797⟩,
  ⟨15, 6666667, 8001⟩,
  ⟨17, -5882353, 8371⟩,
  ⟨19, -5263158, 8699⟩,
  ⟨20, -5000000, 8851⟩,
  ⟨21, 4761905, 8995⟩,
  ⟨22, 8348206, 9132⟩,
  ⟨23, -3637414, 9264⟩,
  ⟨26, 7692308, 9626⟩,
  ⟨28, -3571429, 9845⟩,
  ⟨29, -3448276, 9949⟩,
  ⟨30, -6666667, 10049⟩,
  ⟨31, -3225806, 10146⟩,
  ⟨33, 3030303, 10330⟩,
  ⟨34, 5882353, 10419⟩,
  ⟨35, 2857143, 10504⟩,
  ⟨36, -644669, 10588⟩,
  ⟨37, -2075457, 10668⟩,
  ⟨38, 5263158, 10747⟩,
  ⟨39, 2002232, 10824⟩,
  ⟨40, -257914, 10899⟩,
  ⟨41, -1652939, 10972⟩,
  ⟨42, -4761905, 11043⟩,
  ⟨43, -2325581, 11112⟩,
  ⟨44, -1901376, 11180⟩,
  ⟨46, 1928443, 11312⟩,
  ⟨47, -107401, 11375⟩,
  ⟨51, 1960784, 11617⟩,
  ⟨52, -1923077, 11674⟩,
  ⟨53, -1886792, 11730⟩,
  ⟨55, 1818182, 11840⟩,
  ⟨57, 1754386, 11945⟩,
  ⟨58, 1724138, 11997⟩,
  ⟨60, 1494724, 12097⟩,
  ⟨61, -1470221, 12146⟩,
  ⟨62, 2876082, 12194⟩,
  ⟨65, 635854, 12333⟩,
  ⟨66, -3080426, 12378⟩,
  ⟨68, -1470588, 12467⟩,
  ⟨69, 1212471, 12510⟩,
  ⟨70, -2857143, 12552⟩,
  ⟨71, -1408451, 12594⟩,
  ⟨72, 252225, 12636⟩,
  ⟨73, -1300714, 12676⟩,
  ⟨74, 2072659, 12716⟩,
  ⟨76, -1007695, 12795⟩,
  ⟨77, 641661, 12834⟩,
  ⟨78, -1634551, 12872⟩,
  ⟨79, -1265823, 12910⟩,
  ⟨80, 128957, 12947⟩,
  ⟨82, 1038823, 13020⟩,
  ⟨83, -209795, 13056⟩,
  ⟨84, 1190476, 13091⟩,
  ⟨85, 1176471, 13126⟩,
  ⟨86, 1785626, 13160⟩,
  ⟨87, 826578, 13195⟩,
  ⟨89, -286249, 13262⟩,
  ⟨91, 1043430, 13327⟩,
  ⟨93, 258009, 13392⟩,
  ⟨95, -591761, 13455⟩,
  ⟨96, -369154, 13486⟩,
  ⟨99, 80754, 13576⟩,
  ⟨100, 103165, 13606⟩,
  ⟨101, 49979, 13636⟩,
  ⟨102, -1476960, 13665⟩,
  ⟨104, -42681, 13722⟩,
  ⟨105, -910106, 13750⟩,
  ⟨106, 689390, 13778⟩,
  ⟨108, -72638, 13834⟩,
  ⟨109, -385526, 13861⟩,
  ⟨110, -1669641, 13888⟩,
  ⟨111, 234317, 13914⟩,
  ⟨113, -435552, 13967⟩,
  ⟨114, -1754386, 13993⟩,
  ⟨115, 727483, 14019⟩,
  ⟨117, 187290, 14070⟩,
  ⟨118, 341968, 14095⟩,
  ⟨119, 1029721, 14120⟩,
  ⟨120, 481201, 14145⟩,
  ⟨122, 1362773, 14194⟩,
  ⟨124, -433336, 14242⟩,
  ⟨127, -262897, 14312⟩,
  ⟨130, -953212, 14381⟩,
  ⟨131, -132923, 14404⟩,
  ⟨132, 782637, 14426⟩,
  ⟨133, 751880, 14449⟩,
  ⟨134, 114563, 14471⟩,
  ⟨136, -180761, 14515⟩,
  ⟨138, -985381, 14558⟩,
  ⟨139, -312905, 14579⟩,
  ⟨140, 714286, 14600⟩,
  ⟨141, 35800, 14621⟩,
  ⟨142, 1408451, 14642⟩,
  ⟨143, 597019, 14663⟩,
  ⟨144, 123552, 14684⟩,
  ⟨145, 193708, 14704⟩,
  ⟨146, 149909, 14724⟩,
  ⟨148, -424673, 14764⟩,
  ⟨153, -333644, 14863⟩,
  ⟨154, -469538, 14882⟩,
  ⟨155, 136081, 14901⟩,
  ⟨156, 181509, 14920⟩,
  ⟨158, 701671, 14958⟩,
  ⟨159, 169337, 14976⟩,
  ⟨160, 94634, 14995⟩,
  ⟨165, -736500, 15086⟩,
  ⟨169, -118936, 15157⟩,
  ⟨170, -878530, 15174⟩,
  ⟨172, -185236, 15208⟩,
  ⟨174, -413289, 15243⟩,
  ⟨180, -6166, 15343⟩,
  ⟨181, -220383, 15359⟩,
  ⟨182, -1071166, 15375⟩,
  ⟨183, 462490, 15392⟩,
  ⟨186, -137205, 15440⟩,
  ⟨190, -44965, 15503⟩,
  ⟨191, -158071, 15518⟩,
  ⟨193, -334514, 15549⟩,
  ⟨194, 406740, 15564⟩,
  ⟨196, -197405, 15594⟩,
  ⟨197, -302709, 15609⟩,
  ⟨199, -443955, 15639⟩,
  ⟨202, 470060, 15684⟩,
  ⟨203, 105607, 15698⟩,
  ⟨204, 633390, 15713⟩,
  ⟨205, 330588, 15727⟩,
  ⟨206, 227325, 15741⟩,
  ⟨208, 213753, 15770⟩,
  ⟨209, 84837, 15784⟩,
  ⟨210, 909426, 15798⟩,
  ⟨214, -296384, 15854⟩,
  ⟨218, 192763, 15909⟩,
  ⟨222, -74479, 15962⟩,
  ⟨226, 247971, 16015⟩,
  ⟨228, 333333, 16041⟩,
  ⟨229, -5779, 16054⟩,
  ⟨230, -158202, 16067⟩,
  ⟨231, -248496, 16080⟩,
  ⟨233, 116822, 16105⟩,
  ⟨236, -54732, 16143⟩,
  ⟨239, -28033, 16180⟩,
  ⟨240, -161763, 16193⟩,
  ⟨244, -246867, 16242⟩,
  ⟨245, -13108, 16254⟩,
  ⟨246, -70784, 16266⟩,
  ⟨247, -44759, 16278⟩,
  ⟨249, 28500, 16302⟩,
  ⟨254, -52391, 16360⟩,
  ⟨261, -3624, 16441⟩,
  ⟨262, 49520, 16452⟩,
  ⟨266, -425121, 16497⟩,
  ⟨268, -57282, 16519⟩,
  ⟨273, -62440, 16573⟩,
  ⟨274, 12901, 16584⟩,
  ⟨284, -93117, 16690⟩,
  ⟨286, -394465, 16711⟩,
  ⟨287, 236134, 16721⟩,
  ⟨290, -25357, 16752⟩,
  ⟨293, -85234, 16782⟩,
  ⟨296, -46396, 16812⟩,
  ⟨297, -26918, 16822⟩,
  ⟨299, 214292, 16842⟩,
  ⟨301, 141726, 16862⟩,
  ⟨304, 42224, 16891⟩,
  ⟨306, 5547, 16911⟩,
  ⟨310, -147342, 16949⟩,
  ⟨311, 64343, 16959⟩,
  ⟨317, -48274, 17015⟩,
  ⟨319, 148847, 17034⟩,
  ⟨320, 101027, 17043⟩,
  ⟨323, 126098, 17070⟩,
  ⟨325, 10998, 17089⟩,
  ⟨330, 349999, 17134⟩,
  ⟨331, 302115, 17143⟩,
  ⟨332, 28565, 17152⟩,
  ⟨334, 86767, 17169⟩,
  ⟨342, 9980, 17239⟩,
  ⟨347, 122666, 17282⟩,
  ⟨348, 147958, 17291⟩,
  ⟨353, -4200, 17333⟩,
  ⟨354, -141334, 17341⟩,
  ⟨362, 86876, 17407⟩,
  ⟨364, 45093, 17423⟩,
  ⟨372, -200568, 17488⟩,
  ⟨374, -18924, 17504⟩,
  ⟨376, 13425, 17519⟩,
  ⟨380, 108804, 17551⟩,
  ⟨381, 42124, 17558⟩,
  ⟨384, 87398, 17582⟩,
  ⟨389, 220189, 17620⟩,
  ⟨390, 82038, 17627⟩,
  ⟨391, 213966, 17635⟩,
  ⟨394, 99479, 17657⟩,
  ⟨401, -44747, 17709⟩,
  ⟨402, -159214, 17717⟩,
  ⟨404, -77406, 17732⟩,
  ⟨409, -33806, 17768⟩,
  ⟨410, -73965, 17775⟩,
  ⟨416, -108523, 17818⟩,
  ⟨420, -128991, 17846⟩,
  ⟨425, -14584, 17881⟩,
  ⟨429, -143824, 17909⟩,
  ⟨430, -50473, 17916⟩,
  ⟨433, -75463, 17936⟩,
  ⟨434, -180454, 17943⟩,
  ⟨442, -164039, 17997⟩,
  ⟨445, 57250, 18017⟩,
  ⟨451, 3805, 18057⟩,
  ⟨453, 51949, 18070⟩,
  ⟨465, 38979, 18147⟩,
  ⟨466, 20532, 18153⟩,
  ⟨473, 138019, 18197⟩,
  ⟨474, 26042, 18204⟩,
  ⟨475, 13321, 18210⟩,
  ⟨477, 197053, 18222⟩]
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
def gs : List Gate := [(1, 100), (53, 100), (110, 100), (419, 6915600), (420, 30925600), (421, 100000000), (433, 19611400), (434, 100), (457, 200), (496, 100), (720, 300), (1064, 100), (1451, 10470100), (1453, 100000000), (1483, 100), (3331, 22427600), (3332, 83845500), (3333, 5047800), (6318, 200), (15583, 100), (16200, 6713636315)]

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem weight_spec : ws.all (fun w => decide (0 < w.scale ∧ w.scale ≤ 1048576 ∧
    2^w.exponent ≤ w.scale^2048 ∧ w.scale^2048 ≤ 2^(w.exponent+1))) := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem gate_spec : gs.all (fun g => decide (0 < g.1 ∧ g.1 ≤ 16200)) := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem density_zero : (ws.map Term.index).sum = 0 := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem weight_sum : (ws.map (fun w => |w.weight|)).sum ≤ 15003323517 := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem score_eq : (ws.map Term.score).sum = 142871973380 := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem full_cap : kernelCap ws ≤ ((gs.map Prod.snd).sum : ℕ) := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem cost_bound : (7/5 : ℚ)*(gs.map (fun g => (g.2:ℚ)/(g.1:ℚ))).sum ≤ 1255710 := by decide +kernel
end NoeDyadic.Lower

namespace NoeDyadic.Upper

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
def ws : List Term := [
  ⟨1, -100000000, 0⟩,
  ⟨2, 100000000, 2048⟩,
  ⟨3, 33333333, 3246⟩,
  ⟨4, -25000000, 4096⟩,
  ⟨5, 20000000, 4755⟩,
  ⟨6, -33333333, 5294⟩,
  ⟨7, 14285714, 5749⟩,
  ⟨10, -20000000, 6803⟩,
  ⟨11, 9090909, 7084⟩,
  ⟨12, 8333333, 7342⟩,
  ⟨13, 7692308, 7578⟩,
  ⟨14, -14285714, 7797⟩,
  ⟨15, -6666667, 8001⟩,
  ⟨17, 5882353, 8371⟩,
  ⟨19, 5263158, 8699⟩,
  ⟨20, 5000000, 8851⟩,
  ⟨21, -4761905, 8995⟩,
  ⟨22, -9090909, 9132⟩,
  ⟨23, 4347826, 9264⟩,
  ⟨26, -7692308, 9626⟩,
  ⟨28, 3571429, 9845⟩,
  ⟨29, 3448276, 9949⟩,
  ⟨30, 6666667, 10049⟩,
  ⟨31, 3152738, 10146⟩,
  ⟨33, -2961663, 10330⟩,
  ⟨34, -5882353, 10419⟩,
  ⟨35, -2857143, 10504⟩,
  ⟨37, 1796921, 10668⟩,
  ⟨38, -4381213, 10747⟩,
  ⟨39, -2564103, 10824⟩,
  ⟨41, 2439024, 10972⟩,
  ⟨42, 4761905, 11043⟩,
  ⟨43, 1852088, 11112⟩,
  ⟨44, 2735460, 11180⟩,
  ⟨46, -4347826, 11312⟩,
  ⟨47, 2127660, 11375⟩,
  ⟨51, -1960784, 11617⟩,
  ⟨52, 1923077, 11674⟩,
  ⟨53, 1802882, 11730⟩,
  ⟨54, 82356, 11786⟩,
  ⟨55, -1818182, 11840⟩,
  ⟨57, -1754386, 11945⟩,
  ⟨58, -3448276, 11997⟩,
  ⟨59, 987345, 12047⟩,
  ⟨60, -970889, 12097⟩,
  ⟨62, -1576369, 12194⟩,
  ⟨65, -1538462, 12333⟩,
  ⟨66, 2995983, 12378⟩,
  ⟨67, 1492537, 12423⟩,
  ⟨68, 1470588, 12467⟩,
  ⟨69, -1449275, 12510⟩,
  ⟨70, 2857143, 12552⟩,
  ⟨71, 1408451, 12594⟩,
  ⟨74, -898461, 12716⟩,
  ⟨76, 874817, 12795⟩,
  ⟨77, -1298701, 12834⟩,
  ⟨78, 2420269, 12872⟩,
  ⟨82, -1082695, 13020⟩,
  ⟨84, -1275063, 13091⟩,
  ⟨85, -1202143, 13126⟩,
  ⟨86, -818051, 13160⟩,
  ⟨87, -1149425, 13195⟩,
  ⟨88, -231366, 13228⟩,
  ⟨89, 1123596, 13262⟩,
  ⟨90, -513265, 13295⟩,
  ⟨91, -591276, 13327⟩,
  ⟨92, 991606, 13360⟩,
  ⟨93, -956588, 13392⟩,
  ⟨94, -2127660, 13423⟩,
  ⟨95, -1052632, 13455⟩,
  ⟨97, 924509, 13516⟩,
  ⟨98, 105333, 13546⟩,
  ⟨99, -22880, 13576⟩,
  ⟨101, 990099, 13636⟩,
  ⟨102, 1960784, 13665⟩,
  ⟨103, 378705, 13693⟩,
  ⟨105, 584843, 13750⟩,
  ⟨106, -905357, 13778⟩,
  ⟨110, 517306, 13888⟩,
  ⟨113, -245925, 13967⟩,
  ⟨114, 1359700, 13993⟩,
  ⟨115, -89516, 14019⟩,
  ⟨116, 1094619, 14045⟩,
  ⟨118, -373867, 14095⟩,
  ⟨121, -147526, 14169⟩,
  ⟨122, -354767, 14194⟩,
  ⟨123, -813008, 14218⟩,
  ⟨127, 566396, 14312⟩,
  ⟨128, 42952, 14336⟩,
  ⟨129, -442402, 14358⟩,
  ⟨130, 769231, 14381⟩,
  ⟨131, -142775, 14404⟩,
  ⟨132, -894660, 14426⟩,
  ⟨133, -161402, 14449⟩,
  ⟨134, -463397, 14471⟩,
  ⟨137, 222829, 14536⟩,
  ⟨138, 612808, 14558⟩,
  ⟨140, -640201, 14600⟩,
  ⟨141, -112200, 14621⟩,
  ⟨142, -704225, 14642⟩,
  ⟨143, -67460, 14663⟩,
  ⟨145, -689655, 14704⟩,
  ⟨146, -684932, 14724⟩,
  ⟨149, 671141, 14784⟩,
  ⟨151, 662252, 14824⟩,
  ⟨154, 603383, 14882⟩,
  ⟨156, -509210, 14920⟩,
  ⟨159, -600961, 14976⟩,
  ⟨161, -621118, 15013⟩,
  ⟨162, -27452, 15032⟩,
  ⟨163, 484987, 15050⟩,
  ⟨164, 59318, 15068⟩,
  ⟨166, -13645, 15104⟩,
  ⟨167, 459154, 15121⟩,
  ⟨168, 42293, 15139⟩,
  ⟨169, 137996, 15157⟩,
  ⟨170, 967437, 15174⟩,
  ⟨172, -63344, 15208⟩,
  ⟨174, 890461, 15243⟩,
  ⟨175, 176069, 15260⟩,
  ⟨177, -570992, 15293⟩,
  ⟨178, -273580, 15310⟩,
  ⟨179, -491099, 15326⟩,
  ⟨182, 357281, 15375⟩,
  ⟨183, 230571, 15392⟩,
  ⟨185, -359384, 15424⟩,
  ⟨186, 89157, 15440⟩,
  ⟨188, 705941, 15471⟩,
  ⟨190, 806799, 15503⟩,
  ⟨194, -91469, 15564⟩,
  ⟨196, -54247, 15594⟩,
  ⟨200, -43378, 15654⟩,
  ⟨201, -524865, 15669⟩,
  ⟨203, -272671, 15698⟩,
  ⟨204, -154980, 15713⟩,
  ⟨206, -189353, 15741⟩,
  ⟨207, 94356, 15756⟩,
  ⟨210, -540604, 15798⟩,
  ⟨211, -340912, 15812⟩,
  ⟨213, -58773, 15840⟩,
  ⟨214, -23882, 15854⟩,
  ⟨215, -370418, 15868⟩,
  ⟨216, -20589, 15882⟩,
  ⟨217, -450391, 15895⟩,
  ⟨218, -458716, 15909⟩,
  ⟨221, -349610, 15949⟩,
  ⟨223, 214501, 15976⟩,
  ⟨224, 232885, 15989⟩,
  ⟨226, -319515, 16015⟩,
  ⟨227, 198213, 16028⟩,
  ⟨229, 413969, 16054⟩,
  ⟨230, 502154, 16067⟩,
  ⟨231, 293684, 16080⟩,
  ⟨238, 420168, 16168⟩,
  ⟨241, 9399, 16205⟩,
  ⟨242, 57499, 16217⟩,
  ⟨244, 434180, 16242⟩,
  ⟨245, 3281, 16254⟩,
  ⟨246, 346516, 16266⟩,
  ⟨253, -45802, 16349⟩,
  ⟨254, -603304, 16360⟩,
  ⟨255, 379154, 16372⟩,
  ⟨265, -123060, 16486⟩,
  ⟨269, -44957, 16530⟩,
  ⟨276, -19642, 16606⟩,
  ⟨281, -70809, 16659⟩,
  ⟨282, 38627, 16669⟩,
  ⟨285, 161620, 16701⟩,
  ⟨286, 1709, 16711⟩,
  ⟨289, 19167, 16742⟩,
  ⟨292, 327203, 16772⟩,
  ⟨308, -64626, 16930⟩,
  ⟨309, -177462, 16939⟩,
  ⟨312, -20049, 16968⟩,
  ⟨318, 133836, 17024⟩,
  ⟨319, 44624, 17034⟩,
  ⟨322, 128892, 17061⟩,
  ⟨333, -40882, 17160⟩,
  ⟨334, -229577, 17169⟩,
  ⟨335, -154883, 17178⟩,
  ⟨340, -103496, 17222⟩,
  ⟨341, -59707, 17231⟩,
  ⟨346, -221438, 17274⟩,
  ⟨347, 52115, 17282⟩,
  ⟨349, 188724, 17299⟩,
  ⟨350, 9495, 17308⟩,
  ⟨357, 65917, 17366⟩,
  ⟨359, 12388, 17383⟩,
  ⟨363, 12029, 17415⟩,
  ⟨366, 2970, 17440⟩,
  ⟨367, 153624, 17448⟩,
  ⟨372, 60073, 17488⟩,
  ⟨373, 77753, 17496⟩,
  ⟨382, -47205, 17566⟩,
  ⟨390, -72195, 17627⟩,
  ⟨393, -105882, 17650⟩,
  ⟨406, 50449, 17746⟩,
  ⟨414, 231644, 17804⟩,
  ⟨418, 159058, 17832⟩,
  ⟨419, 71815, 17839⟩,
  ⟨425, 52671, 17881⟩,
  ⟨426, 134972, 17888⟩,
  ⟨428, 11941, 17902⟩,
  ⟨429, 17207, 17909⟩,
  ⟨430, 163610, 17916⟩,
  ⟨434, 204589, 17943⟩,
  ⟨435, 165032, 17950⟩,
  ⟨456, -70267, 18089⟩,
  ⟨460, -338267, 18115⟩,
  ⟨461, -144175, 18121⟩,
  ⟨464, -39241, 18141⟩,
  ⟨470, 32428, 18179⟩,
  ⟨473, 15078, 18197⟩]
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
def gs : List Gate := [(30, 100), (156, 100), (364, 100), (489, 41711000), (490, 11126500), (493, 6190100), (502, 7927500), (515, 33897300), (517, 41322400), (630, 300), (926, 79091000), (1547, 20154900), (1718, 600), (1966, 5928800), (2126, 500), (2306, 100), (2602, 7895900), (2603, 30527600), (2606, 33919200), (2607, 2265100), (2608, 79052900), (2646, 100), (2998, 200), (6520, 100), (13440, 400), (16200, 7057400160)]

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem weight_spec : ws.all (fun w => decide (0 < w.scale ∧ w.scale ≤ 1048576 ∧
    2^w.exponent ≤ w.scale^2048 ∧ w.scale^2048 ≤ 2^(w.exponent+1))) := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem gate_spec : gs.all (fun g => decide (0 < g.1 ∧ g.1 ≤ 16200)) := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem density_zero : (ws.map Term.index).sum = 0 := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem weight_sum : (ws.map (fun w => |w.weight|)).sum ≤ 15787277038 := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem score_eq : (ws.map Term.score).sum = -152850448731 := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem full_cap : kernelCap ws ≤ ((gs.map Prod.snd).sum : ℕ) := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem cost_bound : (7/5 : ℚ)*(gs.map (fun g => (g.2:ℚ)/(g.1:ℚ))).sum ≤ 1229428 := by decide +kernel
end NoeDyadic.Upper

namespace NoeDyadic.Lower
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def fastK (r : ℕ) : ℤ :=
  (100000001:ℤ)*((r/1:ℕ):ℤ) + (
  (-200000000:ℤ)*((r/2:ℕ):ℤ) + (
  (-99999999:ℤ)*((r/3:ℕ):ℤ) + (
  (100000000:ℤ)*((r/4:ℕ):ℤ) + (
  (-100000000:ℤ)*((r/5:ℕ):ℤ) + (
  (199999998:ℤ)*((r/6:ℕ):ℤ) + (
  (-99999998:ℤ)*((r/7:ℕ):ℤ) + (
  (200000000:ℤ)*((r/10:ℕ):ℤ) + (
  (-99999999:ℤ)*((r/11:ℕ):ℤ) + (
  (-99999996:ℤ)*((r/12:ℕ):ℤ) + (
  (-100000004:ℤ)*((r/13:ℕ):ℤ) + (
  (199999996:ℤ)*((r/14:ℕ):ℤ) + (
  (100000005:ℤ)*((r/15:ℕ):ℤ) + (
  (-100000001:ℤ)*((r/17:ℕ):ℤ) + (
  (-100000002:ℤ)*((r/19:ℕ):ℤ) + (
  (-100000000:ℤ)*((r/20:ℕ):ℤ) + (
  (100000005:ℤ)*((r/21:ℕ):ℤ) + (
  (183660532:ℤ)*((r/22:ℕ):ℤ) + (
  (-83660522:ℤ)*((r/23:ℕ):ℤ) + (
  (200000008:ℤ)*((r/26:ℕ):ℤ) + (
  (-100000012:ℤ)*((r/28:ℕ):ℤ) + (
  (-100000004:ℤ)*((r/29:ℕ):ℤ) + (
  (-200000010:ℤ)*((r/30:ℕ):ℤ) + (
  (-99999986:ℤ)*((r/31:ℕ):ℤ) + (
  (99999999:ℤ)*((r/33:ℕ):ℤ) + (
  (200000002:ℤ)*((r/34:ℕ):ℤ) + (
  (100000005:ℤ)*((r/35:ℕ):ℤ) + (
  (-23208084:ℤ)*((r/36:ℕ):ℤ) + (
  (-76791909:ℤ)*((r/37:ℕ):ℤ) + (
  (200000004:ℤ)*((r/38:ℕ):ℤ) + (
  (78087048:ℤ)*((r/39:ℕ):ℤ) + (
  (-10316560:ℤ)*((r/40:ℕ):ℤ) + (
  (-67770499:ℤ)*((r/41:ℕ):ℤ) + (
  (-200000010:ℤ)*((r/42:ℕ):ℤ) + (
  (-99999983:ℤ)*((r/43:ℕ):ℤ) + (
  (-83660544:ℤ)*((r/44:ℕ):ℤ) + (
  (88708378:ℤ)*((r/46:ℕ):ℤ) + (
  (-5047847:ℤ)*((r/47:ℕ):ℤ) + (
  (99999984:ℤ)*((r/51:ℕ):ℤ) + (
  (-100000004:ℤ)*((r/52:ℕ):ℤ) + (
  (-99999976:ℤ)*((r/53:ℕ):ℤ) + (
  (100000010:ℤ)*((r/55:ℕ):ℤ) + (
  (100000002:ℤ)*((r/57:ℕ):ℤ) + (
  (100000004:ℤ)*((r/58:ℕ):ℤ) + (
  (89683440:ℤ)*((r/60:ℕ):ℤ) + (
  (-89683481:ℤ)*((r/61:ℕ):ℤ) + (
  (178317084:ℤ)*((r/62:ℕ):ℤ) + (
  (41330510:ℤ)*((r/65:ℕ):ℤ) + (
  (-203308116:ℤ)*((r/66:ℕ):ℤ) + (
  (-99999984:ℤ)*((r/68:ℕ):ℤ) + (
  (83660499:ℤ)*((r/69:ℕ):ℤ) + (
  (-200000010:ℤ)*((r/70:ℕ):ℤ) + (
  (-100000021:ℤ)*((r/71:ℕ):ℤ) + (
  (18160200:ℤ)*((r/72:ℕ):ℤ) + (
  (-94952122:ℤ)*((r/73:ℕ):ℤ) + (
  (153376766:ℤ)*((r/74:ℕ):ℤ) + (
  (-76584820:ℤ)*((r/76:ℕ):ℤ) + (
  (49407897:ℤ)*((r/77:ℕ):ℤ) + (
  (-127494978:ℤ)*((r/78:ℕ):ℤ) + (
  (-100000017:ℤ)*((r/79:ℕ):ℤ) + (
  (10316560:ℤ)*((r/80:ℕ):ℤ) + (
  (85183486:ℤ)*((r/82:ℕ):ℤ) + (
  (-17412985:ℤ)*((r/83:ℕ):ℤ) + (
  (99999984:ℤ)*((r/84:ℕ):ℤ) + (
  (100000035:ℤ)*((r/85:ℕ):ℤ) + (
  (153563836:ℤ)*((r/86:ℕ):ℤ) + (
  (71912286:ℤ)*((r/87:ℕ):ℤ) + (
  (-25476161:ℤ)*((r/89:ℕ):ℤ) + (
  (94952130:ℤ)*((r/91:ℕ):ℤ) + (
  (23994837:ℤ)*((r/93:ℕ):ℤ) + (
  (-56217295:ℤ)*((r/95:ℕ):ℤ) + (
  (-35438784:ℤ)*((r/96:ℕ):ℤ) + (
  (7994646:ℤ)*((r/99:ℕ):ℤ) + (
  (10316500:ℤ)*((r/100:ℕ):ℤ) + (
  (5047879:ℤ)*((r/101:ℕ):ℤ) + (
  (-150649920:ℤ)*((r/102:ℕ):ℤ) + (
  (-4438824:ℤ)*((r/104:ℕ):ℤ) + (
  (-95561130:ℤ)*((r/105:ℕ):ℤ) + (
  (73075340:ℤ)*((r/106:ℕ):ℤ) + (
  (-7844904:ℤ)*((r/108:ℕ):ℤ) + (
  (-42022334:ℤ)*((r/109:ℕ):ℤ) + (
  (-183660510:ℤ)*((r/110:ℕ):ℤ) + (
  (26009187:ℤ)*((r/111:ℕ):ℤ) + (
  (-49217376:ℤ)*((r/113:ℕ):ℤ) + (
  (-200000004:ℤ)*((r/114:ℕ):ℤ) + (
  (83660545:ℤ)*((r/115:ℕ):ℤ) + (
  (21912930:ℤ)*((r/117:ℕ):ℤ) + (
  (40352224:ℤ)*((r/118:ℕ):ℤ) + (
  (122536799:ℤ)*((r/119:ℕ):ℤ) + (
  (57744120:ℤ)*((r/120:ℕ):ℤ) + (
  (166258306:ℤ)*((r/122:ℕ):ℤ) + (
  (-53733664:ℤ)*((r/124:ℕ):ℤ) + (
  (-33387919:ℤ)*((r/127:ℕ):ℤ) + (
  (-123917560:ℤ)*((r/130:ℕ):ℤ) + (
  (-17412913:ℤ)*((r/131:ℕ):ℤ) + (
  (103308084:ℤ)*((r/132:ℕ):ℤ) + (
  (100000040:ℤ)*((r/133:ℕ):ℤ) + (
  (15351442:ℤ)*((r/134:ℕ):ℤ) + (
  (-24583496:ℤ)*((r/136:ℕ):ℤ) + (
  (-135982578:ℤ)*((r/138:ℕ):ℤ) + (
  (-43493795:ℤ)*((r/139:ℕ):ℤ) + (
  (100000040:ℤ)*((r/140:ℕ):ℤ) + (
  (5047800:ℤ)*((r/141:ℕ):ℤ) + (
  (200000042:ℤ)*((r/142:ℕ):ℤ) + (
  (85373717:ℤ)*((r/143:ℕ):ℤ) + (
  (17791488:ℤ)*((r/144:ℕ):ℤ) + (
  (28087660:ℤ)*((r/145:ℕ):ℤ) + (
  (21886714:ℤ)*((r/146:ℕ):ℤ) + (
  (-62851604:ℤ)*((r/148:ℕ):ℤ) + (
  (-51047532:ℤ)*((r/153:ℕ):ℤ) + (
  (-72308852:ℤ)*((r/154:ℕ):ℤ) + (
  (21092555:ℤ)*((r/155:ℕ):ℤ) + (
  (28315404:ℤ)*((r/156:ℕ):ℤ) + (
  (110864018:ℤ)*((r/158:ℕ):ℤ) + (
  (26924583:ℤ)*((r/159:ℕ):ℤ) + (
  (15141440:ℤ)*((r/160:ℕ):ℤ) + (
  (-121522500:ℤ)*((r/165:ℕ):ℤ) + (
  (-20100184:ℤ)*((r/169:ℕ):ℤ) + (
  (-149350100:ℤ)*((r/170:ℕ):ℤ) + (
  (-31860592:ℤ)*((r/172:ℕ):ℤ) + (
  (-71912286:ℤ)*((r/174:ℕ):ℤ) + (
  (-1109880:ℤ)*((r/180:ℕ):ℤ) + (
  (-39889323:ℤ)*((r/181:ℕ):ℤ) + (
  (-194952212:ℤ)*((r/182:ℕ):ℤ) + (
  (84635670:ℤ)*((r/183:ℕ):ℤ) + (
  (-25520130:ℤ)*((r/186:ℕ):ℤ) + (
  (-8543350:ℤ)*((r/190:ℕ):ℤ) + (
  (-30191561:ℤ)*((r/191:ℕ):ℤ) + (
  (-64561202:ℤ)*((r/193:ℕ):ℤ) + (
  (78907560:ℤ)*((r/194:ℕ):ℤ) + (
  (-38691380:ℤ)*((r/196:ℕ):ℤ) + (
  (-59633673:ℤ)*((r/197:ℕ):ℤ) + (
  (-88347045:ℤ)*((r/199:ℕ):ℤ) + (
  (94952120:ℤ)*((r/202:ℕ):ℤ) + (
  (21438221:ℤ)*((r/203:ℕ):ℤ) + (
  (129211560:ℤ)*((r/204:ℕ):ℤ) + (
  (67770540:ℤ)*((r/205:ℕ):ℤ) + (
  (46828950:ℤ)*((r/206:ℕ):ℤ) + (
  (44460624:ℤ)*((r/208:ℕ):ℤ) + (
  (17730933:ℤ)*((r/209:ℕ):ℤ) + (
  (190979460:ℤ)*((r/210:ℕ):ℤ) + (
  (-63426176:ℤ)*((r/214:ℕ):ℤ) + (
  (42022334:ℤ)*((r/218:ℕ):ℤ) + (
  (-16534338:ℤ)*((r/222:ℕ):ℤ) + (
  (56041446:ℤ)*((r/226:ℕ):ℤ) + (
  (75999924:ℤ)*((r/228:ℕ):ℤ) + (
  (-1323391:ℤ)*((r/229:ℕ):ℤ) + (
  (-36386460:ℤ)*((r/230:ℕ):ℤ) + (
  (-57402576:ℤ)*((r/231:ℕ):ℤ) + (
  (27219526:ℤ)*((r/233:ℕ):ℤ) + (
  (-12916752:ℤ)*((r/236:ℕ):ℤ) + (
  (-6699887:ℤ)*((r/239:ℕ):ℤ) + (
  (-38823120:ℤ)*((r/240:ℕ):ℤ) + (
  (-60235548:ℤ)*((r/244:ℕ):ℤ) + (
  (-3211460:ℤ)*((r/245:ℕ):ℤ) + (
  (-17412864:ℤ)*((r/246:ℕ):ℤ) + (
  (-11055473:ℤ)*((r/247:ℕ):ℤ) + (
  (7096500:ℤ)*((r/249:ℕ):ℤ) + (
  (-13307314:ℤ)*((r/254:ℕ):ℤ) + (
  (-945864:ℤ)*((r/261:ℕ):ℤ) + (
  (12974240:ℤ)*((r/262:ℕ):ℤ) + (
  (-113082186:ℤ)*((r/266:ℕ):ℤ) + (
  (-15351576:ℤ)*((r/268:ℕ):ℤ) + (
  (-17046120:ℤ)*((r/273:ℕ):ℤ) + (
  (3534874:ℤ)*((r/274:ℕ):ℤ) + (
  (-26445228:ℤ)*((r/284:ℕ):ℤ) + (
  (-112816990:ℤ)*((r/286:ℕ):ℤ) + (
  (67770458:ℤ)*((r/287:ℕ):ℤ) + (
  (-7353530:ℤ)*((r/290:ℕ):ℤ) + (
  (-24973562:ℤ)*((r/293:ℕ):ℤ) + (
  (-13733216:ℤ)*((r/296:ℕ):ℤ) + (
  (-7994646:ℤ)*((r/297:ℕ):ℤ) + (
  (64073308:ℤ)*((r/299:ℕ):ℤ) + (
  (42659526:ℤ)*((r/301:ℕ):ℤ) + (
  (12836096:ℤ)*((r/304:ℕ):ℤ) + (
  (1697382:ℤ)*((r/306:ℕ):ℤ) + (
  (-45676020:ℤ)*((r/310:ℕ):ℤ) + (
  (20010673:ℤ)*((r/311:ℕ):ℤ) + (
  (-15302858:ℤ)*((r/317:ℕ):ℤ) + (
  (47482193:ℤ)*((r/319:ℕ):ℤ) + (
  (32328640:ℤ)*((r/320:ℕ):ℤ) + (
  (40729654:ℤ)*((r/323:ℕ):ℤ) + (
  (3574350:ℤ)*((r/325:ℕ):ℤ) + (
  (115499670:ℤ)*((r/330:ℕ):ℤ) + (
  (100000065:ℤ)*((r/331:ℕ):ℤ) + (
  (9483580:ℤ)*((r/332:ℕ):ℤ) + (
  (28980178:ℤ)*((r/334:ℕ):ℤ) + (
  (3413160:ℤ)*((r/342:ℕ):ℤ) + (
  (42565102:ℤ)*((r/347:ℕ):ℤ) + (
  (51489384:ℤ)*((r/348:ℕ):ℤ) + (
  (-1482600:ℤ)*((r/353:ℕ):ℤ) + (
  (-50032236:ℤ)*((r/354:ℕ):ℤ) + (
  (31449112:ℤ)*((r/362:ℕ):ℤ) + (
  (16413852:ℤ)*((r/364:ℕ):ℤ) + (
  (-74611296:ℤ)*((r/372:ℕ):ℤ) + (
  (-7077576:ℤ)*((r/374:ℕ):ℤ) + (
  (5047800:ℤ)*((r/376:ℕ):ℤ) + (
  (41345520:ℤ)*((r/380:ℕ):ℤ) + (
  (16049244:ℤ)*((r/381:ℕ):ℤ) + (
  (33560832:ℤ)*((r/384:ℕ):ℤ) + (
  (85653521:ℤ)*((r/389:ℕ):ℤ) + (
  (31994820:ℤ)*((r/390:ℕ):ℤ) + (
  (83660706:ℤ)*((r/391:ℕ):ℤ) + (
  (39194726:ℤ)*((r/394:ℕ):ℤ) + (
  (-17943547:ℤ)*((r/401:ℕ):ℤ) + (
  (-64004028:ℤ)*((r/402:ℕ):ℤ) + (
  (-31272024:ℤ)*((r/404:ℕ):ℤ) + (
  (-13826654:ℤ)*((r/409:ℕ):ℤ) + (
  (-30325650:ℤ)*((r/410:ℕ):ℤ) + (
  (-45145568:ℤ)*((r/416:ℕ):ℤ) + (
  (-54176220:ℤ)*((r/420:ℕ):ℤ) + (
  (-6198200:ℤ)*((r/425:ℕ):ℤ) + (
  (-61700496:ℤ)*((r/429:ℕ):ℤ) + (
  (-21703390:ℤ)*((r/430:ℕ):ℤ) + (
  (-32675479:ℤ)*((r/433:ℕ):ℤ) + (
  (-78317036:ℤ)*((r/434:ℕ):ℤ) + (
  (-72505238:ℤ)*((r/442:ℕ):ℤ) + (
  (25476250:ℤ)*((r/445:ℕ):ℤ) + (
  (1716055:ℤ)*((r/451:ℕ):ℤ) + (
  (23532897:ℤ)*((r/453:ℕ):ℤ) + (
  (18125235:ℤ)*((r/465:ℕ):ℤ) + (
  (9567912:ℤ)*((r/466:ℕ):ℤ) + (
  (65282987:ℤ)*((r/473:ℕ):ℤ) + (
  (12343908:ℤ)*((r/474:ℕ):ℤ) + (
  (6327475:ℤ)*((r/475:ℕ):ℤ) + (
  (93994281:ℤ)*((r/477:ℕ):ℤ) + (0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def fastB (r : ℕ) : ℤ :=
  (if 1 ≤ r then (100:ℤ) else 0) + (
  (if 53 ≤ r then (100:ℤ) else 0) + (
  (if 110 ≤ r then (100:ℤ) else 0) + (
  (if 419 ≤ r then (6915600:ℤ) else 0) + (
  (if 420 ≤ r then (30925600:ℤ) else 0) + (
  (if 421 ≤ r then (100000000:ℤ) else 0) + (
  (if 433 ≤ r then (19611400:ℤ) else 0) + (
  (if 434 ≤ r then (100:ℤ) else 0) + (
  (if 457 ≤ r then (200:ℤ) else 0) + (
  (if 496 ≤ r then (100:ℤ) else 0) + (
  (if 720 ≤ r then (300:ℤ) else 0) + (
  (if 1064 ≤ r then (100:ℤ) else 0) + (
  (if 1451 ≤ r then (10470100:ℤ) else 0) + (
  (if 1453 ≤ r then (100000000:ℤ) else 0) + (
  (if 1483 ≤ r then (100:ℤ) else 0) + (
  (if 3331 ≤ r then (22427600:ℤ) else 0) + (
  (if 3332 ≤ r then (83845500:ℤ) else 0) + (
  (if 3333 ≤ r then (5047800:ℤ) else 0) + (
  (if 6318 ≤ r then (200:ℤ) else 0) + (
  (if 15583 ≤ r then (100:ℤ) else 0) + (
  (if 16200 ≤ r then (6713636315:ℤ) else 0) + (0)))))))))))))))))))))
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def fast (r : ℕ) : Bool := decide (fastK r ≤ wanted (100000000) r + fastB r)
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem fast_iff (r : ℕ) : fast r = (raw ws gs (100000000)) r := by rfl
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_0 : rows fast 0 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_126 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 126) : fast r := rows_sound cert_0 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_126 : rows fast 126 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_126_253 {r : ℕ} (h1 : 126 ≤ r) (h2 : r < 253) : fast r := rows_sound cert_126 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_253 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 253) : fast r := by
  by_cases h : r < 126
  · exact b_0_126 h1 h
  · exact b_126_253 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_253 : rows fast 253 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_253_379 {r : ℕ} (h1 : 253 ≤ r) (h2 : r < 379) : fast r := rows_sound cert_253 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_379 : rows fast 379 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_379_506 {r : ℕ} (h1 : 379 ≤ r) (h2 : r < 506) : fast r := rows_sound cert_379 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_253_506 {r : ℕ} (h1 : 253 ≤ r) (h2 : r < 506) : fast r := by
  by_cases h : r < 379
  · exact b_253_379 h1 h
  · exact b_379_506 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_506 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 506) : fast r := by
  by_cases h : r < 253
  · exact b_0_253 h1 h
  · exact b_253_506 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_506 : rows fast 506 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_506_632 {r : ℕ} (h1 : 506 ≤ r) (h2 : r < 632) : fast r := rows_sound cert_506 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_632 : rows fast 632 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_632_759 {r : ℕ} (h1 : 632 ≤ r) (h2 : r < 759) : fast r := rows_sound cert_632 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_506_759 {r : ℕ} (h1 : 506 ≤ r) (h2 : r < 759) : fast r := by
  by_cases h : r < 632
  · exact b_506_632 h1 h
  · exact b_632_759 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_759 : rows fast 759 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_759_885 {r : ℕ} (h1 : 759 ≤ r) (h2 : r < 885) : fast r := rows_sound cert_759 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_885 : rows fast 885 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_885_1012 {r : ℕ} (h1 : 885 ≤ r) (h2 : r < 1012) : fast r := rows_sound cert_885 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_759_1012 {r : ℕ} (h1 : 759 ≤ r) (h2 : r < 1012) : fast r := by
  by_cases h : r < 885
  · exact b_759_885 h1 h
  · exact b_885_1012 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_506_1012 {r : ℕ} (h1 : 506 ≤ r) (h2 : r < 1012) : fast r := by
  by_cases h : r < 759
  · exact b_506_759 h1 h
  · exact b_759_1012 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_1012 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 1012) : fast r := by
  by_cases h : r < 506
  · exact b_0_506 h1 h
  · exact b_506_1012 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1012 : rows fast 1012 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1012_1138 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 1138) : fast r := rows_sound cert_1012 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1138 : rows fast 1138 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1138_1265 {r : ℕ} (h1 : 1138 ≤ r) (h2 : r < 1265) : fast r := rows_sound cert_1138 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1012_1265 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 1265) : fast r := by
  by_cases h : r < 1138
  · exact b_1012_1138 h1 h
  · exact b_1138_1265 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1265 : rows fast 1265 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1265_1391 {r : ℕ} (h1 : 1265 ≤ r) (h2 : r < 1391) : fast r := rows_sound cert_1265 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1391 : rows fast 1391 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1391_1518 {r : ℕ} (h1 : 1391 ≤ r) (h2 : r < 1518) : fast r := rows_sound cert_1391 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1265_1518 {r : ℕ} (h1 : 1265 ≤ r) (h2 : r < 1518) : fast r := by
  by_cases h : r < 1391
  · exact b_1265_1391 h1 h
  · exact b_1391_1518 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1012_1518 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 1518) : fast r := by
  by_cases h : r < 1265
  · exact b_1012_1265 h1 h
  · exact b_1265_1518 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1518 : rows fast 1518 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1518_1644 {r : ℕ} (h1 : 1518 ≤ r) (h2 : r < 1644) : fast r := rows_sound cert_1518 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1644 : rows fast 1644 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1644_1771 {r : ℕ} (h1 : 1644 ≤ r) (h2 : r < 1771) : fast r := rows_sound cert_1644 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1518_1771 {r : ℕ} (h1 : 1518 ≤ r) (h2 : r < 1771) : fast r := by
  by_cases h : r < 1644
  · exact b_1518_1644 h1 h
  · exact b_1644_1771 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1771 : rows fast 1771 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1771_1898 {r : ℕ} (h1 : 1771 ≤ r) (h2 : r < 1898) : fast r := rows_sound cert_1771 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1898 : rows fast 1898 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1898_2025 {r : ℕ} (h1 : 1898 ≤ r) (h2 : r < 2025) : fast r := rows_sound cert_1898 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1771_2025 {r : ℕ} (h1 : 1771 ≤ r) (h2 : r < 2025) : fast r := by
  by_cases h : r < 1898
  · exact b_1771_1898 h1 h
  · exact b_1898_2025 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1518_2025 {r : ℕ} (h1 : 1518 ≤ r) (h2 : r < 2025) : fast r := by
  by_cases h : r < 1771
  · exact b_1518_1771 h1 h
  · exact b_1771_2025 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1012_2025 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 2025) : fast r := by
  by_cases h : r < 1518
  · exact b_1012_1518 h1 h
  · exact b_1518_2025 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_2025 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 2025) : fast r := by
  by_cases h : r < 1012
  · exact b_0_1012 h1 h
  · exact b_1012_2025 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2025 : rows fast 2025 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2025_2151 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 2151) : fast r := rows_sound cert_2025 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2151 : rows fast 2151 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2151_2278 {r : ℕ} (h1 : 2151 ≤ r) (h2 : r < 2278) : fast r := rows_sound cert_2151 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2025_2278 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 2278) : fast r := by
  by_cases h : r < 2151
  · exact b_2025_2151 h1 h
  · exact b_2151_2278 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2278 : rows fast 2278 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2278_2404 {r : ℕ} (h1 : 2278 ≤ r) (h2 : r < 2404) : fast r := rows_sound cert_2278 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2404 : rows fast 2404 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2404_2531 {r : ℕ} (h1 : 2404 ≤ r) (h2 : r < 2531) : fast r := rows_sound cert_2404 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2278_2531 {r : ℕ} (h1 : 2278 ≤ r) (h2 : r < 2531) : fast r := by
  by_cases h : r < 2404
  · exact b_2278_2404 h1 h
  · exact b_2404_2531 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2025_2531 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 2531) : fast r := by
  by_cases h : r < 2278
  · exact b_2025_2278 h1 h
  · exact b_2278_2531 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2531 : rows fast 2531 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2531_2657 {r : ℕ} (h1 : 2531 ≤ r) (h2 : r < 2657) : fast r := rows_sound cert_2531 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2657 : rows fast 2657 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2657_2784 {r : ℕ} (h1 : 2657 ≤ r) (h2 : r < 2784) : fast r := rows_sound cert_2657 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2531_2784 {r : ℕ} (h1 : 2531 ≤ r) (h2 : r < 2784) : fast r := by
  by_cases h : r < 2657
  · exact b_2531_2657 h1 h
  · exact b_2657_2784 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2784 : rows fast 2784 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2784_2910 {r : ℕ} (h1 : 2784 ≤ r) (h2 : r < 2910) : fast r := rows_sound cert_2784 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2910 : rows fast 2910 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2910_3037 {r : ℕ} (h1 : 2910 ≤ r) (h2 : r < 3037) : fast r := rows_sound cert_2910 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2784_3037 {r : ℕ} (h1 : 2784 ≤ r) (h2 : r < 3037) : fast r := by
  by_cases h : r < 2910
  · exact b_2784_2910 h1 h
  · exact b_2910_3037 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2531_3037 {r : ℕ} (h1 : 2531 ≤ r) (h2 : r < 3037) : fast r := by
  by_cases h : r < 2784
  · exact b_2531_2784 h1 h
  · exact b_2784_3037 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2025_3037 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 3037) : fast r := by
  by_cases h : r < 2531
  · exact b_2025_2531 h1 h
  · exact b_2531_3037 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3037 : rows fast 3037 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3037_3163 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 3163) : fast r := rows_sound cert_3037 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3163 : rows fast 3163 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3163_3290 {r : ℕ} (h1 : 3163 ≤ r) (h2 : r < 3290) : fast r := rows_sound cert_3163 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3037_3290 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 3290) : fast r := by
  by_cases h : r < 3163
  · exact b_3037_3163 h1 h
  · exact b_3163_3290 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3290 : rows fast 3290 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3290_3416 {r : ℕ} (h1 : 3290 ≤ r) (h2 : r < 3416) : fast r := rows_sound cert_3290 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3416 : rows fast 3416 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3416_3543 {r : ℕ} (h1 : 3416 ≤ r) (h2 : r < 3543) : fast r := rows_sound cert_3416 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3290_3543 {r : ℕ} (h1 : 3290 ≤ r) (h2 : r < 3543) : fast r := by
  by_cases h : r < 3416
  · exact b_3290_3416 h1 h
  · exact b_3416_3543 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3037_3543 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 3543) : fast r := by
  by_cases h : r < 3290
  · exact b_3037_3290 h1 h
  · exact b_3290_3543 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3543 : rows fast 3543 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3543_3669 {r : ℕ} (h1 : 3543 ≤ r) (h2 : r < 3669) : fast r := rows_sound cert_3543 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3669 : rows fast 3669 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3669_3796 {r : ℕ} (h1 : 3669 ≤ r) (h2 : r < 3796) : fast r := rows_sound cert_3669 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3543_3796 {r : ℕ} (h1 : 3543 ≤ r) (h2 : r < 3796) : fast r := by
  by_cases h : r < 3669
  · exact b_3543_3669 h1 h
  · exact b_3669_3796 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3796 : rows fast 3796 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3796_3923 {r : ℕ} (h1 : 3796 ≤ r) (h2 : r < 3923) : fast r := rows_sound cert_3796 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3923 : rows fast 3923 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3923_4050 {r : ℕ} (h1 : 3923 ≤ r) (h2 : r < 4050) : fast r := rows_sound cert_3923 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3796_4050 {r : ℕ} (h1 : 3796 ≤ r) (h2 : r < 4050) : fast r := by
  by_cases h : r < 3923
  · exact b_3796_3923 h1 h
  · exact b_3923_4050 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3543_4050 {r : ℕ} (h1 : 3543 ≤ r) (h2 : r < 4050) : fast r := by
  by_cases h : r < 3796
  · exact b_3543_3796 h1 h
  · exact b_3796_4050 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3037_4050 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 4050) : fast r := by
  by_cases h : r < 3543
  · exact b_3037_3543 h1 h
  · exact b_3543_4050 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2025_4050 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 4050) : fast r := by
  by_cases h : r < 3037
  · exact b_2025_3037 h1 h
  · exact b_3037_4050 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_4050 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 4050) : fast r := by
  by_cases h : r < 2025
  · exact b_0_2025 h1 h
  · exact b_2025_4050 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4050 : rows fast 4050 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_4176 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 4176) : fast r := rows_sound cert_4050 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4176 : rows fast 4176 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4176_4303 {r : ℕ} (h1 : 4176 ≤ r) (h2 : r < 4303) : fast r := rows_sound cert_4176 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_4303 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 4303) : fast r := by
  by_cases h : r < 4176
  · exact b_4050_4176 h1 h
  · exact b_4176_4303 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4303 : rows fast 4303 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4303_4429 {r : ℕ} (h1 : 4303 ≤ r) (h2 : r < 4429) : fast r := rows_sound cert_4303 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4429 : rows fast 4429 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4429_4556 {r : ℕ} (h1 : 4429 ≤ r) (h2 : r < 4556) : fast r := rows_sound cert_4429 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4303_4556 {r : ℕ} (h1 : 4303 ≤ r) (h2 : r < 4556) : fast r := by
  by_cases h : r < 4429
  · exact b_4303_4429 h1 h
  · exact b_4429_4556 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_4556 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 4556) : fast r := by
  by_cases h : r < 4303
  · exact b_4050_4303 h1 h
  · exact b_4303_4556 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4556 : rows fast 4556 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4556_4682 {r : ℕ} (h1 : 4556 ≤ r) (h2 : r < 4682) : fast r := rows_sound cert_4556 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4682 : rows fast 4682 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4682_4809 {r : ℕ} (h1 : 4682 ≤ r) (h2 : r < 4809) : fast r := rows_sound cert_4682 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4556_4809 {r : ℕ} (h1 : 4556 ≤ r) (h2 : r < 4809) : fast r := by
  by_cases h : r < 4682
  · exact b_4556_4682 h1 h
  · exact b_4682_4809 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4809 : rows fast 4809 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4809_4935 {r : ℕ} (h1 : 4809 ≤ r) (h2 : r < 4935) : fast r := rows_sound cert_4809 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4935 : rows fast 4935 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4935_5062 {r : ℕ} (h1 : 4935 ≤ r) (h2 : r < 5062) : fast r := rows_sound cert_4935 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4809_5062 {r : ℕ} (h1 : 4809 ≤ r) (h2 : r < 5062) : fast r := by
  by_cases h : r < 4935
  · exact b_4809_4935 h1 h
  · exact b_4935_5062 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4556_5062 {r : ℕ} (h1 : 4556 ≤ r) (h2 : r < 5062) : fast r := by
  by_cases h : r < 4809
  · exact b_4556_4809 h1 h
  · exact b_4809_5062 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_5062 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 5062) : fast r := by
  by_cases h : r < 4556
  · exact b_4050_4556 h1 h
  · exact b_4556_5062 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5062 : rows fast 5062 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5062_5188 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 5188) : fast r := rows_sound cert_5062 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5188 : rows fast 5188 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5188_5315 {r : ℕ} (h1 : 5188 ≤ r) (h2 : r < 5315) : fast r := rows_sound cert_5188 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5062_5315 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 5315) : fast r := by
  by_cases h : r < 5188
  · exact b_5062_5188 h1 h
  · exact b_5188_5315 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5315 : rows fast 5315 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5315_5441 {r : ℕ} (h1 : 5315 ≤ r) (h2 : r < 5441) : fast r := rows_sound cert_5315 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5441 : rows fast 5441 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5441_5568 {r : ℕ} (h1 : 5441 ≤ r) (h2 : r < 5568) : fast r := rows_sound cert_5441 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5315_5568 {r : ℕ} (h1 : 5315 ≤ r) (h2 : r < 5568) : fast r := by
  by_cases h : r < 5441
  · exact b_5315_5441 h1 h
  · exact b_5441_5568 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5062_5568 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 5568) : fast r := by
  by_cases h : r < 5315
  · exact b_5062_5315 h1 h
  · exact b_5315_5568 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5568 : rows fast 5568 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5568_5694 {r : ℕ} (h1 : 5568 ≤ r) (h2 : r < 5694) : fast r := rows_sound cert_5568 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5694 : rows fast 5694 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5694_5821 {r : ℕ} (h1 : 5694 ≤ r) (h2 : r < 5821) : fast r := rows_sound cert_5694 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5568_5821 {r : ℕ} (h1 : 5568 ≤ r) (h2 : r < 5821) : fast r := by
  by_cases h : r < 5694
  · exact b_5568_5694 h1 h
  · exact b_5694_5821 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5821 : rows fast 5821 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5821_5948 {r : ℕ} (h1 : 5821 ≤ r) (h2 : r < 5948) : fast r := rows_sound cert_5821 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5948 : rows fast 5948 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5948_6075 {r : ℕ} (h1 : 5948 ≤ r) (h2 : r < 6075) : fast r := rows_sound cert_5948 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5821_6075 {r : ℕ} (h1 : 5821 ≤ r) (h2 : r < 6075) : fast r := by
  by_cases h : r < 5948
  · exact b_5821_5948 h1 h
  · exact b_5948_6075 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5568_6075 {r : ℕ} (h1 : 5568 ≤ r) (h2 : r < 6075) : fast r := by
  by_cases h : r < 5821
  · exact b_5568_5821 h1 h
  · exact b_5821_6075 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5062_6075 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 6075) : fast r := by
  by_cases h : r < 5568
  · exact b_5062_5568 h1 h
  · exact b_5568_6075 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_6075 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 6075) : fast r := by
  by_cases h : r < 5062
  · exact b_4050_5062 h1 h
  · exact b_5062_6075 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6075 : rows fast 6075 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6075_6201 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 6201) : fast r := rows_sound cert_6075 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6201 : rows fast 6201 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6201_6328 {r : ℕ} (h1 : 6201 ≤ r) (h2 : r < 6328) : fast r := rows_sound cert_6201 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6075_6328 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 6328) : fast r := by
  by_cases h : r < 6201
  · exact b_6075_6201 h1 h
  · exact b_6201_6328 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6328 : rows fast 6328 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6328_6454 {r : ℕ} (h1 : 6328 ≤ r) (h2 : r < 6454) : fast r := rows_sound cert_6328 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6454 : rows fast 6454 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6454_6581 {r : ℕ} (h1 : 6454 ≤ r) (h2 : r < 6581) : fast r := rows_sound cert_6454 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6328_6581 {r : ℕ} (h1 : 6328 ≤ r) (h2 : r < 6581) : fast r := by
  by_cases h : r < 6454
  · exact b_6328_6454 h1 h
  · exact b_6454_6581 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6075_6581 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 6581) : fast r := by
  by_cases h : r < 6328
  · exact b_6075_6328 h1 h
  · exact b_6328_6581 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6581 : rows fast 6581 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6581_6707 {r : ℕ} (h1 : 6581 ≤ r) (h2 : r < 6707) : fast r := rows_sound cert_6581 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6707 : rows fast 6707 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6707_6834 {r : ℕ} (h1 : 6707 ≤ r) (h2 : r < 6834) : fast r := rows_sound cert_6707 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6581_6834 {r : ℕ} (h1 : 6581 ≤ r) (h2 : r < 6834) : fast r := by
  by_cases h : r < 6707
  · exact b_6581_6707 h1 h
  · exact b_6707_6834 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6834 : rows fast 6834 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6834_6960 {r : ℕ} (h1 : 6834 ≤ r) (h2 : r < 6960) : fast r := rows_sound cert_6834 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6960 : rows fast 6960 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6960_7087 {r : ℕ} (h1 : 6960 ≤ r) (h2 : r < 7087) : fast r := rows_sound cert_6960 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6834_7087 {r : ℕ} (h1 : 6834 ≤ r) (h2 : r < 7087) : fast r := by
  by_cases h : r < 6960
  · exact b_6834_6960 h1 h
  · exact b_6960_7087 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6581_7087 {r : ℕ} (h1 : 6581 ≤ r) (h2 : r < 7087) : fast r := by
  by_cases h : r < 6834
  · exact b_6581_6834 h1 h
  · exact b_6834_7087 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6075_7087 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 7087) : fast r := by
  by_cases h : r < 6581
  · exact b_6075_6581 h1 h
  · exact b_6581_7087 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7087 : rows fast 7087 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7087_7213 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 7213) : fast r := rows_sound cert_7087 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7213 : rows fast 7213 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7213_7340 {r : ℕ} (h1 : 7213 ≤ r) (h2 : r < 7340) : fast r := rows_sound cert_7213 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7087_7340 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 7340) : fast r := by
  by_cases h : r < 7213
  · exact b_7087_7213 h1 h
  · exact b_7213_7340 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7340 : rows fast 7340 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7340_7466 {r : ℕ} (h1 : 7340 ≤ r) (h2 : r < 7466) : fast r := rows_sound cert_7340 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7466 : rows fast 7466 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7466_7593 {r : ℕ} (h1 : 7466 ≤ r) (h2 : r < 7593) : fast r := rows_sound cert_7466 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7340_7593 {r : ℕ} (h1 : 7340 ≤ r) (h2 : r < 7593) : fast r := by
  by_cases h : r < 7466
  · exact b_7340_7466 h1 h
  · exact b_7466_7593 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7087_7593 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 7593) : fast r := by
  by_cases h : r < 7340
  · exact b_7087_7340 h1 h
  · exact b_7340_7593 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7593 : rows fast 7593 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7593_7719 {r : ℕ} (h1 : 7593 ≤ r) (h2 : r < 7719) : fast r := rows_sound cert_7593 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7719 : rows fast 7719 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7719_7846 {r : ℕ} (h1 : 7719 ≤ r) (h2 : r < 7846) : fast r := rows_sound cert_7719 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7593_7846 {r : ℕ} (h1 : 7593 ≤ r) (h2 : r < 7846) : fast r := by
  by_cases h : r < 7719
  · exact b_7593_7719 h1 h
  · exact b_7719_7846 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7846 : rows fast 7846 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7846_7973 {r : ℕ} (h1 : 7846 ≤ r) (h2 : r < 7973) : fast r := rows_sound cert_7846 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7973 : rows fast 7973 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7973_8100 {r : ℕ} (h1 : 7973 ≤ r) (h2 : r < 8100) : fast r := rows_sound cert_7973 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7846_8100 {r : ℕ} (h1 : 7846 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 7973
  · exact b_7846_7973 h1 h
  · exact b_7973_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7593_8100 {r : ℕ} (h1 : 7593 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 7846
  · exact b_7593_7846 h1 h
  · exact b_7846_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7087_8100 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 7593
  · exact b_7087_7593 h1 h
  · exact b_7593_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6075_8100 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 7087
  · exact b_6075_7087 h1 h
  · exact b_7087_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_8100 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 6075
  · exact b_4050_6075 h1 h
  · exact b_6075_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_8100 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 4050
  · exact b_0_4050 h1 h
  · exact b_4050_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8100 : rows fast 8100 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_8226 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 8226) : fast r := rows_sound cert_8100 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8226 : rows fast 8226 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8226_8353 {r : ℕ} (h1 : 8226 ≤ r) (h2 : r < 8353) : fast r := rows_sound cert_8226 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_8353 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 8353) : fast r := by
  by_cases h : r < 8226
  · exact b_8100_8226 h1 h
  · exact b_8226_8353 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8353 : rows fast 8353 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8353_8479 {r : ℕ} (h1 : 8353 ≤ r) (h2 : r < 8479) : fast r := rows_sound cert_8353 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8479 : rows fast 8479 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8479_8606 {r : ℕ} (h1 : 8479 ≤ r) (h2 : r < 8606) : fast r := rows_sound cert_8479 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8353_8606 {r : ℕ} (h1 : 8353 ≤ r) (h2 : r < 8606) : fast r := by
  by_cases h : r < 8479
  · exact b_8353_8479 h1 h
  · exact b_8479_8606 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_8606 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 8606) : fast r := by
  by_cases h : r < 8353
  · exact b_8100_8353 h1 h
  · exact b_8353_8606 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8606 : rows fast 8606 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8606_8732 {r : ℕ} (h1 : 8606 ≤ r) (h2 : r < 8732) : fast r := rows_sound cert_8606 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8732 : rows fast 8732 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8732_8859 {r : ℕ} (h1 : 8732 ≤ r) (h2 : r < 8859) : fast r := rows_sound cert_8732 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8606_8859 {r : ℕ} (h1 : 8606 ≤ r) (h2 : r < 8859) : fast r := by
  by_cases h : r < 8732
  · exact b_8606_8732 h1 h
  · exact b_8732_8859 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8859 : rows fast 8859 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8859_8985 {r : ℕ} (h1 : 8859 ≤ r) (h2 : r < 8985) : fast r := rows_sound cert_8859 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8985 : rows fast 8985 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8985_9112 {r : ℕ} (h1 : 8985 ≤ r) (h2 : r < 9112) : fast r := rows_sound cert_8985 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8859_9112 {r : ℕ} (h1 : 8859 ≤ r) (h2 : r < 9112) : fast r := by
  by_cases h : r < 8985
  · exact b_8859_8985 h1 h
  · exact b_8985_9112 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8606_9112 {r : ℕ} (h1 : 8606 ≤ r) (h2 : r < 9112) : fast r := by
  by_cases h : r < 8859
  · exact b_8606_8859 h1 h
  · exact b_8859_9112 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_9112 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 9112) : fast r := by
  by_cases h : r < 8606
  · exact b_8100_8606 h1 h
  · exact b_8606_9112 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9112 : rows fast 9112 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9112_9238 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 9238) : fast r := rows_sound cert_9112 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9238 : rows fast 9238 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9238_9365 {r : ℕ} (h1 : 9238 ≤ r) (h2 : r < 9365) : fast r := rows_sound cert_9238 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9112_9365 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 9365) : fast r := by
  by_cases h : r < 9238
  · exact b_9112_9238 h1 h
  · exact b_9238_9365 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9365 : rows fast 9365 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9365_9491 {r : ℕ} (h1 : 9365 ≤ r) (h2 : r < 9491) : fast r := rows_sound cert_9365 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9491 : rows fast 9491 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9491_9618 {r : ℕ} (h1 : 9491 ≤ r) (h2 : r < 9618) : fast r := rows_sound cert_9491 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9365_9618 {r : ℕ} (h1 : 9365 ≤ r) (h2 : r < 9618) : fast r := by
  by_cases h : r < 9491
  · exact b_9365_9491 h1 h
  · exact b_9491_9618 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9112_9618 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 9618) : fast r := by
  by_cases h : r < 9365
  · exact b_9112_9365 h1 h
  · exact b_9365_9618 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9618 : rows fast 9618 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9618_9744 {r : ℕ} (h1 : 9618 ≤ r) (h2 : r < 9744) : fast r := rows_sound cert_9618 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9744 : rows fast 9744 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9744_9871 {r : ℕ} (h1 : 9744 ≤ r) (h2 : r < 9871) : fast r := rows_sound cert_9744 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9618_9871 {r : ℕ} (h1 : 9618 ≤ r) (h2 : r < 9871) : fast r := by
  by_cases h : r < 9744
  · exact b_9618_9744 h1 h
  · exact b_9744_9871 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9871 : rows fast 9871 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9871_9998 {r : ℕ} (h1 : 9871 ≤ r) (h2 : r < 9998) : fast r := rows_sound cert_9871 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9998 : rows fast 9998 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9998_10125 {r : ℕ} (h1 : 9998 ≤ r) (h2 : r < 10125) : fast r := rows_sound cert_9998 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9871_10125 {r : ℕ} (h1 : 9871 ≤ r) (h2 : r < 10125) : fast r := by
  by_cases h : r < 9998
  · exact b_9871_9998 h1 h
  · exact b_9998_10125 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9618_10125 {r : ℕ} (h1 : 9618 ≤ r) (h2 : r < 10125) : fast r := by
  by_cases h : r < 9871
  · exact b_9618_9871 h1 h
  · exact b_9871_10125 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9112_10125 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 10125) : fast r := by
  by_cases h : r < 9618
  · exact b_9112_9618 h1 h
  · exact b_9618_10125 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_10125 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 10125) : fast r := by
  by_cases h : r < 9112
  · exact b_8100_9112 h1 h
  · exact b_9112_10125 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10125 : rows fast 10125 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10125_10251 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 10251) : fast r := rows_sound cert_10125 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10251 : rows fast 10251 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10251_10378 {r : ℕ} (h1 : 10251 ≤ r) (h2 : r < 10378) : fast r := rows_sound cert_10251 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10125_10378 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 10378) : fast r := by
  by_cases h : r < 10251
  · exact b_10125_10251 h1 h
  · exact b_10251_10378 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10378 : rows fast 10378 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10378_10504 {r : ℕ} (h1 : 10378 ≤ r) (h2 : r < 10504) : fast r := rows_sound cert_10378 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10504 : rows fast 10504 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10504_10631 {r : ℕ} (h1 : 10504 ≤ r) (h2 : r < 10631) : fast r := rows_sound cert_10504 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10378_10631 {r : ℕ} (h1 : 10378 ≤ r) (h2 : r < 10631) : fast r := by
  by_cases h : r < 10504
  · exact b_10378_10504 h1 h
  · exact b_10504_10631 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10125_10631 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 10631) : fast r := by
  by_cases h : r < 10378
  · exact b_10125_10378 h1 h
  · exact b_10378_10631 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10631 : rows fast 10631 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10631_10757 {r : ℕ} (h1 : 10631 ≤ r) (h2 : r < 10757) : fast r := rows_sound cert_10631 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10757 : rows fast 10757 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10757_10884 {r : ℕ} (h1 : 10757 ≤ r) (h2 : r < 10884) : fast r := rows_sound cert_10757 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10631_10884 {r : ℕ} (h1 : 10631 ≤ r) (h2 : r < 10884) : fast r := by
  by_cases h : r < 10757
  · exact b_10631_10757 h1 h
  · exact b_10757_10884 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10884 : rows fast 10884 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10884_11010 {r : ℕ} (h1 : 10884 ≤ r) (h2 : r < 11010) : fast r := rows_sound cert_10884 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11010 : rows fast 11010 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11010_11137 {r : ℕ} (h1 : 11010 ≤ r) (h2 : r < 11137) : fast r := rows_sound cert_11010 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10884_11137 {r : ℕ} (h1 : 10884 ≤ r) (h2 : r < 11137) : fast r := by
  by_cases h : r < 11010
  · exact b_10884_11010 h1 h
  · exact b_11010_11137 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10631_11137 {r : ℕ} (h1 : 10631 ≤ r) (h2 : r < 11137) : fast r := by
  by_cases h : r < 10884
  · exact b_10631_10884 h1 h
  · exact b_10884_11137 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10125_11137 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 11137) : fast r := by
  by_cases h : r < 10631
  · exact b_10125_10631 h1 h
  · exact b_10631_11137 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11137 : rows fast 11137 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11137_11263 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 11263) : fast r := rows_sound cert_11137 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11263 : rows fast 11263 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11263_11390 {r : ℕ} (h1 : 11263 ≤ r) (h2 : r < 11390) : fast r := rows_sound cert_11263 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11137_11390 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 11390) : fast r := by
  by_cases h : r < 11263
  · exact b_11137_11263 h1 h
  · exact b_11263_11390 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11390 : rows fast 11390 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11390_11516 {r : ℕ} (h1 : 11390 ≤ r) (h2 : r < 11516) : fast r := rows_sound cert_11390 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11516 : rows fast 11516 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11516_11643 {r : ℕ} (h1 : 11516 ≤ r) (h2 : r < 11643) : fast r := rows_sound cert_11516 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11390_11643 {r : ℕ} (h1 : 11390 ≤ r) (h2 : r < 11643) : fast r := by
  by_cases h : r < 11516
  · exact b_11390_11516 h1 h
  · exact b_11516_11643 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11137_11643 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 11643) : fast r := by
  by_cases h : r < 11390
  · exact b_11137_11390 h1 h
  · exact b_11390_11643 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11643 : rows fast 11643 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11643_11769 {r : ℕ} (h1 : 11643 ≤ r) (h2 : r < 11769) : fast r := rows_sound cert_11643 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11769 : rows fast 11769 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11769_11896 {r : ℕ} (h1 : 11769 ≤ r) (h2 : r < 11896) : fast r := rows_sound cert_11769 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11643_11896 {r : ℕ} (h1 : 11643 ≤ r) (h2 : r < 11896) : fast r := by
  by_cases h : r < 11769
  · exact b_11643_11769 h1 h
  · exact b_11769_11896 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11896 : rows fast 11896 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11896_12023 {r : ℕ} (h1 : 11896 ≤ r) (h2 : r < 12023) : fast r := rows_sound cert_11896 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12023 : rows fast 12023 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12023_12150 {r : ℕ} (h1 : 12023 ≤ r) (h2 : r < 12150) : fast r := rows_sound cert_12023 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11896_12150 {r : ℕ} (h1 : 11896 ≤ r) (h2 : r < 12150) : fast r := by
  by_cases h : r < 12023
  · exact b_11896_12023 h1 h
  · exact b_12023_12150 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11643_12150 {r : ℕ} (h1 : 11643 ≤ r) (h2 : r < 12150) : fast r := by
  by_cases h : r < 11896
  · exact b_11643_11896 h1 h
  · exact b_11896_12150 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11137_12150 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 12150) : fast r := by
  by_cases h : r < 11643
  · exact b_11137_11643 h1 h
  · exact b_11643_12150 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10125_12150 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 12150) : fast r := by
  by_cases h : r < 11137
  · exact b_10125_11137 h1 h
  · exact b_11137_12150 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_12150 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 12150) : fast r := by
  by_cases h : r < 10125
  · exact b_8100_10125 h1 h
  · exact b_10125_12150 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12150 : rows fast 12150 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_12276 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 12276) : fast r := rows_sound cert_12150 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12276 : rows fast 12276 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12276_12403 {r : ℕ} (h1 : 12276 ≤ r) (h2 : r < 12403) : fast r := rows_sound cert_12276 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_12403 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 12403) : fast r := by
  by_cases h : r < 12276
  · exact b_12150_12276 h1 h
  · exact b_12276_12403 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12403 : rows fast 12403 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12403_12529 {r : ℕ} (h1 : 12403 ≤ r) (h2 : r < 12529) : fast r := rows_sound cert_12403 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12529 : rows fast 12529 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12529_12656 {r : ℕ} (h1 : 12529 ≤ r) (h2 : r < 12656) : fast r := rows_sound cert_12529 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12403_12656 {r : ℕ} (h1 : 12403 ≤ r) (h2 : r < 12656) : fast r := by
  by_cases h : r < 12529
  · exact b_12403_12529 h1 h
  · exact b_12529_12656 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_12656 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 12656) : fast r := by
  by_cases h : r < 12403
  · exact b_12150_12403 h1 h
  · exact b_12403_12656 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12656 : rows fast 12656 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12656_12782 {r : ℕ} (h1 : 12656 ≤ r) (h2 : r < 12782) : fast r := rows_sound cert_12656 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12782 : rows fast 12782 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12782_12909 {r : ℕ} (h1 : 12782 ≤ r) (h2 : r < 12909) : fast r := rows_sound cert_12782 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12656_12909 {r : ℕ} (h1 : 12656 ≤ r) (h2 : r < 12909) : fast r := by
  by_cases h : r < 12782
  · exact b_12656_12782 h1 h
  · exact b_12782_12909 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12909 : rows fast 12909 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12909_13035 {r : ℕ} (h1 : 12909 ≤ r) (h2 : r < 13035) : fast r := rows_sound cert_12909 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13035 : rows fast 13035 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13035_13162 {r : ℕ} (h1 : 13035 ≤ r) (h2 : r < 13162) : fast r := rows_sound cert_13035 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12909_13162 {r : ℕ} (h1 : 12909 ≤ r) (h2 : r < 13162) : fast r := by
  by_cases h : r < 13035
  · exact b_12909_13035 h1 h
  · exact b_13035_13162 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12656_13162 {r : ℕ} (h1 : 12656 ≤ r) (h2 : r < 13162) : fast r := by
  by_cases h : r < 12909
  · exact b_12656_12909 h1 h
  · exact b_12909_13162 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_13162 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 13162) : fast r := by
  by_cases h : r < 12656
  · exact b_12150_12656 h1 h
  · exact b_12656_13162 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13162 : rows fast 13162 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13162_13288 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 13288) : fast r := rows_sound cert_13162 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13288 : rows fast 13288 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13288_13415 {r : ℕ} (h1 : 13288 ≤ r) (h2 : r < 13415) : fast r := rows_sound cert_13288 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13162_13415 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 13415) : fast r := by
  by_cases h : r < 13288
  · exact b_13162_13288 h1 h
  · exact b_13288_13415 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13415 : rows fast 13415 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13415_13541 {r : ℕ} (h1 : 13415 ≤ r) (h2 : r < 13541) : fast r := rows_sound cert_13415 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13541 : rows fast 13541 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13541_13668 {r : ℕ} (h1 : 13541 ≤ r) (h2 : r < 13668) : fast r := rows_sound cert_13541 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13415_13668 {r : ℕ} (h1 : 13415 ≤ r) (h2 : r < 13668) : fast r := by
  by_cases h : r < 13541
  · exact b_13415_13541 h1 h
  · exact b_13541_13668 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13162_13668 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 13668) : fast r := by
  by_cases h : r < 13415
  · exact b_13162_13415 h1 h
  · exact b_13415_13668 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13668 : rows fast 13668 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13668_13794 {r : ℕ} (h1 : 13668 ≤ r) (h2 : r < 13794) : fast r := rows_sound cert_13668 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13794 : rows fast 13794 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13794_13921 {r : ℕ} (h1 : 13794 ≤ r) (h2 : r < 13921) : fast r := rows_sound cert_13794 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13668_13921 {r : ℕ} (h1 : 13668 ≤ r) (h2 : r < 13921) : fast r := by
  by_cases h : r < 13794
  · exact b_13668_13794 h1 h
  · exact b_13794_13921 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13921 : rows fast 13921 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13921_14048 {r : ℕ} (h1 : 13921 ≤ r) (h2 : r < 14048) : fast r := rows_sound cert_13921 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14048 : rows fast 14048 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14048_14175 {r : ℕ} (h1 : 14048 ≤ r) (h2 : r < 14175) : fast r := rows_sound cert_14048 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13921_14175 {r : ℕ} (h1 : 13921 ≤ r) (h2 : r < 14175) : fast r := by
  by_cases h : r < 14048
  · exact b_13921_14048 h1 h
  · exact b_14048_14175 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13668_14175 {r : ℕ} (h1 : 13668 ≤ r) (h2 : r < 14175) : fast r := by
  by_cases h : r < 13921
  · exact b_13668_13921 h1 h
  · exact b_13921_14175 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13162_14175 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 14175) : fast r := by
  by_cases h : r < 13668
  · exact b_13162_13668 h1 h
  · exact b_13668_14175 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_14175 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 14175) : fast r := by
  by_cases h : r < 13162
  · exact b_12150_13162 h1 h
  · exact b_13162_14175 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14175 : rows fast 14175 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14175_14301 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 14301) : fast r := rows_sound cert_14175 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14301 : rows fast 14301 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14301_14428 {r : ℕ} (h1 : 14301 ≤ r) (h2 : r < 14428) : fast r := rows_sound cert_14301 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14175_14428 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 14428) : fast r := by
  by_cases h : r < 14301
  · exact b_14175_14301 h1 h
  · exact b_14301_14428 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14428 : rows fast 14428 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14428_14554 {r : ℕ} (h1 : 14428 ≤ r) (h2 : r < 14554) : fast r := rows_sound cert_14428 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14554 : rows fast 14554 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14554_14681 {r : ℕ} (h1 : 14554 ≤ r) (h2 : r < 14681) : fast r := rows_sound cert_14554 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14428_14681 {r : ℕ} (h1 : 14428 ≤ r) (h2 : r < 14681) : fast r := by
  by_cases h : r < 14554
  · exact b_14428_14554 h1 h
  · exact b_14554_14681 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14175_14681 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 14681) : fast r := by
  by_cases h : r < 14428
  · exact b_14175_14428 h1 h
  · exact b_14428_14681 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14681 : rows fast 14681 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14681_14807 {r : ℕ} (h1 : 14681 ≤ r) (h2 : r < 14807) : fast r := rows_sound cert_14681 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14807 : rows fast 14807 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14807_14934 {r : ℕ} (h1 : 14807 ≤ r) (h2 : r < 14934) : fast r := rows_sound cert_14807 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14681_14934 {r : ℕ} (h1 : 14681 ≤ r) (h2 : r < 14934) : fast r := by
  by_cases h : r < 14807
  · exact b_14681_14807 h1 h
  · exact b_14807_14934 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14934 : rows fast 14934 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14934_15060 {r : ℕ} (h1 : 14934 ≤ r) (h2 : r < 15060) : fast r := rows_sound cert_14934 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15060 : rows fast 15060 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15060_15187 {r : ℕ} (h1 : 15060 ≤ r) (h2 : r < 15187) : fast r := rows_sound cert_15060 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14934_15187 {r : ℕ} (h1 : 14934 ≤ r) (h2 : r < 15187) : fast r := by
  by_cases h : r < 15060
  · exact b_14934_15060 h1 h
  · exact b_15060_15187 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14681_15187 {r : ℕ} (h1 : 14681 ≤ r) (h2 : r < 15187) : fast r := by
  by_cases h : r < 14934
  · exact b_14681_14934 h1 h
  · exact b_14934_15187 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14175_15187 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 15187) : fast r := by
  by_cases h : r < 14681
  · exact b_14175_14681 h1 h
  · exact b_14681_15187 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15187 : rows fast 15187 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15187_15313 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 15313) : fast r := rows_sound cert_15187 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15313 : rows fast 15313 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15313_15440 {r : ℕ} (h1 : 15313 ≤ r) (h2 : r < 15440) : fast r := rows_sound cert_15313 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15187_15440 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 15440) : fast r := by
  by_cases h : r < 15313
  · exact b_15187_15313 h1 h
  · exact b_15313_15440 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15440 : rows fast 15440 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15440_15566 {r : ℕ} (h1 : 15440 ≤ r) (h2 : r < 15566) : fast r := rows_sound cert_15440 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15566 : rows fast 15566 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15566_15693 {r : ℕ} (h1 : 15566 ≤ r) (h2 : r < 15693) : fast r := rows_sound cert_15566 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15440_15693 {r : ℕ} (h1 : 15440 ≤ r) (h2 : r < 15693) : fast r := by
  by_cases h : r < 15566
  · exact b_15440_15566 h1 h
  · exact b_15566_15693 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15187_15693 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 15693) : fast r := by
  by_cases h : r < 15440
  · exact b_15187_15440 h1 h
  · exact b_15440_15693 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15693 : rows fast 15693 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15693_15819 {r : ℕ} (h1 : 15693 ≤ r) (h2 : r < 15819) : fast r := rows_sound cert_15693 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15819 : rows fast 15819 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15819_15946 {r : ℕ} (h1 : 15819 ≤ r) (h2 : r < 15946) : fast r := rows_sound cert_15819 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15693_15946 {r : ℕ} (h1 : 15693 ≤ r) (h2 : r < 15946) : fast r := by
  by_cases h : r < 15819
  · exact b_15693_15819 h1 h
  · exact b_15819_15946 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15946 : rows fast 15946 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15946_16073 {r : ℕ} (h1 : 15946 ≤ r) (h2 : r < 16073) : fast r := rows_sound cert_15946 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_16073 : rows fast 16073 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_16073_16200 {r : ℕ} (h1 : 16073 ≤ r) (h2 : r < 16200) : fast r := rows_sound cert_16073 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15946_16200 {r : ℕ} (h1 : 15946 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 16073
  · exact b_15946_16073 h1 h
  · exact b_16073_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15693_16200 {r : ℕ} (h1 : 15693 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 15946
  · exact b_15693_15946 h1 h
  · exact b_15946_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15187_16200 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 15693
  · exact b_15187_15693 h1 h
  · exact b_15693_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14175_16200 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 15187
  · exact b_14175_15187 h1 h
  · exact b_15187_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_16200 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 14175
  · exact b_12150_14175 h1 h
  · exact b_14175_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_16200 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 12150
  · exact b_8100_12150 h1 h
  · exact b_12150_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_16200 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 8100
  · exact b_0_8100 h1 h
  · exact b_8100_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
theorem pointwise (r : ℕ) : kernel ws r ≤ wanted (100000000) r + budget gs r := by
  by_cases h : r < 16200
  · apply of_decide_eq_true
    change raw ws gs (100000000) r = true
    rw [← fast_iff]
    exact (b_0_16200 (Nat.zero_le r) h)
  · have H := far_kernel ws r (fun v hv => (of_decide_eq_true (List.all_eq_true.mp weight_spec v hv)).1)
    have G := full_budget gs (fun g hg => (of_decide_eq_true (List.all_eq_true.mp gate_spec g hg)).2) (show 16200≤ r by omega)
    rw [density_zero,zero_mul,zero_add] at H
    rw [wanted,if_neg (by omega : r≠1),zero_add,G]
    exact H.trans full_cap
end NoeDyadic.Lower

namespace NoeDyadic.Upper
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def fastK (r : ℕ) : ℤ :=
  (-100000000:ℤ)*((r/1:ℕ):ℤ) + (
  (200000000:ℤ)*((r/2:ℕ):ℤ) + (
  (99999999:ℤ)*((r/3:ℕ):ℤ) + (
  (-100000000:ℤ)*((r/4:ℕ):ℤ) + (
  (100000000:ℤ)*((r/5:ℕ):ℤ) + (
  (-199999998:ℤ)*((r/6:ℕ):ℤ) + (
  (99999998:ℤ)*((r/7:ℕ):ℤ) + (
  (-200000000:ℤ)*((r/10:ℕ):ℤ) + (
  (99999999:ℤ)*((r/11:ℕ):ℤ) + (
  (99999996:ℤ)*((r/12:ℕ):ℤ) + (
  (100000004:ℤ)*((r/13:ℕ):ℤ) + (
  (-199999996:ℤ)*((r/14:ℕ):ℤ) + (
  (-100000005:ℤ)*((r/15:ℕ):ℤ) + (
  (100000001:ℤ)*((r/17:ℕ):ℤ) + (
  (100000002:ℤ)*((r/19:ℕ):ℤ) + (
  (100000000:ℤ)*((r/20:ℕ):ℤ) + (
  (-100000005:ℤ)*((r/21:ℕ):ℤ) + (
  (-199999998:ℤ)*((r/22:ℕ):ℤ) + (
  (99999998:ℤ)*((r/23:ℕ):ℤ) + (
  (-200000008:ℤ)*((r/26:ℕ):ℤ) + (
  (100000012:ℤ)*((r/28:ℕ):ℤ) + (
  (100000004:ℤ)*((r/29:ℕ):ℤ) + (
  (200000010:ℤ)*((r/30:ℕ):ℤ) + (
  (97734878:ℤ)*((r/31:ℕ):ℤ) + (
  (-97734879:ℤ)*((r/33:ℕ):ℤ) + (
  (-200000002:ℤ)*((r/34:ℕ):ℤ) + (
  (-100000005:ℤ)*((r/35:ℕ):ℤ) + (
  (66486077:ℤ)*((r/37:ℕ):ℤ) + (
  (-166486094:ℤ)*((r/38:ℕ):ℤ) + (
  (-100000017:ℤ)*((r/39:ℕ):ℤ) + (
  (99999984:ℤ)*((r/41:ℕ):ℤ) + (
  (200000010:ℤ)*((r/42:ℕ):ℤ) + (
  (79639784:ℤ)*((r/43:ℕ):ℤ) + (
  (120360240:ℤ)*((r/44:ℕ):ℤ) + (
  (-199999996:ℤ)*((r/46:ℕ):ℤ) + (
  (100000020:ℤ)*((r/47:ℕ):ℤ) + (
  (-99999984:ℤ)*((r/51:ℕ):ℤ) + (
  (100000004:ℤ)*((r/52:ℕ):ℤ) + (
  (95552746:ℤ)*((r/53:ℕ):ℤ) + (
  (4447224:ℤ)*((r/54:ℕ):ℤ) + (
  (-100000010:ℤ)*((r/55:ℕ):ℤ) + (
  (-100000002:ℤ)*((r/57:ℕ):ℤ) + (
  (-200000008:ℤ)*((r/58:ℕ):ℤ) + (
  (58253355:ℤ)*((r/59:ℕ):ℤ) + (
  (-58253340:ℤ)*((r/60:ℕ):ℤ) + (
  (-97734878:ℤ)*((r/62:ℕ):ℤ) + (
  (-100000030:ℤ)*((r/65:ℕ):ℤ) + (
  (197734878:ℤ)*((r/66:ℕ):ℤ) + (
  (99999979:ℤ)*((r/67:ℕ):ℤ) + (
  (99999984:ℤ)*((r/68:ℕ):ℤ) + (
  (-99999975:ℤ)*((r/69:ℕ):ℤ) + (
  (200000010:ℤ)*((r/70:ℕ):ℤ) + (
  (100000021:ℤ)*((r/71:ℕ):ℤ) + (
  (-66486114:ℤ)*((r/74:ℕ):ℤ) + (
  (66486092:ℤ)*((r/76:ℕ):ℤ) + (
  (-99999977:ℤ)*((r/77:ℕ):ℤ) + (
  (188780982:ℤ)*((r/78:ℕ):ℤ) + (
  (-88780990:ℤ)*((r/82:ℕ):ℤ) + (
  (-107105292:ℤ)*((r/84:ℕ):ℤ) + (
  (-102182155:ℤ)*((r/85:ℕ):ℤ) + (
  (-70352386:ℤ)*((r/86:ℕ):ℤ) + (
  (-99999975:ℤ)*((r/87:ℕ):ℤ) + (
  (-20360208:ℤ)*((r/88:ℕ):ℤ) + (
  (100000044:ℤ)*((r/89:ℕ):ℤ) + (
  (-46193850:ℤ)*((r/90:ℕ):ℤ) + (
  (-53806116:ℤ)*((r/91:ℕ):ℤ) + (
  (91227752:ℤ)*((r/92:ℕ):ℤ) + (
  (-88962684:ℤ)*((r/93:ℕ):ℤ) + (
  (-200000040:ℤ)*((r/94:ℕ):ℤ) + (
  (-100000040:ℤ)*((r/95:ℕ):ℤ) + (
  (89677373:ℤ)*((r/97:ℕ):ℤ) + (
  (10322634:ℤ)*((r/98:ℕ):ℤ) + (
  (-2265120:ℤ)*((r/99:ℕ):ℤ) + (
  (99999999:ℤ)*((r/101:ℕ):ℤ) + (
  (199999968:ℤ)*((r/102:ℕ):ℤ) + (
  (39006615:ℤ)*((r/103:ℕ):ℤ) + (
  (61408515:ℤ)*((r/105:ℕ):ℤ) + (
  (-95967842:ℤ)*((r/106:ℕ):ℤ) + (
  (56903660:ℤ)*((r/110:ℕ):ℤ) + (
  (-27789525:ℤ)*((r/113:ℕ):ℤ) + (
  (155005800:ℤ)*((r/114:ℕ):ℤ) + (
  (-10294340:ℤ)*((r/115:ℕ):ℤ) + (
  (126975804:ℤ)*((r/116:ℕ):ℤ) + (
  (-44116306:ℤ)*((r/118:ℕ):ℤ) + (
  (-17850646:ℤ)*((r/121:ℕ):ℤ) + (
  (-43281574:ℤ)*((r/122:ℕ):ℤ) + (
  (-99999984:ℤ)*((r/123:ℕ):ℤ) + (
  (71932292:ℤ)*((r/127:ℕ):ℤ) + (
  (5497856:ℤ)*((r/128:ℕ):ℤ) + (
  (-57069858:ℤ)*((r/129:ℕ):ℤ) + (
  (100000030:ℤ)*((r/130:ℕ):ℤ) + (
  (-18703525:ℤ)*((r/131:ℕ):ℤ) + (
  (-118095120:ℤ)*((r/132:ℕ):ℤ) + (
  (-21466466:ℤ)*((r/133:ℕ):ℤ) + (
  (-62095198:ℤ)*((r/134:ℕ):ℤ) + (
  (30527573:ℤ)*((r/137:ℕ):ℤ) + (
  (84567504:ℤ)*((r/138:ℕ):ℤ) + (
  (-89628140:ℤ)*((r/140:ℕ):ℤ) + (
  (-15820200:ℤ)*((r/141:ℕ):ℤ) + (
  (-99999950:ℤ)*((r/142:ℕ):ℤ) + (
  (-9646780:ℤ)*((r/143:ℕ):ℤ) + (
  (-99999975:ℤ)*((r/145:ℕ):ℤ) + (
  (-100000072:ℤ)*((r/146:ℕ):ℤ) + (
  (100000009:ℤ)*((r/149:ℕ):ℤ) + (
  (100000052:ℤ)*((r/151:ℕ):ℤ) + (
  (92920982:ℤ)*((r/154:ℕ):ℤ) + (
  (-79436760:ℤ)*((r/156:ℕ):ℤ) + (
  (-95552799:ℤ)*((r/159:ℕ):ℤ) + (
  (-99999998:ℤ)*((r/161:ℕ):ℤ) + (
  (-4447224:ℤ)*((r/162:ℕ):ℤ) + (
  (79052881:ℤ)*((r/163:ℕ):ℤ) + (
  (9728152:ℤ)*((r/164:ℕ):ℤ) + (
  (-2265070:ℤ)*((r/166:ℕ):ℤ) + (
  (76678718:ℤ)*((r/167:ℕ):ℤ) + (
  (7105224:ℤ)*((r/168:ℕ):ℤ) + (
  (23321324:ℤ)*((r/169:ℕ):ℤ) + (
  (164464290:ℤ)*((r/170:ℕ):ℤ) + (
  (-10895168:ℤ)*((r/172:ℕ):ℤ) + (
  (154940214:ℤ)*((r/174:ℕ):ℤ) + (
  (30812075:ℤ)*((r/175:ℕ):ℤ) + (
  (-101065584:ℤ)*((r/177:ℕ):ℤ) + (
  (-48697240:ℤ)*((r/178:ℕ):ℤ) + (
  (-87906721:ℤ)*((r/179:ℕ):ℤ) + (
  (65025142:ℤ)*((r/182:ℕ):ℤ) + (
  (42194493:ℤ)*((r/183:ℕ):ℤ) + (
  (-66486040:ℤ)*((r/185:ℕ):ℤ) + (
  (16583202:ℤ)*((r/186:ℕ):ℤ) + (
  (132716908:ℤ)*((r/188:ℕ):ℤ) + (
  (153291810:ℤ)*((r/190:ℕ):ℤ) + (
  (-17744986:ℤ)*((r/194:ℕ):ℤ) + (
  (-10632412:ℤ)*((r/196:ℕ):ℤ) + (
  (-8675600:ℤ)*((r/200:ℕ):ℤ) + (
  (-105497865:ℤ)*((r/201:ℕ):ℤ) + (
  (-55352213:ℤ)*((r/203:ℕ):ℤ) + (
  (-31615920:ℤ)*((r/204:ℕ):ℤ) + (
  (-39006718:ℤ)*((r/206:ℕ):ℤ) + (
  (19531692:ℤ)*((r/207:ℕ):ℤ) + (
  (-113526840:ℤ)*((r/210:ℕ):ℤ) + (
  (-71932432:ℤ)*((r/211:ℕ):ℤ) + (
  (-12518649:ℤ)*((r/213:ℕ):ℤ) + (
  (-5110748:ℤ)*((r/214:ℕ):ℤ) + (
  (-79639870:ℤ)*((r/215:ℕ):ℤ) + (
  (-4447224:ℤ)*((r/216:ℕ):ℤ) + (
  (-97734847:ℤ)*((r/217:ℕ):ℤ) + (
  (-100000088:ℤ)*((r/218:ℕ):ℤ) + (
  (-77263810:ℤ)*((r/221:ℕ):ℤ) + (
  (47833723:ℤ)*((r/223:ℕ):ℤ) + (
  (52166240:ℤ)*((r/224:ℕ):ℤ) + (
  (-72210390:ℤ)*((r/226:ℕ):ℤ) + (
  (44994351:ℤ)*((r/227:ℕ):ℤ) + (
  (94798901:ℤ)*((r/229:ℕ):ℤ) + (
  (115495420:ℤ)*((r/230:ℕ):ℤ) + (
  (67841004:ℤ)*((r/231:ℕ):ℤ) + (
  (99999984:ℤ)*((r/238:ℕ):ℤ) + (
  (2265159:ℤ)*((r/241:ℕ):ℤ) + (
  (13914758:ℤ)*((r/242:ℕ):ℤ) + (
  (105939920:ℤ)*((r/244:ℕ):ℤ) + (
  (803845:ℤ)*((r/245:ℕ):ℤ) + (
  (85242936:ℤ)*((r/246:ℕ):ℤ) + (
  (-11587906:ℤ)*((r/253:ℕ):ℤ) + (
  (-153239216:ℤ)*((r/254:ℕ):ℤ) + (
  (96684270:ℤ)*((r/255:ℕ):ℤ) + (
  (-32610900:ℤ)*((r/265:ℕ):ℤ) + (
  (-12093433:ℤ)*((r/269:ℕ):ℤ) + (
  (-5421192:ℤ)*((r/276:ℕ):ℤ) + (
  (-19897329:ℤ)*((r/281:ℕ):ℤ) + (
  (10892814:ℤ)*((r/282:ℕ):ℤ) + (
  (46061700:ℤ)*((r/285:ℕ):ℤ) + (
  (488774:ℤ)*((r/286:ℕ):ℤ) + (
  (5539263:ℤ)*((r/289:ℕ):ℤ) + (
  (95543276:ℤ)*((r/292:ℕ):ℤ) + (
  (-19904808:ℤ)*((r/308:ℕ):ℤ) + (
  (-54835758:ℤ)*((r/309:ℕ):ℤ) + (
  (-6255288:ℤ)*((r/312:ℕ):ℤ) + (
  (42559848:ℤ)*((r/318:ℕ):ℤ) + (
  (14235056:ℤ)*((r/319:ℕ):ℤ) + (
  (41503224:ℤ)*((r/322:ℕ):ℤ) + (
  (-13613706:ℤ)*((r/333:ℕ):ℤ) + (
  (-76678718:ℤ)*((r/334:ℕ):ℤ) + (
  (-51885805:ℤ)*((r/335:ℕ):ℤ) + (
  (-35188640:ℤ)*((r/340:ℕ):ℤ) + (
  (-20360087:ℤ)*((r/341:ℕ):ℤ) + (
  (-76617548:ℤ)*((r/346:ℕ):ℤ) + (
  (18083905:ℤ)*((r/347:ℕ):ℤ) + (
  (65864676:ℤ)*((r/349:ℕ):ℤ) + (
  (3323250:ℤ)*((r/350:ℕ):ℤ) + (
  (23532369:ℤ)*((r/357:ℕ):ℤ) + (
  (4447292:ℤ)*((r/359:ℕ):ℤ) + (
  (4366527:ℤ)*((r/363:ℕ):ℤ) + (
  (1087020:ℤ)*((r/366:ℕ):ℤ) + (
  (56380008:ℤ)*((r/367:ℕ):ℤ) + (
  (22347156:ℤ)*((r/372:ℕ):ℤ) + (
  (29001869:ℤ)*((r/373:ℕ):ℤ) + (
  (-18032310:ℤ)*((r/382:ℕ):ℤ) + (
  (-28156050:ℤ)*((r/390:ℕ):ℤ) + (
  (-41611626:ℤ)*((r/393:ℕ):ℤ) + (
  (20482294:ℤ)*((r/406:ℕ):ℤ) + (
  (95900616:ℤ)*((r/414:ℕ):ℤ) + (
  (66486244:ℤ)*((r/418:ℕ):ℤ) + (
  (30090485:ℤ)*((r/419:ℕ):ℤ) + (
  (22385175:ℤ)*((r/425:ℕ):ℤ) + (
  (57498072:ℤ)*((r/426:ℕ):ℤ) + (
  (5110748:ℤ)*((r/428:ℕ):ℤ) + (
  (7381803:ℤ)*((r/429:ℕ):ℤ) + (
  (70352300:ℤ)*((r/430:ℕ):ℤ) + (
  (88791626:ℤ)*((r/434:ℕ):ℤ) + (
  (71788920:ℤ)*((r/435:ℕ):ℤ) + (
  (-32041752:ℤ)*((r/456:ℕ):ℤ) + (
  (-155602820:ℤ)*((r/460:ℕ):ℤ) + (
  (-66464675:ℤ)*((r/461:ℕ):ℤ) + (
  (-18207824:ℤ)*((r/464:ℕ):ℤ) + (
  (15241160:ℤ)*((r/470:ℕ):ℤ) + (
  (7131894:ℤ)*((r/473:ℕ):ℤ) + (0)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def fastB (r : ℕ) : ℤ :=
  (if 30 ≤ r then (100:ℤ) else 0) + (
  (if 156 ≤ r then (100:ℤ) else 0) + (
  (if 364 ≤ r then (100:ℤ) else 0) + (
  (if 489 ≤ r then (41711000:ℤ) else 0) + (
  (if 490 ≤ r then (11126500:ℤ) else 0) + (
  (if 493 ≤ r then (6190100:ℤ) else 0) + (
  (if 502 ≤ r then (7927500:ℤ) else 0) + (
  (if 515 ≤ r then (33897300:ℤ) else 0) + (
  (if 517 ≤ r then (41322400:ℤ) else 0) + (
  (if 630 ≤ r then (300:ℤ) else 0) + (
  (if 926 ≤ r then (79091000:ℤ) else 0) + (
  (if 1547 ≤ r then (20154900:ℤ) else 0) + (
  (if 1718 ≤ r then (600:ℤ) else 0) + (
  (if 1966 ≤ r then (5928800:ℤ) else 0) + (
  (if 2126 ≤ r then (500:ℤ) else 0) + (
  (if 2306 ≤ r then (100:ℤ) else 0) + (
  (if 2602 ≤ r then (7895900:ℤ) else 0) + (
  (if 2603 ≤ r then (30527600:ℤ) else 0) + (
  (if 2606 ≤ r then (33919200:ℤ) else 0) + (
  (if 2607 ≤ r then (2265100:ℤ) else 0) + (
  (if 2608 ≤ r then (79052900:ℤ) else 0) + (
  (if 2646 ≤ r then (100:ℤ) else 0) + (
  (if 2998 ≤ r then (200:ℤ) else 0) + (
  (if 6520 ≤ r then (100:ℤ) else 0) + (
  (if 13440 ≤ r then (400:ℤ) else 0) + (
  (if 16200 ≤ r then (7057400160:ℤ) else 0) + (0))))))))))))))))))))))))))
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def fast (r : ℕ) : Bool := decide (fastK r ≤ wanted (-100000000) r + fastB r)
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem fast_iff (r : ℕ) : fast r = (raw ws gs (-100000000)) r := by rfl
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_0 : rows fast 0 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_126 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 126) : fast r := rows_sound cert_0 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_126 : rows fast 126 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_126_253 {r : ℕ} (h1 : 126 ≤ r) (h2 : r < 253) : fast r := rows_sound cert_126 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_253 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 253) : fast r := by
  by_cases h : r < 126
  · exact b_0_126 h1 h
  · exact b_126_253 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_253 : rows fast 253 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_253_379 {r : ℕ} (h1 : 253 ≤ r) (h2 : r < 379) : fast r := rows_sound cert_253 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_379 : rows fast 379 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_379_506 {r : ℕ} (h1 : 379 ≤ r) (h2 : r < 506) : fast r := rows_sound cert_379 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_253_506 {r : ℕ} (h1 : 253 ≤ r) (h2 : r < 506) : fast r := by
  by_cases h : r < 379
  · exact b_253_379 h1 h
  · exact b_379_506 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_506 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 506) : fast r := by
  by_cases h : r < 253
  · exact b_0_253 h1 h
  · exact b_253_506 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_506 : rows fast 506 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_506_632 {r : ℕ} (h1 : 506 ≤ r) (h2 : r < 632) : fast r := rows_sound cert_506 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_632 : rows fast 632 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_632_759 {r : ℕ} (h1 : 632 ≤ r) (h2 : r < 759) : fast r := rows_sound cert_632 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_506_759 {r : ℕ} (h1 : 506 ≤ r) (h2 : r < 759) : fast r := by
  by_cases h : r < 632
  · exact b_506_632 h1 h
  · exact b_632_759 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_759 : rows fast 759 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_759_885 {r : ℕ} (h1 : 759 ≤ r) (h2 : r < 885) : fast r := rows_sound cert_759 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_885 : rows fast 885 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_885_1012 {r : ℕ} (h1 : 885 ≤ r) (h2 : r < 1012) : fast r := rows_sound cert_885 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_759_1012 {r : ℕ} (h1 : 759 ≤ r) (h2 : r < 1012) : fast r := by
  by_cases h : r < 885
  · exact b_759_885 h1 h
  · exact b_885_1012 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_506_1012 {r : ℕ} (h1 : 506 ≤ r) (h2 : r < 1012) : fast r := by
  by_cases h : r < 759
  · exact b_506_759 h1 h
  · exact b_759_1012 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_1012 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 1012) : fast r := by
  by_cases h : r < 506
  · exact b_0_506 h1 h
  · exact b_506_1012 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1012 : rows fast 1012 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1012_1138 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 1138) : fast r := rows_sound cert_1012 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1138 : rows fast 1138 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1138_1265 {r : ℕ} (h1 : 1138 ≤ r) (h2 : r < 1265) : fast r := rows_sound cert_1138 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1012_1265 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 1265) : fast r := by
  by_cases h : r < 1138
  · exact b_1012_1138 h1 h
  · exact b_1138_1265 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1265 : rows fast 1265 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1265_1391 {r : ℕ} (h1 : 1265 ≤ r) (h2 : r < 1391) : fast r := rows_sound cert_1265 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1391 : rows fast 1391 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1391_1518 {r : ℕ} (h1 : 1391 ≤ r) (h2 : r < 1518) : fast r := rows_sound cert_1391 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1265_1518 {r : ℕ} (h1 : 1265 ≤ r) (h2 : r < 1518) : fast r := by
  by_cases h : r < 1391
  · exact b_1265_1391 h1 h
  · exact b_1391_1518 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1012_1518 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 1518) : fast r := by
  by_cases h : r < 1265
  · exact b_1012_1265 h1 h
  · exact b_1265_1518 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1518 : rows fast 1518 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1518_1644 {r : ℕ} (h1 : 1518 ≤ r) (h2 : r < 1644) : fast r := rows_sound cert_1518 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1644 : rows fast 1644 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1644_1771 {r : ℕ} (h1 : 1644 ≤ r) (h2 : r < 1771) : fast r := rows_sound cert_1644 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1518_1771 {r : ℕ} (h1 : 1518 ≤ r) (h2 : r < 1771) : fast r := by
  by_cases h : r < 1644
  · exact b_1518_1644 h1 h
  · exact b_1644_1771 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1771 : rows fast 1771 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1771_1898 {r : ℕ} (h1 : 1771 ≤ r) (h2 : r < 1898) : fast r := rows_sound cert_1771 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_1898 : rows fast 1898 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1898_2025 {r : ℕ} (h1 : 1898 ≤ r) (h2 : r < 2025) : fast r := rows_sound cert_1898 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1771_2025 {r : ℕ} (h1 : 1771 ≤ r) (h2 : r < 2025) : fast r := by
  by_cases h : r < 1898
  · exact b_1771_1898 h1 h
  · exact b_1898_2025 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1518_2025 {r : ℕ} (h1 : 1518 ≤ r) (h2 : r < 2025) : fast r := by
  by_cases h : r < 1771
  · exact b_1518_1771 h1 h
  · exact b_1771_2025 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_1012_2025 {r : ℕ} (h1 : 1012 ≤ r) (h2 : r < 2025) : fast r := by
  by_cases h : r < 1518
  · exact b_1012_1518 h1 h
  · exact b_1518_2025 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_2025 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 2025) : fast r := by
  by_cases h : r < 1012
  · exact b_0_1012 h1 h
  · exact b_1012_2025 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2025 : rows fast 2025 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2025_2151 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 2151) : fast r := rows_sound cert_2025 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2151 : rows fast 2151 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2151_2278 {r : ℕ} (h1 : 2151 ≤ r) (h2 : r < 2278) : fast r := rows_sound cert_2151 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2025_2278 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 2278) : fast r := by
  by_cases h : r < 2151
  · exact b_2025_2151 h1 h
  · exact b_2151_2278 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2278 : rows fast 2278 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2278_2404 {r : ℕ} (h1 : 2278 ≤ r) (h2 : r < 2404) : fast r := rows_sound cert_2278 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2404 : rows fast 2404 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2404_2531 {r : ℕ} (h1 : 2404 ≤ r) (h2 : r < 2531) : fast r := rows_sound cert_2404 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2278_2531 {r : ℕ} (h1 : 2278 ≤ r) (h2 : r < 2531) : fast r := by
  by_cases h : r < 2404
  · exact b_2278_2404 h1 h
  · exact b_2404_2531 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2025_2531 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 2531) : fast r := by
  by_cases h : r < 2278
  · exact b_2025_2278 h1 h
  · exact b_2278_2531 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2531 : rows fast 2531 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2531_2657 {r : ℕ} (h1 : 2531 ≤ r) (h2 : r < 2657) : fast r := rows_sound cert_2531 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2657 : rows fast 2657 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2657_2784 {r : ℕ} (h1 : 2657 ≤ r) (h2 : r < 2784) : fast r := rows_sound cert_2657 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2531_2784 {r : ℕ} (h1 : 2531 ≤ r) (h2 : r < 2784) : fast r := by
  by_cases h : r < 2657
  · exact b_2531_2657 h1 h
  · exact b_2657_2784 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2784 : rows fast 2784 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2784_2910 {r : ℕ} (h1 : 2784 ≤ r) (h2 : r < 2910) : fast r := rows_sound cert_2784 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_2910 : rows fast 2910 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2910_3037 {r : ℕ} (h1 : 2910 ≤ r) (h2 : r < 3037) : fast r := rows_sound cert_2910 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2784_3037 {r : ℕ} (h1 : 2784 ≤ r) (h2 : r < 3037) : fast r := by
  by_cases h : r < 2910
  · exact b_2784_2910 h1 h
  · exact b_2910_3037 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2531_3037 {r : ℕ} (h1 : 2531 ≤ r) (h2 : r < 3037) : fast r := by
  by_cases h : r < 2784
  · exact b_2531_2784 h1 h
  · exact b_2784_3037 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2025_3037 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 3037) : fast r := by
  by_cases h : r < 2531
  · exact b_2025_2531 h1 h
  · exact b_2531_3037 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3037 : rows fast 3037 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3037_3163 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 3163) : fast r := rows_sound cert_3037 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3163 : rows fast 3163 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3163_3290 {r : ℕ} (h1 : 3163 ≤ r) (h2 : r < 3290) : fast r := rows_sound cert_3163 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3037_3290 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 3290) : fast r := by
  by_cases h : r < 3163
  · exact b_3037_3163 h1 h
  · exact b_3163_3290 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3290 : rows fast 3290 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3290_3416 {r : ℕ} (h1 : 3290 ≤ r) (h2 : r < 3416) : fast r := rows_sound cert_3290 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3416 : rows fast 3416 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3416_3543 {r : ℕ} (h1 : 3416 ≤ r) (h2 : r < 3543) : fast r := rows_sound cert_3416 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3290_3543 {r : ℕ} (h1 : 3290 ≤ r) (h2 : r < 3543) : fast r := by
  by_cases h : r < 3416
  · exact b_3290_3416 h1 h
  · exact b_3416_3543 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3037_3543 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 3543) : fast r := by
  by_cases h : r < 3290
  · exact b_3037_3290 h1 h
  · exact b_3290_3543 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3543 : rows fast 3543 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3543_3669 {r : ℕ} (h1 : 3543 ≤ r) (h2 : r < 3669) : fast r := rows_sound cert_3543 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3669 : rows fast 3669 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3669_3796 {r : ℕ} (h1 : 3669 ≤ r) (h2 : r < 3796) : fast r := rows_sound cert_3669 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3543_3796 {r : ℕ} (h1 : 3543 ≤ r) (h2 : r < 3796) : fast r := by
  by_cases h : r < 3669
  · exact b_3543_3669 h1 h
  · exact b_3669_3796 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3796 : rows fast 3796 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3796_3923 {r : ℕ} (h1 : 3796 ≤ r) (h2 : r < 3923) : fast r := rows_sound cert_3796 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_3923 : rows fast 3923 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3923_4050 {r : ℕ} (h1 : 3923 ≤ r) (h2 : r < 4050) : fast r := rows_sound cert_3923 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3796_4050 {r : ℕ} (h1 : 3796 ≤ r) (h2 : r < 4050) : fast r := by
  by_cases h : r < 3923
  · exact b_3796_3923 h1 h
  · exact b_3923_4050 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3543_4050 {r : ℕ} (h1 : 3543 ≤ r) (h2 : r < 4050) : fast r := by
  by_cases h : r < 3796
  · exact b_3543_3796 h1 h
  · exact b_3796_4050 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_3037_4050 {r : ℕ} (h1 : 3037 ≤ r) (h2 : r < 4050) : fast r := by
  by_cases h : r < 3543
  · exact b_3037_3543 h1 h
  · exact b_3543_4050 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_2025_4050 {r : ℕ} (h1 : 2025 ≤ r) (h2 : r < 4050) : fast r := by
  by_cases h : r < 3037
  · exact b_2025_3037 h1 h
  · exact b_3037_4050 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_4050 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 4050) : fast r := by
  by_cases h : r < 2025
  · exact b_0_2025 h1 h
  · exact b_2025_4050 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4050 : rows fast 4050 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_4176 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 4176) : fast r := rows_sound cert_4050 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4176 : rows fast 4176 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4176_4303 {r : ℕ} (h1 : 4176 ≤ r) (h2 : r < 4303) : fast r := rows_sound cert_4176 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_4303 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 4303) : fast r := by
  by_cases h : r < 4176
  · exact b_4050_4176 h1 h
  · exact b_4176_4303 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4303 : rows fast 4303 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4303_4429 {r : ℕ} (h1 : 4303 ≤ r) (h2 : r < 4429) : fast r := rows_sound cert_4303 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4429 : rows fast 4429 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4429_4556 {r : ℕ} (h1 : 4429 ≤ r) (h2 : r < 4556) : fast r := rows_sound cert_4429 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4303_4556 {r : ℕ} (h1 : 4303 ≤ r) (h2 : r < 4556) : fast r := by
  by_cases h : r < 4429
  · exact b_4303_4429 h1 h
  · exact b_4429_4556 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_4556 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 4556) : fast r := by
  by_cases h : r < 4303
  · exact b_4050_4303 h1 h
  · exact b_4303_4556 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4556 : rows fast 4556 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4556_4682 {r : ℕ} (h1 : 4556 ≤ r) (h2 : r < 4682) : fast r := rows_sound cert_4556 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4682 : rows fast 4682 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4682_4809 {r : ℕ} (h1 : 4682 ≤ r) (h2 : r < 4809) : fast r := rows_sound cert_4682 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4556_4809 {r : ℕ} (h1 : 4556 ≤ r) (h2 : r < 4809) : fast r := by
  by_cases h : r < 4682
  · exact b_4556_4682 h1 h
  · exact b_4682_4809 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4809 : rows fast 4809 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4809_4935 {r : ℕ} (h1 : 4809 ≤ r) (h2 : r < 4935) : fast r := rows_sound cert_4809 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_4935 : rows fast 4935 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4935_5062 {r : ℕ} (h1 : 4935 ≤ r) (h2 : r < 5062) : fast r := rows_sound cert_4935 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4809_5062 {r : ℕ} (h1 : 4809 ≤ r) (h2 : r < 5062) : fast r := by
  by_cases h : r < 4935
  · exact b_4809_4935 h1 h
  · exact b_4935_5062 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4556_5062 {r : ℕ} (h1 : 4556 ≤ r) (h2 : r < 5062) : fast r := by
  by_cases h : r < 4809
  · exact b_4556_4809 h1 h
  · exact b_4809_5062 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_5062 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 5062) : fast r := by
  by_cases h : r < 4556
  · exact b_4050_4556 h1 h
  · exact b_4556_5062 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5062 : rows fast 5062 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5062_5188 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 5188) : fast r := rows_sound cert_5062 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5188 : rows fast 5188 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5188_5315 {r : ℕ} (h1 : 5188 ≤ r) (h2 : r < 5315) : fast r := rows_sound cert_5188 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5062_5315 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 5315) : fast r := by
  by_cases h : r < 5188
  · exact b_5062_5188 h1 h
  · exact b_5188_5315 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5315 : rows fast 5315 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5315_5441 {r : ℕ} (h1 : 5315 ≤ r) (h2 : r < 5441) : fast r := rows_sound cert_5315 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5441 : rows fast 5441 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5441_5568 {r : ℕ} (h1 : 5441 ≤ r) (h2 : r < 5568) : fast r := rows_sound cert_5441 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5315_5568 {r : ℕ} (h1 : 5315 ≤ r) (h2 : r < 5568) : fast r := by
  by_cases h : r < 5441
  · exact b_5315_5441 h1 h
  · exact b_5441_5568 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5062_5568 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 5568) : fast r := by
  by_cases h : r < 5315
  · exact b_5062_5315 h1 h
  · exact b_5315_5568 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5568 : rows fast 5568 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5568_5694 {r : ℕ} (h1 : 5568 ≤ r) (h2 : r < 5694) : fast r := rows_sound cert_5568 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5694 : rows fast 5694 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5694_5821 {r : ℕ} (h1 : 5694 ≤ r) (h2 : r < 5821) : fast r := rows_sound cert_5694 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5568_5821 {r : ℕ} (h1 : 5568 ≤ r) (h2 : r < 5821) : fast r := by
  by_cases h : r < 5694
  · exact b_5568_5694 h1 h
  · exact b_5694_5821 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5821 : rows fast 5821 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5821_5948 {r : ℕ} (h1 : 5821 ≤ r) (h2 : r < 5948) : fast r := rows_sound cert_5821 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_5948 : rows fast 5948 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5948_6075 {r : ℕ} (h1 : 5948 ≤ r) (h2 : r < 6075) : fast r := rows_sound cert_5948 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5821_6075 {r : ℕ} (h1 : 5821 ≤ r) (h2 : r < 6075) : fast r := by
  by_cases h : r < 5948
  · exact b_5821_5948 h1 h
  · exact b_5948_6075 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5568_6075 {r : ℕ} (h1 : 5568 ≤ r) (h2 : r < 6075) : fast r := by
  by_cases h : r < 5821
  · exact b_5568_5821 h1 h
  · exact b_5821_6075 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_5062_6075 {r : ℕ} (h1 : 5062 ≤ r) (h2 : r < 6075) : fast r := by
  by_cases h : r < 5568
  · exact b_5062_5568 h1 h
  · exact b_5568_6075 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_6075 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 6075) : fast r := by
  by_cases h : r < 5062
  · exact b_4050_5062 h1 h
  · exact b_5062_6075 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6075 : rows fast 6075 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6075_6201 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 6201) : fast r := rows_sound cert_6075 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6201 : rows fast 6201 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6201_6328 {r : ℕ} (h1 : 6201 ≤ r) (h2 : r < 6328) : fast r := rows_sound cert_6201 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6075_6328 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 6328) : fast r := by
  by_cases h : r < 6201
  · exact b_6075_6201 h1 h
  · exact b_6201_6328 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6328 : rows fast 6328 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6328_6454 {r : ℕ} (h1 : 6328 ≤ r) (h2 : r < 6454) : fast r := rows_sound cert_6328 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6454 : rows fast 6454 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6454_6581 {r : ℕ} (h1 : 6454 ≤ r) (h2 : r < 6581) : fast r := rows_sound cert_6454 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6328_6581 {r : ℕ} (h1 : 6328 ≤ r) (h2 : r < 6581) : fast r := by
  by_cases h : r < 6454
  · exact b_6328_6454 h1 h
  · exact b_6454_6581 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6075_6581 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 6581) : fast r := by
  by_cases h : r < 6328
  · exact b_6075_6328 h1 h
  · exact b_6328_6581 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6581 : rows fast 6581 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6581_6707 {r : ℕ} (h1 : 6581 ≤ r) (h2 : r < 6707) : fast r := rows_sound cert_6581 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6707 : rows fast 6707 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6707_6834 {r : ℕ} (h1 : 6707 ≤ r) (h2 : r < 6834) : fast r := rows_sound cert_6707 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6581_6834 {r : ℕ} (h1 : 6581 ≤ r) (h2 : r < 6834) : fast r := by
  by_cases h : r < 6707
  · exact b_6581_6707 h1 h
  · exact b_6707_6834 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6834 : rows fast 6834 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6834_6960 {r : ℕ} (h1 : 6834 ≤ r) (h2 : r < 6960) : fast r := rows_sound cert_6834 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_6960 : rows fast 6960 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6960_7087 {r : ℕ} (h1 : 6960 ≤ r) (h2 : r < 7087) : fast r := rows_sound cert_6960 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6834_7087 {r : ℕ} (h1 : 6834 ≤ r) (h2 : r < 7087) : fast r := by
  by_cases h : r < 6960
  · exact b_6834_6960 h1 h
  · exact b_6960_7087 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6581_7087 {r : ℕ} (h1 : 6581 ≤ r) (h2 : r < 7087) : fast r := by
  by_cases h : r < 6834
  · exact b_6581_6834 h1 h
  · exact b_6834_7087 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6075_7087 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 7087) : fast r := by
  by_cases h : r < 6581
  · exact b_6075_6581 h1 h
  · exact b_6581_7087 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7087 : rows fast 7087 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7087_7213 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 7213) : fast r := rows_sound cert_7087 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7213 : rows fast 7213 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7213_7340 {r : ℕ} (h1 : 7213 ≤ r) (h2 : r < 7340) : fast r := rows_sound cert_7213 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7087_7340 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 7340) : fast r := by
  by_cases h : r < 7213
  · exact b_7087_7213 h1 h
  · exact b_7213_7340 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7340 : rows fast 7340 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7340_7466 {r : ℕ} (h1 : 7340 ≤ r) (h2 : r < 7466) : fast r := rows_sound cert_7340 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7466 : rows fast 7466 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7466_7593 {r : ℕ} (h1 : 7466 ≤ r) (h2 : r < 7593) : fast r := rows_sound cert_7466 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7340_7593 {r : ℕ} (h1 : 7340 ≤ r) (h2 : r < 7593) : fast r := by
  by_cases h : r < 7466
  · exact b_7340_7466 h1 h
  · exact b_7466_7593 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7087_7593 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 7593) : fast r := by
  by_cases h : r < 7340
  · exact b_7087_7340 h1 h
  · exact b_7340_7593 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7593 : rows fast 7593 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7593_7719 {r : ℕ} (h1 : 7593 ≤ r) (h2 : r < 7719) : fast r := rows_sound cert_7593 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7719 : rows fast 7719 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7719_7846 {r : ℕ} (h1 : 7719 ≤ r) (h2 : r < 7846) : fast r := rows_sound cert_7719 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7593_7846 {r : ℕ} (h1 : 7593 ≤ r) (h2 : r < 7846) : fast r := by
  by_cases h : r < 7719
  · exact b_7593_7719 h1 h
  · exact b_7719_7846 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7846 : rows fast 7846 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7846_7973 {r : ℕ} (h1 : 7846 ≤ r) (h2 : r < 7973) : fast r := rows_sound cert_7846 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_7973 : rows fast 7973 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7973_8100 {r : ℕ} (h1 : 7973 ≤ r) (h2 : r < 8100) : fast r := rows_sound cert_7973 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7846_8100 {r : ℕ} (h1 : 7846 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 7973
  · exact b_7846_7973 h1 h
  · exact b_7973_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7593_8100 {r : ℕ} (h1 : 7593 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 7846
  · exact b_7593_7846 h1 h
  · exact b_7846_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_7087_8100 {r : ℕ} (h1 : 7087 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 7593
  · exact b_7087_7593 h1 h
  · exact b_7593_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_6075_8100 {r : ℕ} (h1 : 6075 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 7087
  · exact b_6075_7087 h1 h
  · exact b_7087_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_4050_8100 {r : ℕ} (h1 : 4050 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 6075
  · exact b_4050_6075 h1 h
  · exact b_6075_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_8100 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 8100) : fast r := by
  by_cases h : r < 4050
  · exact b_0_4050 h1 h
  · exact b_4050_8100 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8100 : rows fast 8100 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_8226 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 8226) : fast r := rows_sound cert_8100 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8226 : rows fast 8226 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8226_8353 {r : ℕ} (h1 : 8226 ≤ r) (h2 : r < 8353) : fast r := rows_sound cert_8226 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_8353 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 8353) : fast r := by
  by_cases h : r < 8226
  · exact b_8100_8226 h1 h
  · exact b_8226_8353 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8353 : rows fast 8353 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8353_8479 {r : ℕ} (h1 : 8353 ≤ r) (h2 : r < 8479) : fast r := rows_sound cert_8353 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8479 : rows fast 8479 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8479_8606 {r : ℕ} (h1 : 8479 ≤ r) (h2 : r < 8606) : fast r := rows_sound cert_8479 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8353_8606 {r : ℕ} (h1 : 8353 ≤ r) (h2 : r < 8606) : fast r := by
  by_cases h : r < 8479
  · exact b_8353_8479 h1 h
  · exact b_8479_8606 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_8606 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 8606) : fast r := by
  by_cases h : r < 8353
  · exact b_8100_8353 h1 h
  · exact b_8353_8606 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8606 : rows fast 8606 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8606_8732 {r : ℕ} (h1 : 8606 ≤ r) (h2 : r < 8732) : fast r := rows_sound cert_8606 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8732 : rows fast 8732 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8732_8859 {r : ℕ} (h1 : 8732 ≤ r) (h2 : r < 8859) : fast r := rows_sound cert_8732 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8606_8859 {r : ℕ} (h1 : 8606 ≤ r) (h2 : r < 8859) : fast r := by
  by_cases h : r < 8732
  · exact b_8606_8732 h1 h
  · exact b_8732_8859 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8859 : rows fast 8859 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8859_8985 {r : ℕ} (h1 : 8859 ≤ r) (h2 : r < 8985) : fast r := rows_sound cert_8859 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_8985 : rows fast 8985 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8985_9112 {r : ℕ} (h1 : 8985 ≤ r) (h2 : r < 9112) : fast r := rows_sound cert_8985 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8859_9112 {r : ℕ} (h1 : 8859 ≤ r) (h2 : r < 9112) : fast r := by
  by_cases h : r < 8985
  · exact b_8859_8985 h1 h
  · exact b_8985_9112 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8606_9112 {r : ℕ} (h1 : 8606 ≤ r) (h2 : r < 9112) : fast r := by
  by_cases h : r < 8859
  · exact b_8606_8859 h1 h
  · exact b_8859_9112 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_9112 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 9112) : fast r := by
  by_cases h : r < 8606
  · exact b_8100_8606 h1 h
  · exact b_8606_9112 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9112 : rows fast 9112 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9112_9238 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 9238) : fast r := rows_sound cert_9112 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9238 : rows fast 9238 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9238_9365 {r : ℕ} (h1 : 9238 ≤ r) (h2 : r < 9365) : fast r := rows_sound cert_9238 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9112_9365 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 9365) : fast r := by
  by_cases h : r < 9238
  · exact b_9112_9238 h1 h
  · exact b_9238_9365 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9365 : rows fast 9365 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9365_9491 {r : ℕ} (h1 : 9365 ≤ r) (h2 : r < 9491) : fast r := rows_sound cert_9365 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9491 : rows fast 9491 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9491_9618 {r : ℕ} (h1 : 9491 ≤ r) (h2 : r < 9618) : fast r := rows_sound cert_9491 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9365_9618 {r : ℕ} (h1 : 9365 ≤ r) (h2 : r < 9618) : fast r := by
  by_cases h : r < 9491
  · exact b_9365_9491 h1 h
  · exact b_9491_9618 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9112_9618 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 9618) : fast r := by
  by_cases h : r < 9365
  · exact b_9112_9365 h1 h
  · exact b_9365_9618 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9618 : rows fast 9618 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9618_9744 {r : ℕ} (h1 : 9618 ≤ r) (h2 : r < 9744) : fast r := rows_sound cert_9618 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9744 : rows fast 9744 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9744_9871 {r : ℕ} (h1 : 9744 ≤ r) (h2 : r < 9871) : fast r := rows_sound cert_9744 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9618_9871 {r : ℕ} (h1 : 9618 ≤ r) (h2 : r < 9871) : fast r := by
  by_cases h : r < 9744
  · exact b_9618_9744 h1 h
  · exact b_9744_9871 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9871 : rows fast 9871 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9871_9998 {r : ℕ} (h1 : 9871 ≤ r) (h2 : r < 9998) : fast r := rows_sound cert_9871 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_9998 : rows fast 9998 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9998_10125 {r : ℕ} (h1 : 9998 ≤ r) (h2 : r < 10125) : fast r := rows_sound cert_9998 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9871_10125 {r : ℕ} (h1 : 9871 ≤ r) (h2 : r < 10125) : fast r := by
  by_cases h : r < 9998
  · exact b_9871_9998 h1 h
  · exact b_9998_10125 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9618_10125 {r : ℕ} (h1 : 9618 ≤ r) (h2 : r < 10125) : fast r := by
  by_cases h : r < 9871
  · exact b_9618_9871 h1 h
  · exact b_9871_10125 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_9112_10125 {r : ℕ} (h1 : 9112 ≤ r) (h2 : r < 10125) : fast r := by
  by_cases h : r < 9618
  · exact b_9112_9618 h1 h
  · exact b_9618_10125 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_10125 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 10125) : fast r := by
  by_cases h : r < 9112
  · exact b_8100_9112 h1 h
  · exact b_9112_10125 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10125 : rows fast 10125 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10125_10251 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 10251) : fast r := rows_sound cert_10125 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10251 : rows fast 10251 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10251_10378 {r : ℕ} (h1 : 10251 ≤ r) (h2 : r < 10378) : fast r := rows_sound cert_10251 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10125_10378 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 10378) : fast r := by
  by_cases h : r < 10251
  · exact b_10125_10251 h1 h
  · exact b_10251_10378 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10378 : rows fast 10378 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10378_10504 {r : ℕ} (h1 : 10378 ≤ r) (h2 : r < 10504) : fast r := rows_sound cert_10378 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10504 : rows fast 10504 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10504_10631 {r : ℕ} (h1 : 10504 ≤ r) (h2 : r < 10631) : fast r := rows_sound cert_10504 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10378_10631 {r : ℕ} (h1 : 10378 ≤ r) (h2 : r < 10631) : fast r := by
  by_cases h : r < 10504
  · exact b_10378_10504 h1 h
  · exact b_10504_10631 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10125_10631 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 10631) : fast r := by
  by_cases h : r < 10378
  · exact b_10125_10378 h1 h
  · exact b_10378_10631 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10631 : rows fast 10631 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10631_10757 {r : ℕ} (h1 : 10631 ≤ r) (h2 : r < 10757) : fast r := rows_sound cert_10631 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10757 : rows fast 10757 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10757_10884 {r : ℕ} (h1 : 10757 ≤ r) (h2 : r < 10884) : fast r := rows_sound cert_10757 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10631_10884 {r : ℕ} (h1 : 10631 ≤ r) (h2 : r < 10884) : fast r := by
  by_cases h : r < 10757
  · exact b_10631_10757 h1 h
  · exact b_10757_10884 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_10884 : rows fast 10884 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10884_11010 {r : ℕ} (h1 : 10884 ≤ r) (h2 : r < 11010) : fast r := rows_sound cert_10884 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11010 : rows fast 11010 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11010_11137 {r : ℕ} (h1 : 11010 ≤ r) (h2 : r < 11137) : fast r := rows_sound cert_11010 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10884_11137 {r : ℕ} (h1 : 10884 ≤ r) (h2 : r < 11137) : fast r := by
  by_cases h : r < 11010
  · exact b_10884_11010 h1 h
  · exact b_11010_11137 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10631_11137 {r : ℕ} (h1 : 10631 ≤ r) (h2 : r < 11137) : fast r := by
  by_cases h : r < 10884
  · exact b_10631_10884 h1 h
  · exact b_10884_11137 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10125_11137 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 11137) : fast r := by
  by_cases h : r < 10631
  · exact b_10125_10631 h1 h
  · exact b_10631_11137 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11137 : rows fast 11137 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11137_11263 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 11263) : fast r := rows_sound cert_11137 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11263 : rows fast 11263 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11263_11390 {r : ℕ} (h1 : 11263 ≤ r) (h2 : r < 11390) : fast r := rows_sound cert_11263 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11137_11390 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 11390) : fast r := by
  by_cases h : r < 11263
  · exact b_11137_11263 h1 h
  · exact b_11263_11390 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11390 : rows fast 11390 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11390_11516 {r : ℕ} (h1 : 11390 ≤ r) (h2 : r < 11516) : fast r := rows_sound cert_11390 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11516 : rows fast 11516 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11516_11643 {r : ℕ} (h1 : 11516 ≤ r) (h2 : r < 11643) : fast r := rows_sound cert_11516 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11390_11643 {r : ℕ} (h1 : 11390 ≤ r) (h2 : r < 11643) : fast r := by
  by_cases h : r < 11516
  · exact b_11390_11516 h1 h
  · exact b_11516_11643 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11137_11643 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 11643) : fast r := by
  by_cases h : r < 11390
  · exact b_11137_11390 h1 h
  · exact b_11390_11643 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11643 : rows fast 11643 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11643_11769 {r : ℕ} (h1 : 11643 ≤ r) (h2 : r < 11769) : fast r := rows_sound cert_11643 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11769 : rows fast 11769 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11769_11896 {r : ℕ} (h1 : 11769 ≤ r) (h2 : r < 11896) : fast r := rows_sound cert_11769 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11643_11896 {r : ℕ} (h1 : 11643 ≤ r) (h2 : r < 11896) : fast r := by
  by_cases h : r < 11769
  · exact b_11643_11769 h1 h
  · exact b_11769_11896 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_11896 : rows fast 11896 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11896_12023 {r : ℕ} (h1 : 11896 ≤ r) (h2 : r < 12023) : fast r := rows_sound cert_11896 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12023 : rows fast 12023 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12023_12150 {r : ℕ} (h1 : 12023 ≤ r) (h2 : r < 12150) : fast r := rows_sound cert_12023 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11896_12150 {r : ℕ} (h1 : 11896 ≤ r) (h2 : r < 12150) : fast r := by
  by_cases h : r < 12023
  · exact b_11896_12023 h1 h
  · exact b_12023_12150 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11643_12150 {r : ℕ} (h1 : 11643 ≤ r) (h2 : r < 12150) : fast r := by
  by_cases h : r < 11896
  · exact b_11643_11896 h1 h
  · exact b_11896_12150 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_11137_12150 {r : ℕ} (h1 : 11137 ≤ r) (h2 : r < 12150) : fast r := by
  by_cases h : r < 11643
  · exact b_11137_11643 h1 h
  · exact b_11643_12150 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_10125_12150 {r : ℕ} (h1 : 10125 ≤ r) (h2 : r < 12150) : fast r := by
  by_cases h : r < 11137
  · exact b_10125_11137 h1 h
  · exact b_11137_12150 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_12150 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 12150) : fast r := by
  by_cases h : r < 10125
  · exact b_8100_10125 h1 h
  · exact b_10125_12150 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12150 : rows fast 12150 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_12276 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 12276) : fast r := rows_sound cert_12150 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12276 : rows fast 12276 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12276_12403 {r : ℕ} (h1 : 12276 ≤ r) (h2 : r < 12403) : fast r := rows_sound cert_12276 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_12403 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 12403) : fast r := by
  by_cases h : r < 12276
  · exact b_12150_12276 h1 h
  · exact b_12276_12403 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12403 : rows fast 12403 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12403_12529 {r : ℕ} (h1 : 12403 ≤ r) (h2 : r < 12529) : fast r := rows_sound cert_12403 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12529 : rows fast 12529 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12529_12656 {r : ℕ} (h1 : 12529 ≤ r) (h2 : r < 12656) : fast r := rows_sound cert_12529 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12403_12656 {r : ℕ} (h1 : 12403 ≤ r) (h2 : r < 12656) : fast r := by
  by_cases h : r < 12529
  · exact b_12403_12529 h1 h
  · exact b_12529_12656 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_12656 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 12656) : fast r := by
  by_cases h : r < 12403
  · exact b_12150_12403 h1 h
  · exact b_12403_12656 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12656 : rows fast 12656 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12656_12782 {r : ℕ} (h1 : 12656 ≤ r) (h2 : r < 12782) : fast r := rows_sound cert_12656 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12782 : rows fast 12782 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12782_12909 {r : ℕ} (h1 : 12782 ≤ r) (h2 : r < 12909) : fast r := rows_sound cert_12782 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12656_12909 {r : ℕ} (h1 : 12656 ≤ r) (h2 : r < 12909) : fast r := by
  by_cases h : r < 12782
  · exact b_12656_12782 h1 h
  · exact b_12782_12909 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_12909 : rows fast 12909 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12909_13035 {r : ℕ} (h1 : 12909 ≤ r) (h2 : r < 13035) : fast r := rows_sound cert_12909 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13035 : rows fast 13035 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13035_13162 {r : ℕ} (h1 : 13035 ≤ r) (h2 : r < 13162) : fast r := rows_sound cert_13035 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12909_13162 {r : ℕ} (h1 : 12909 ≤ r) (h2 : r < 13162) : fast r := by
  by_cases h : r < 13035
  · exact b_12909_13035 h1 h
  · exact b_13035_13162 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12656_13162 {r : ℕ} (h1 : 12656 ≤ r) (h2 : r < 13162) : fast r := by
  by_cases h : r < 12909
  · exact b_12656_12909 h1 h
  · exact b_12909_13162 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_13162 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 13162) : fast r := by
  by_cases h : r < 12656
  · exact b_12150_12656 h1 h
  · exact b_12656_13162 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13162 : rows fast 13162 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13162_13288 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 13288) : fast r := rows_sound cert_13162 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13288 : rows fast 13288 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13288_13415 {r : ℕ} (h1 : 13288 ≤ r) (h2 : r < 13415) : fast r := rows_sound cert_13288 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13162_13415 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 13415) : fast r := by
  by_cases h : r < 13288
  · exact b_13162_13288 h1 h
  · exact b_13288_13415 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13415 : rows fast 13415 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13415_13541 {r : ℕ} (h1 : 13415 ≤ r) (h2 : r < 13541) : fast r := rows_sound cert_13415 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13541 : rows fast 13541 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13541_13668 {r : ℕ} (h1 : 13541 ≤ r) (h2 : r < 13668) : fast r := rows_sound cert_13541 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13415_13668 {r : ℕ} (h1 : 13415 ≤ r) (h2 : r < 13668) : fast r := by
  by_cases h : r < 13541
  · exact b_13415_13541 h1 h
  · exact b_13541_13668 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13162_13668 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 13668) : fast r := by
  by_cases h : r < 13415
  · exact b_13162_13415 h1 h
  · exact b_13415_13668 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13668 : rows fast 13668 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13668_13794 {r : ℕ} (h1 : 13668 ≤ r) (h2 : r < 13794) : fast r := rows_sound cert_13668 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13794 : rows fast 13794 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13794_13921 {r : ℕ} (h1 : 13794 ≤ r) (h2 : r < 13921) : fast r := rows_sound cert_13794 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13668_13921 {r : ℕ} (h1 : 13668 ≤ r) (h2 : r < 13921) : fast r := by
  by_cases h : r < 13794
  · exact b_13668_13794 h1 h
  · exact b_13794_13921 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_13921 : rows fast 13921 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13921_14048 {r : ℕ} (h1 : 13921 ≤ r) (h2 : r < 14048) : fast r := rows_sound cert_13921 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14048 : rows fast 14048 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14048_14175 {r : ℕ} (h1 : 14048 ≤ r) (h2 : r < 14175) : fast r := rows_sound cert_14048 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13921_14175 {r : ℕ} (h1 : 13921 ≤ r) (h2 : r < 14175) : fast r := by
  by_cases h : r < 14048
  · exact b_13921_14048 h1 h
  · exact b_14048_14175 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13668_14175 {r : ℕ} (h1 : 13668 ≤ r) (h2 : r < 14175) : fast r := by
  by_cases h : r < 13921
  · exact b_13668_13921 h1 h
  · exact b_13921_14175 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_13162_14175 {r : ℕ} (h1 : 13162 ≤ r) (h2 : r < 14175) : fast r := by
  by_cases h : r < 13668
  · exact b_13162_13668 h1 h
  · exact b_13668_14175 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_14175 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 14175) : fast r := by
  by_cases h : r < 13162
  · exact b_12150_13162 h1 h
  · exact b_13162_14175 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14175 : rows fast 14175 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14175_14301 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 14301) : fast r := rows_sound cert_14175 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14301 : rows fast 14301 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14301_14428 {r : ℕ} (h1 : 14301 ≤ r) (h2 : r < 14428) : fast r := rows_sound cert_14301 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14175_14428 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 14428) : fast r := by
  by_cases h : r < 14301
  · exact b_14175_14301 h1 h
  · exact b_14301_14428 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14428 : rows fast 14428 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14428_14554 {r : ℕ} (h1 : 14428 ≤ r) (h2 : r < 14554) : fast r := rows_sound cert_14428 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14554 : rows fast 14554 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14554_14681 {r : ℕ} (h1 : 14554 ≤ r) (h2 : r < 14681) : fast r := rows_sound cert_14554 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14428_14681 {r : ℕ} (h1 : 14428 ≤ r) (h2 : r < 14681) : fast r := by
  by_cases h : r < 14554
  · exact b_14428_14554 h1 h
  · exact b_14554_14681 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14175_14681 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 14681) : fast r := by
  by_cases h : r < 14428
  · exact b_14175_14428 h1 h
  · exact b_14428_14681 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14681 : rows fast 14681 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14681_14807 {r : ℕ} (h1 : 14681 ≤ r) (h2 : r < 14807) : fast r := rows_sound cert_14681 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14807 : rows fast 14807 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14807_14934 {r : ℕ} (h1 : 14807 ≤ r) (h2 : r < 14934) : fast r := rows_sound cert_14807 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14681_14934 {r : ℕ} (h1 : 14681 ≤ r) (h2 : r < 14934) : fast r := by
  by_cases h : r < 14807
  · exact b_14681_14807 h1 h
  · exact b_14807_14934 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_14934 : rows fast 14934 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14934_15060 {r : ℕ} (h1 : 14934 ≤ r) (h2 : r < 15060) : fast r := rows_sound cert_14934 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15060 : rows fast 15060 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15060_15187 {r : ℕ} (h1 : 15060 ≤ r) (h2 : r < 15187) : fast r := rows_sound cert_15060 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14934_15187 {r : ℕ} (h1 : 14934 ≤ r) (h2 : r < 15187) : fast r := by
  by_cases h : r < 15060
  · exact b_14934_15060 h1 h
  · exact b_15060_15187 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14681_15187 {r : ℕ} (h1 : 14681 ≤ r) (h2 : r < 15187) : fast r := by
  by_cases h : r < 14934
  · exact b_14681_14934 h1 h
  · exact b_14934_15187 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14175_15187 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 15187) : fast r := by
  by_cases h : r < 14681
  · exact b_14175_14681 h1 h
  · exact b_14681_15187 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15187 : rows fast 15187 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15187_15313 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 15313) : fast r := rows_sound cert_15187 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15313 : rows fast 15313 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15313_15440 {r : ℕ} (h1 : 15313 ≤ r) (h2 : r < 15440) : fast r := rows_sound cert_15313 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15187_15440 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 15440) : fast r := by
  by_cases h : r < 15313
  · exact b_15187_15313 h1 h
  · exact b_15313_15440 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15440 : rows fast 15440 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15440_15566 {r : ℕ} (h1 : 15440 ≤ r) (h2 : r < 15566) : fast r := rows_sound cert_15440 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15566 : rows fast 15566 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15566_15693 {r : ℕ} (h1 : 15566 ≤ r) (h2 : r < 15693) : fast r := rows_sound cert_15566 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15440_15693 {r : ℕ} (h1 : 15440 ≤ r) (h2 : r < 15693) : fast r := by
  by_cases h : r < 15566
  · exact b_15440_15566 h1 h
  · exact b_15566_15693 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15187_15693 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 15693) : fast r := by
  by_cases h : r < 15440
  · exact b_15187_15440 h1 h
  · exact b_15440_15693 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15693 : rows fast 15693 126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15693_15819 {r : ℕ} (h1 : 15693 ≤ r) (h2 : r < 15819) : fast r := rows_sound cert_15693 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15819 : rows fast 15819 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15819_15946 {r : ℕ} (h1 : 15819 ≤ r) (h2 : r < 15946) : fast r := rows_sound cert_15819 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15693_15946 {r : ℕ} (h1 : 15693 ≤ r) (h2 : r < 15946) : fast r := by
  by_cases h : r < 15819
  · exact b_15693_15819 h1 h
  · exact b_15819_15946 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_15946 : rows fast 15946 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15946_16073 {r : ℕ} (h1 : 15946 ≤ r) (h2 : r < 16073) : fast r := rows_sound cert_15946 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert_16073 : rows fast 16073 127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_16073_16200 {r : ℕ} (h1 : 16073 ≤ r) (h2 : r < 16200) : fast r := rows_sound cert_16073 h1 (by omega)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15946_16200 {r : ℕ} (h1 : 15946 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 16073
  · exact b_15946_16073 h1 h
  · exact b_16073_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15693_16200 {r : ℕ} (h1 : 15693 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 15946
  · exact b_15693_15946 h1 h
  · exact b_15946_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_15187_16200 {r : ℕ} (h1 : 15187 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 15693
  · exact b_15187_15693 h1 h
  · exact b_15693_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_14175_16200 {r : ℕ} (h1 : 14175 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 15187
  · exact b_14175_15187 h1 h
  · exact b_15187_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_12150_16200 {r : ℕ} (h1 : 12150 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 14175
  · exact b_12150_14175 h1 h
  · exact b_14175_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_8100_16200 {r : ℕ} (h1 : 8100 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 12150
  · exact b_8100_12150 h1 h
  · exact b_12150_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem b_0_16200 {r : ℕ} (h1 : 0 ≤ r) (h2 : r < 16200) : fast r := by
  by_cases h : r < 8100
  · exact b_0_8100 h1 h
  · exact b_8100_16200 (by omega) h2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
theorem pointwise (r : ℕ) : kernel ws r ≤ wanted (-100000000) r + budget gs r := by
  by_cases h : r < 16200
  · apply of_decide_eq_true
    change raw ws gs (-100000000) r = true
    rw [← fast_iff]
    exact (b_0_16200 (Nat.zero_le r) h)
  · have H := far_kernel ws r (fun v hv => (of_decide_eq_true (List.all_eq_true.mp weight_spec v hv)).1)
    have G := full_budget gs (fun g hg => (of_decide_eq_true (List.all_eq_true.mp gate_spec g hg)).2) (show 16200≤ r by omega)
    rw [density_zero,zero_mul,zero_add] at H
    rw [wanted,if_neg (by omega : r≠1),zero_add,G]
    exact H.trans full_cap
end NoeDyadic.Upper

open Finset Real ArithmeticFunction ProgressionEstimate
namespace NoeDyadic
noncomputable section

def form (ws : List Term) (X : ℕ) : ℝ :=
  (ws.map fun w => (w.weight:ℝ)*factLog (X/w.scale)).sum

def WellScaled (w : Term) := 0 < w.scale ∧ w.scale ≤ 1048576 ∧
  2^w.exponent ≤ w.scale^2048 ∧ w.scale^2048 ≤ 2^(w.exponent+1)

theorem score_bound (w : Term) (hw : WellScaled w) :
    (w.score:ℝ)*Real.log 2 ≤ 2048*(-(w.index:ℝ)*Real.log w.scale) := by
  obtain ⟨hp,_,hl,hu⟩ := hw
  have pos : (0:ℝ) < w.scale := by exact_mod_cast hp
  have l := Real.log_le_log (show (0:ℝ)<2^w.exponent by positivity)
    (show (2:ℝ)^w.exponent ≤ (w.scale:ℝ)^2048 by exact_mod_cast hl)
  have u := Real.log_le_log (show (0:ℝ)<(w.scale:ℝ)^2048 by positivity)
    (show (w.scale:ℝ)^2048 ≤ (2:ℝ)^(w.exponent+1) by exact_mod_cast hu)
  rw [Real.log_pow,Real.log_pow] at l u
  by_cases h : 0 < w.index
  · have h' : (0:ℝ) ≤ w.index := by exact_mod_cast h.le
    simp only [Term.score,if_pos h,Int.cast_mul,Int.cast_neg,Int.cast_add,Int.cast_natCast,Int.cast_one]
    push_cast at l u; nlinarith only [mul_le_mul_of_nonneg_left u h']
  · have h' : (0:ℝ) ≤ -(w.index:ℝ) := by exact_mod_cast (show 0 ≤ -w.index by omega)
    simp only [Term.score,if_neg h,add_zero,Int.cast_mul,Int.cast_neg,Int.cast_natCast]
    push_cast at l; nlinarith only [mul_le_mul_of_nonneg_left l h']

theorem log_cost {X : ℝ} (hX : 1048576 ≤ X) :
    1+Real.log (X+1) ≤ 16*(X/1048576) := by
  have hx : 0 < X := by linarith
  have h := Real.log_le_log (show 0 < X+1 by linarith) (show X+1≤2*X by linarith)
  have eq : 2*X=(2:ℝ)^21*(X/1048576) := by ring
  rw [eq,Real.log_mul (by positivity) (by positivity),Real.log_pow] at h
  norm_num at h
  have ht := Real.log_le_sub_one_of_pos (show 0 < X/1048576 by positivity)
  have h2 : Real.log 2 ≤ 7/10 := by
    have hn : (2:ℝ) ≤ (1007/1000:ℝ)^100 := by norm_num
    have hh := Real.log_le_log (by norm_num : (0:ℝ)<2) hn
    rw [Real.log_pow] at hh
    linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<1007/1000)]
  linarith only [h,ht,h2,hX]

theorem term_lower (w : Term) (hw : WellScaled w) {X : ℕ} (hX : 1048576≤ X) :
    (w.index:ℝ)*H X + (X:ℝ)/2048*((w.score:ℝ)*Real.log 2) -
      (|w.weight|:ℤ)*(16*((X:ℝ)/1048576)) ≤ (w.weight:ℝ)*factLog (X/w.scale) := by
  have hx : (0:ℝ) < X := by exact_mod_cast (show 0 < X by omega)
  have hxr : (1048576:ℝ) ≤ X := by exact_mod_cast hX
  have hi : (0:ℝ) < w.scale := by exact_mod_cast hw.1
  have one : (1:ℝ)≤ w.scale := by exact_mod_cast hw.1
  have xmax : (w.scale:ℝ) ≤ X := by exact_mod_cast hw.2.1.trans hX
  have ht : (1:ℝ) ≤ X/w.scale := (one_le_div hi).2 xmax
  have he := factLog_error ht
  rw [Nat.floor_div_natCast,Nat.floor_natCast] at he
  have logr := Real.log_le_log (show 0<(X:ℝ)/w.scale+1 by positivity)
    (show (X:ℝ)/w.scale+1 ≤ X+1 by linarith only [div_le_self hx.le one])
  have e := he.trans ((add_le_add_right logr 1).trans (log_cost hxr))
  have ev := mul_le_mul_of_nonneg_left e (abs_nonneg (w.weight:ℝ))
  rw [← abs_mul,mul_sub] at ev
  have hlo := (abs_le.mp ev).1
  have algebra : (w.weight:ℝ)*H ((X:ℝ)/w.scale) =
      (w.index:ℝ)*H X+(X:ℝ)*(-(w.index:ℝ)*Real.log w.scale) := by
    simp only [Term.weight,Int.cast_mul,Int.cast_natCast,H,Real.log_div hx.ne' hi.ne']
    field_simp; ring
  have hl := mul_le_mul_of_nonneg_left (score_bound w hw) hx.le
  rw [algebra] at hlo; push_cast
  linarith only [hlo,hl]

theorem form_lower (ws : List Term) (hw : ∀ w ∈ ws, WellScaled w) {X : ℕ} (hX : 1048576≤ X) :
    (((ws.map Term.index).sum:ℤ):ℝ)*H X + ((X:ℝ)/2048)*(((ws.map Term.score).sum:ℤ)*Real.log 2) -
       (((ws.map fun w => |w.weight|).sum:ℤ):ℝ)*(16*((X:ℝ)/1048576)) ≤ form ws X := by
  induction ws with
  | nil => simp [form]
  | cons w t ih =>
    have h := term_lower w (hw w (by simp)) hX
    have r := ih (fun v hv => hw v (by simp [hv]))
    simp only [form,List.map_cons,List.sum_cons,Int.cast_add] at *
    linarith only [h,r]

theorem expanded (ws : List Term) (X : ℕ) :
    form ws X = ∑ d ∈ Ioc 0 X, vonMangoldt d * (kernel ws (X/d):ℝ) := by
  induction ws with
  | nil => simp [form,kernel]
  | cons w t ih =>
    have c := convolution (N:=X/w.scale) (X:=X) (Nat.div_le_self _ _)
    change (w.weight:ℝ)*factLog (X/w.scale)+form t X = _
    rw [c,ih,mul_sum]
    simp only [kernel,List.map_cons,List.sum_cons,Int.cast_add,mul_add,sum_add_distrib]
    apply congrArg₂ (·+·) _ rfl
    apply sum_congr rfl; intro d _
    have eq : X/w.scale/d = X/d/w.scale := by simp [Nat.div_div_eq_div_mul,Nat.mul_comm]
    simp only [eq,Int.cast_mul,Int.cast_natCast]; ring
end
end NoeDyadic

open Finset Real ArithmeticFunction
namespace NoeDyadic
noncomputable section

def mass (X : ℕ) := ∑ d ∈ Ioc (X/2) X, vonMangoldt d
def cost (gs : List Gate) : ℚ := (gs.map fun g => (g.2:ℚ)/(g.1:ℚ)).sum

theorem single_gate {X : ℕ} (g : Gate) (hg : 0 < g.1) :
    (∑ d ∈ Ioc 0 X, (if g.1 ≤ X/d then vonMangoldt d else 0)) =
    ∑ d ∈ Ioc 0 (X/g.1), vonMangoldt d := by
  rw [← sum_filter]
  congr 1; ext d; simp only [mem_filter,mem_Ioc]
  constructor
  · rintro ⟨⟨hd,_⟩,h⟩; exact ⟨hd,(Nat.le_div_iff_mul_le hg).2
      (by simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hd).1 h)⟩
  · rintro ⟨hd,h⟩; exact ⟨⟨hd,h.trans (Nat.div_le_self _ _)⟩,(Nat.le_div_iff_mul_le hd).2
      (by simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hg).1 h)⟩

theorem all_gates {X : ℕ} (H : ∀ i : ℕ, 0 < i → (∑ d ∈ Ioc 0 (X/i), vonMangoldt d) ≤ (7/5)*((X:ℝ)/i))
    (gs : List Gate) (hg : ∀ g∈gs, 0 < g.1) :
    (∑ d ∈ Ioc 0 X, vonMangoldt d*(budget gs (X/d):ℝ)) ≤
      (X:ℝ)*(7/5)*(cost gs:ℝ) := by
  induction gs with
  | nil => simp [cost,budget]
  | cons g t ih =>
    have hp := hg g (by simp)
    have ht := ih (fun v hv => hg v (by simp [hv]))
    have row (d : ℕ) : vonMangoldt d*(budget (g::t) (X/d):ℝ) =
        (g.2:ℝ)*(if g.1≤ X/d then vonMangoldt d else 0)+vonMangoldt d*(budget t (X/d):ℝ) := by
      simp only [budget,List.map_cons,List.sum_cons,Int.cast_add,mul_add]
      split_ifs <;> simp [mul_comm]
    simp_rw [row]; rw [sum_add_distrib,← mul_sum,single_gate g hp]
    have h := mul_le_mul_of_nonneg_left (H g.1 hp) (Nat.cast_nonneg (α:=ℝ) g.2)
    change _ ≤ (X:ℝ)*(7/5)*(((g.2:ℚ)/(g.1:ℚ)+cost t:ℚ):ℝ)
    push_cast
    exact (add_le_add h ht).trans_eq (by ring)

theorem wanted_sum (u : ℤ) (X : ℕ) :
    (∑ d ∈ Ioc 0 X, vonMangoldt d*(wanted u (X/d):ℝ)) = (u:ℝ)*mass X := by
  have eq (d : ℕ) (hd : d ∈ Ioc 0 X) : X/d = 1 ↔ X/2 < d := by
    obtain ⟨hd,hh⟩ := mem_Ioc.mp hd
    rw [Nat.div_eq_iff hd]; omega
  have row (d : ℕ) (hd : d∈Ioc 0 X) : vonMangoldt d*(wanted u (X/d):ℝ) =
      (u:ℝ)*(if X/2 < d then vonMangoldt d else 0) := by
    unfold wanted; by_cases h : X/2 < d
    · simp [h,(eq d hd).2 h,mul_comm]
    · simp [h,show X/d≠1 from fun he => h ((eq d hd).1 he)]
  rw [sum_congr rfl row,← mul_sum,← sum_filter]
  unfold mass
  congr 2; ext d; simp only [mem_filter,mem_Ioc]; omega

theorem form_upper {X : ℕ} (H : ∀ i : ℕ, 0 < i → (∑ d ∈ Ioc 0 (X/i), vonMangoldt d) ≤ (7/5)*((X:ℝ)/i))
    (ws : List Term) (gs : List Gate) (u : ℤ) (hg : ∀ g∈gs, 0 < g.1)
    (hc : ∀ r, kernel ws r ≤ wanted u r + budget gs r) :
    form ws X ≤ (u:ℝ)*mass X+(X:ℝ)*(7/5)*(cost gs:ℝ) := by
  rw [expanded]
  have point (d : ℕ) : (kernel ws (X/d):ℝ) ≤ (wanted u (X/d):ℝ)+(budget gs (X/d):ℝ) := by exact_mod_cast hc (X/d)
  have h : (∑ d ∈ Ioc 0 X, vonMangoldt d*(kernel ws (X/d):ℝ)) ≤
      ∑ d ∈ Ioc 0 X, vonMangoldt d*((wanted u (X/d):ℝ)+(budget gs (X/d):ℝ)) :=
    sum_le_sum (fun d _ => mul_le_mul_of_nonneg_left (point d) vonMangoldt_nonneg)
  simp only [mul_add,sum_add_distrib,wanted_sum] at h
  exact h.trans (add_le_add le_rfl (all_gates H gs hg))
end
end NoeDyadic

open Finset Nat Real ArithmeticFunction OMA.S_oeis_a192820
namespace NoeDyadic
noncomputable section

def window (x : ℕ) := (Ioc (x/2) x).filter Nat.Prime

theorem window_card (x : ℕ) : (window x).card = halfCount x := by
  have he : window x = Nat.primesLE x \ Nat.primesLE (x/2) := by
    ext p; by_cases h : p.Prime <;> simp [window,Nat.mem_primesLE,h] <;> omega
  have sub : Nat.primesLE (x/2) ⊆ Nat.primesLE x := by
    intro p hp; obtain ⟨hl,pr⟩ := Nat.mem_primesLE.mp hp
    exact Nat.mem_primesLE.mpr ⟨hl.trans (Nat.div_le_self _ _),pr⟩
  rw [he,card_sdiff_of_subset sub,Nat.primesLE_card_eq_primeCounting,Nat.primesLE_card_eq_primeCounting,halfCount]

def nonprimeMass (x : ℕ) := ∑ d ∈ (Ioc 0 x).filter (fun n => ¬n.Prime), vonMangoldt d

theorem mass_logs {x : ℕ} (_ht : 1≤ x) :
    mass x ≤ (halfCount x:ℝ)*Real.log x + nonprimeMass x := by
  let A := Ioc (x/2) x
  have part := Finset.sum_filter_add_sum_filter_not A Nat.Prime (fun d => vonMangoldt d)
  have low : (∑ d ∈ A.filter Nat.Prime, vonMangoldt d) ≤ (halfCount x:ℝ)*Real.log x := by
    rw [← window_card]
    change _ ≤ ((A.filter Nat.Prime).card:ℝ)*Real.log x
    rw [← nsmul_eq_mul,← sum_const]
    apply sum_le_sum; intro d hd; obtain ⟨hm,hp⟩ := mem_filter.mp hd
    rw [vonMangoldt_apply_prime hp]
    exact Real.log_le_log (by exact_mod_cast hp.pos) (by exact_mod_cast (mem_Ioc.mp hm).2)
  have rest : (∑ d ∈ A.filter (fun d => ¬d.Prime), vonMangoldt d) ≤ nonprimeMass x := by
    unfold nonprimeMass
    apply sum_le_sum_of_subset_of_nonneg _ (fun _ _ _ => vonMangoldt_nonneg)
    intro d hd; obtain ⟨hm,np⟩ := mem_filter.mp hd
    obtain ⟨hl,hu⟩ := mem_Ioc.mp hm
    exact mem_filter.mpr ⟨mem_Ioc.mpr ⟨by omega,hu⟩,np⟩
  change (∑ d ∈ A, vonMangoldt d) ≤ _
  rw [← part]; exact add_le_add low rest

theorem logs_mass (x : ℕ) {u : ℝ} (hu : 0 < u) (hl : ∀ p∈window x, u≤ p) :
    (halfCount x:ℝ)*Real.log u ≤ mass x := by
  have h : (∑ p ∈ window x, Real.log u) ≤ ∑ p ∈ window x, vonMangoldt p := by
    apply sum_le_sum; intro p hp
    rw [vonMangoldt_apply_prime (mem_filter.mp hp).2]
    exact Real.log_le_log hu (hl p hp)
  rw [sum_const,nsmul_eq_mul,window_card] at h
  exact h.trans (sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun _ _ _ => vonMangoldt_nonneg))

theorem log_on_window {x p : ℕ} (hp : p∈window x) : (x:ℝ)/2 ≤ p := by
  have h := (mem_Ioc.mp (mem_filter.mp hp).1).1
  have hh : x ≤ 2*p := by omega
  have hr : (x:ℝ) ≤ 2*p := by exact_mod_cast hh
  linarith

theorem log_on_half {x p : ℕ} (hp : p∈window (x/2)) : (x:ℝ)/4 ≤ p := by
  have h := (mem_Ioc.mp (mem_filter.mp hp).1).1
  have hh : x ≤ 4*p := by omega
  have hr : (x:ℝ) ≤ 4*p := by exact_mod_cast hh
  linarith
end
end NoeDyadic

open Nat Finset Real ArithmeticFunction
open scoped Chebyshev
namespace DyadicAP

theorem lcm_half {n : ℕ} (hn : 2 ≤ n) :
    n.lcmUpto ∣ n.choose (n/2) * ((n+1)/2).lcmUpto := by
  let h := (n+1)/2
  let k := n/2
  have hsum : k + h = n := by dsimp [h,k]; omega
  have hk : k ≤ h := by dsimp [k,h]; omega
  have hk' : k ≤ n := by omega
  have hcn := Nat.choose_ne_zero hk'
  apply (Nat.factorization_prime_le_iff_dvd (Nat.lcmUpto_ne_zero _) (Nat.mul_ne_zero hcn (Nat.lcmUpto_ne_zero _))).mp
  intro p hp
  rw [Nat.factorization_mul hcn (Nat.lcmUpto_ne_zero _), Finsupp.add_apply,
    Nat.factorization_lcmUpto _ hp, Nat.factorization_lcmUpto _ hp]
  change p.log n ≤ (n.choose k).factorization p + p.log h
  by_cases le : p.log n ≤ p.log h
  · omega
  have hpow : p^(p.log h+1) > h := Nat.lt_pow_succ_log_self hp.one_lt _
  have two := hp.two_le
  have hbound : n < p^(p.log h+1+1) := by
    rw [pow_succ]; nlinarith [Nat.mul_le_mul (show 2≤ p by omega) (show h+1≤ p^(p.log h+1) by omega)]
  have hlog := Nat.log_lt_of_lt_pow (show n≠0 by omega) hbound
  have hc : 0 < (n.choose k).factorization p := by
    rw [Nat.factorization_choose hp hk' (Nat.lt_succ_self _), Finset.card_pos]
    use p.log n
    have hl : h < p^(p.log n) := by
      by_contra! hh; exact le (Nat.le_log_of_pow_le hp.one_lt hh)
    have hpN := Nat.pow_log_le_self p (show n≠0 by omega)
    have hnk : n-k = h := by omega
    simp only [mem_filter,mem_Ico,hnk,Nat.mod_eq_of_lt (hk.trans_lt hl),Nat.mod_eq_of_lt hl]
    exact ⟨⟨by omega,by omega⟩,by omega⟩
  omega

theorem lcmUpto_le_four (n : ℕ) : n.lcmUpto ≤ 4^n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases small : n<2
    · have hsmall : n=0 ∨ n=1 := by omega
      rcases hsmall with rfl|rfl <;> decide
    have hh : (n+1)/2 < n := by omega
    have hc : n.choose (n/2) ≤ 2^(n-1) := by
      simpa only [show n-1+1=n by omega] using Nat.choose_succ_le_two_pow (n-1) (n/2)
    have hr := Nat.le_of_dvd (Nat.mul_pos (Nat.choose_pos (by omega)) (Nat.lcmUpto_pos _))
      (lcm_half (show 2≤ n by omega))
    apply le_trans hr; apply le_trans (Nat.mul_le_mul hc (ih _ hh))
    rw [show (4:ℕ)=2^2 by decide, ← pow_mul, ← pow_mul, ← pow_add]
    apply Nat.pow_le_pow_right (by decide); omega

theorem psi_sharp {x : ℝ} (hx : 0≤ x) : ψ x ≤ (7/5:ℝ)*x := by
  rw [Chebyshev.psi_eq_psi_coe_floor, Chebyshev.psi_eq_log_lcmUpto]
  have hb : (⌊x⌋₊.lcmUpto : ℝ) ≤ 4^⌊x⌋₊ := by exact_mod_cast lcmUpto_le_four ⌊x⌋₊
  have hl := Real.log_le_log (show (0:ℝ)<⌊x⌋₊.lcmUpto by exact_mod_cast Nat.lcmUpto_pos _) hb
  rw [Real.log_pow] at hl
  have h4 : Real.log 4 ≤ (7/5:ℝ) := by
    have hn : (4:ℝ) ≤ (1007/1000:ℝ)^200 := by norm_num
    have hh := Real.log_le_log (by norm_num : (0:ℝ)<4) hn
    rw [Real.log_pow] at hh
    linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<1007/1000)]
  nlinarith only [hl, mul_le_mul_of_nonneg_left h4 (Nat.cast_nonneg ⌊x⌋₊),Nat.floor_le hx]

theorem psi_powers {x : ℝ} (hx : 1≤ x) : ψ x - θ x ≤ (21/5:ℝ)*√x := by
  have h (n : ℕ) (hn : 2≤ n) : ψ (x ^ (1 / (n:ℝ))) ≤ (7/5:ℝ)*√x := by
    grw [psi_sharp (by positivity), Real.sqrt_eq_rpow]
    gcongr; norm_cast
  linarith only [Chebyshev.psi_sub_theta_le_psi_add_psi_add_psi x,h 2 (by decide),h 3 (by decide),h 5 (by decide)]
end DyadicAP

open Finset Nat OMA.S_oeis_a192820
namespace NoeDyadic
noncomputable section

def WindowCondition := ∀ x : ℕ, ∃ z : ℕ, x/2 ≤ z ∧ ∀ y : ℕ, x ≤ y →
  halfCount z + x.primeCounting/7 ≤ halfCount y

theorem eventual_half (windows : WindowCondition) (k : ℕ) :
    ∃ t : ℕ, ∀ y : ℕ, t ≤ y → k ≤ halfCount y := by
  obtain ⟨x,hx⟩ := Nat.surjective_primeCounting (7*k)
  obtain ⟨z,_,hz⟩ := windows x
  refine ⟨x,?_⟩; intro y hy
  have h := hz y hy; rw [hx] at h; omega

theorem at_threshold (hw : WindowCondition) (k : ℕ) : ∀ y, R k ≤ y → k ≤ halfCount y :=
  Nat.sInf_mem (eventual_half hw k)

theorem half_step (x : ℕ) : halfCount (x+1) ≤ halfCount x + 1 := by
  have hm := Nat.monotone_primeCounting (show x/2≤(x+1)/2 by omega)
  have hc : (x+1).primeCounting ≤ x.primeCounting+1 := by
    change Nat.count Nat.Prime (x+1+1) ≤ Nat.count Nat.Prime (x+1)+1
    rw [Nat.count_succ]; split <;> omega
  unfold halfCount; omega

theorem threshold_value (hw : WindowCondition) {k : ℕ} (hk : 0 < k) : halfCount (R k) = k := by
  have hgood := at_threshold hw k
  have h0 : R k ≠ 0 := by
    intro h; have hbad := hgood 0 (by omega)
    simp [halfCount] at hbad; omega
  have hprev : ¬ k ≤ halfCount (R k-1) := by
    intro h
    have H : ∀ y, R k-1 ≤ y → k ≤ halfCount y := by
      intro y hy
      by_cases z : y = R k-1
      · simpa only [z] using h
      · exact hgood y (by omega)
    have hle : R k ≤ R k-1 := Nat.sInf_le H
    omega
  have last := half_step (R k-1)
  rw [show R k-1+1=R k by omega] at last
  have h := hgood (R k) le_rfl; omega

theorem guaranteed (hw : WindowCondition) (x n : ℕ) (hn : 7*n ≤ x.primeCounting) : n ≤ ramCount x := by
  classical
  obtain ⟨z,hz,cover⟩ := hw x
  let ks := Ioc (halfCount z) (halfCount z+n)
  have loc {k : ℕ} (hk : k∈ks) : R k∈(Ioc (x/2) x).filter IsRamanujanPrime := by
    obtain ⟨hl,hu⟩ := mem_Ioc.mp hk
    have hpos : 0 < k := by omega
    have hright : R k ≤ x := by
      apply Nat.sInf_le
      intro y hy; have hy' := cover y hy; omega
    have hleft : x/2 < R k := by
      by_contra! h
      have hh := at_threshold hw k z (h.trans hz); omega
    exact mem_filter.mpr ⟨mem_Ioc.mpr ⟨hleft,hright⟩,k,hpos,rfl⟩
  have sub : ks.image R ⊆ (Ioc (x/2) x).filter IsRamanujanPrime := by
    intro a ha; obtain ⟨k,hk,rfl⟩ := mem_image.mp ha; exact loc hk
  have inj : Set.InjOn R (ks:Set ℕ) := by
    intro k hk j hj he
    have hk0 := (mem_Ioc.mp hk).1; have hj0 := (mem_Ioc.mp hj).1
    have u := threshold_value hw (by omega : 0 < k)
    have v := threshold_value hw (by omega : 0 < j)
    rwa [he,v,eq_comm] at u
  have h := card_le_card sub
  rw [Finset.card_image_iff.mpr inj] at h
  simpa [ks,ramCount] using h

theorem from_windows (hw : WindowCondition) (n : ℕ) :
    ∃ m : ℕ, IsLeast (Thresholds n) m ∧ Nat.primeCounting m ≤ 7*n := by
  obtain ⟨t,ht⟩ := Nat.surjective_primeCounting (7*n)
  have hm : t∈Thresholds n := by
    intro x hx; exact guaranteed hw x n (ht ▸ Nat.monotone_primeCounting hx)
  have ne : (Thresholds n).Nonempty := ⟨t,hm⟩
  exact ⟨sInf (Thresholds n), ⟨Nat.sInf_mem ne,fun _ hy => Nat.sInf_le hy⟩,
    (Nat.monotone_primeCounting (Nat.sInf_le hm)).trans_eq ht⟩
end
end NoeDyadic

open Finset Nat Real OMA.S_oeis_a192820
namespace NoeDyadic
noncomputable section

def LowCount := ∀ y : ℕ, 1048576 ≤ y → (464/1000:ℝ)*y ≤ (halfCount y:ℝ)*Real.log y
def HighCount := ∀ y : ℕ, 1048576 ≤ y → (halfCount y:ℝ)*Real.log ((y:ℝ)/2) ≤ (533/1000:ℝ)*y
def HighHalf := ∀ x : ℕ, 2097152 ≤ x →
  (halfCount (x/2):ℝ)*Real.log ((x:ℝ)/4) ≤ (533/1000:ℝ)*((x:ℝ)/2)
def PiBase := ∀ x : ℕ, 1048576 ≤ x → x < 2097152 → x.primeCounting*(21*694) ≤ 1180*x

theorem log_ratio {x y : ℝ} (hx : 0 < x) (hxy : x ≤ y) (logx : 1 ≤ Real.log x) :
    x*Real.log y ≤ y*Real.log x := by
  have hy : 0 < y := hx.trans_le hxy
  have h := Real.log_le_sub_one_of_pos (div_pos hy hx)
  rw [Real.log_div hy.ne' hx.ne'] at h
  have z := mul_le_mul_of_nonneg_right h hx.le
  simp only [sub_mul,div_mul_cancel₀ _ hx.ne',one_mul] at z
  nlinarith only [z,mul_nonneg (sub_nonneg.mpr hxy) (sub_nonneg.mpr logx)]

theorem move_upper {a C x y : ℝ} (hx : 0 < x) (hxy : x≤ y) (hl : 1≤ Real.log x)
    (ha : 0≤ a) (h : a*Real.log x ≤ C*x) : a*Real.log y ≤ C*y := by
  have hy := hx.trans_le hxy
  have h1 := mul_le_mul_of_nonneg_left (log_ratio hx hxy hl) ha
  have h2 := mul_le_mul_of_nonneg_left h hy.le
  apply (le_of_mul_le_mul_left (a:=x) _ hx)
  nlinarith only [h1,h2]

theorem move_lower {a C x y : ℝ} (hx : 0 < x) (hxy : x≤ y) (hl : 1≤ Real.log x)
    (ha : 0≤ a) (h : C*y ≤ a*Real.log y) : C*x ≤ a*Real.log x := by
  have hy := hx.trans_le hxy
  have h1 := mul_le_mul_of_nonneg_left (log_ratio hx hxy hl) ha
  have h2 := mul_le_mul_of_nonneg_left h hx.le
  apply (le_of_mul_le_mul_left (a:=y) _ hy)
  nlinarith only [h1,h2]

theorem big_log {x : ℝ} (hx : 1048576≤ x) (l2 : (69/100:ℝ)≤ Real.log 2) : 1≤ Real.log x := by
  have h := Real.log_le_log (show (0:ℝ)<(2:ℝ)^20 by positivity)
    (show (2:ℝ)^20≤ x by norm_num; exact hx)
  rw [Real.log_pow] at h; norm_num at h; linarith

theorem pi_upper (hb : PiBase) (high : HighCount)
    (l2 : (69/100:ℝ)≤ Real.log 2) (u2 : Real.log 2 ≤ 694/1000) :
    ∀ x : ℕ, 1048576 ≤ x → (x.primeCounting:ℝ)*Real.log x ≤ (118/100:ℝ)*x := by
  intro x; induction x using Nat.strong_induction_on with
  | h x ih =>
    intro hx
    by_cases small : x < 2097152
    · have h := hb x hx small
      have h' : (x.primeCounting:ℝ)*(21*694) ≤ 1180*x := by exact_mod_cast h
      have upper := Real.log_le_log (show (0:ℝ) < x by exact_mod_cast (show 0 < x by omega))
        (show (x:ℝ)≤(2:ℝ)^21 by norm_num; exact_mod_cast (show x≤2097152 by omega))
      rw [Real.log_pow] at upper; norm_num at upper
      have mul := mul_le_mul_of_nonneg_left (by linarith only [upper,u2] :
        Real.log (x:ℝ) ≤ 21*(694/1000:ℝ)) (Nat.cast_nonneg (α:=ℝ) x.primeCounting)
      linarith
    · let k := x/2
      have hk : 1048576 ≤ k := by dsimp [k]; omega
      have hpos : (0:ℝ) < k := by exact_mod_cast (show 0 < k by omega)
      have half : (k:ℝ)≤(x:ℝ)/2 := by
        have h : 2*k ≤ x := by dsimp [k]; omega
        have h' : (2:ℝ)*k ≤ x := by exact_mod_cast h
        linarith
      have ihk := ih k (by dsimp [k]; omega) hk
      have p := move_upper (a:=(k.primeCounting:ℝ)) hpos half
        (big_log (by exact_mod_cast hk) l2) (Nat.cast_nonneg _) ihk
      have d := high x hx
      have e : (x.primeCounting:ℝ) = (halfCount x:ℝ)+(k.primeCounting:ℝ) := by
        exact_mod_cast (Nat.sub_add_cancel (Nat.monotone_primeCounting (Nat.div_le_self x 2))).symm
      have lg := Real.log_le_log (show (0:ℝ)<(2:ℝ)^21 by positivity)
        (show (2:ℝ)^21≤ x by norm_num; exact_mod_cast (show 2097152≤ x by omega))
      rw [Real.log_pow] at lg; norm_num at lg
      have hd : (20/21:ℝ)*Real.log x ≤ Real.log ((x:ℝ)/2) := by
        rw [Real.log_div (by positivity) (by norm_num)]; linarith
      have multip := mul_le_mul_of_nonneg_left hd (Nat.cast_nonneg (α:=ℝ) x.primeCounting)
      have add : (x.primeCounting:ℝ)*Real.log ((x:ℝ)/2) ≤ (533/1000:ℝ)*x+(118/100:ℝ)*((x:ℝ)/2) := by
        rw [e,add_mul]; exact add_le_add d p
      linarith only [multip,add,Nat.cast_nonneg (α:=ℝ) x]

theorem large_windows (low : LowCount) (high : HighHalf)
    (pc : ∀ x : ℕ, 1048576 ≤ x → (x.primeCounting:ℝ)*Real.log x ≤ (118/100:ℝ)*x)
    (l2 : (69/100:ℝ)≤ Real.log 2) {x : ℕ} (hx : 4194304≤ x) :
    ∃ z : ℕ, x/2 ≤ z ∧ ∀ y : ℕ, x≤ y → halfCount z+x.primeCounting/7≤ halfCount y := by
  refine ⟨x/2,le_rfl,?_⟩; intro y hy
  have h1 := low y (by omega)
  have h2 := high x (by omega)
  have hpc := pc x (by omega)
  have hxR : (0:ℝ) < x := by exact_mod_cast (show 0 < x by omega)
  have hlog := big_log (x:=(x:ℝ)) (by exact_mod_cast (show 1048576≤ x by omega)) l2
  have supply := move_lower hxR (show (x:ℝ)≤ y by exact_mod_cast hy) hlog
    (Nat.cast_nonneg (α:=ℝ) (halfCount y)) h1
  have lg := Real.log_le_log (show (0:ℝ)<(2:ℝ)^22 by positivity)
    (show (2:ℝ)^22≤ x by norm_num; exact_mod_cast hx)
  rw [Real.log_pow] at lg; norm_num at lg
  have hl : (20/22:ℝ)*Real.log x ≤ Real.log ((x:ℝ)/4) := by
    rw [Real.log_div hxR.ne' (by norm_num),show (4:ℝ)=2^2 by norm_num,Real.log_pow]
    norm_num; linarith
  have m := mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg (α:=ℝ) (halfCount (x/2)))
  have r : ((7:ℝ)*(halfCount (x/2)) + x.primeCounting)*Real.log x ≤
      (7:ℝ)*halfCount y*Real.log x := by
    linarith only [hpc,h2,m,supply,Nat.cast_nonneg (α:=ℝ) x]
  have rr := le_of_mul_le_mul_right r (by linarith : 0 < Real.log x)
  have n : 7*halfCount (x/2)+x.primeCounting ≤ 7*halfCount y := by exact_mod_cast rr
  omega

theorem tail_supply (low : LowCount) (l2 : (69/100:ℝ) ≤ Real.log 2)
    (u2 : Real.log 2 ≤ 694/1000) {y : ℕ} (hy : 4194304 ≤ y) : 127466 ≤ halfCount y := by
  have A := low y (by omega)
  have B := move_lower (x:=(4194304:ℝ)) (by norm_num) (by exact_mod_cast hy)
    (big_log (by norm_num) l2) (Nat.cast_nonneg (α:=ℝ) (halfCount y)) A
  rw [show (4194304:ℝ)=2^22 by norm_num,Real.log_pow] at B; norm_num at B
  by_contra! h
  have hn : (halfCount y:ℝ) ≤ 127465 := by exact_mod_cast (show halfCount y≤127465 by omega)
  have ub := mul_le_mul_of_nonneg_left u2 (Nat.cast_nonneg (α:=ℝ) (halfCount y))
  linarith
end
end NoeDyadic

namespace NoeDyadic.FiniteCheck
structure Px where
  x : ℕ
  p : ℕ
  deriving DecidableEq

def Px.sound (r : Px) := r.p = r.x.primeCounting
end NoeDyadic.FiniteCheck

open Nat
namespace NoeDyadic.FiniteCheck

def wheel : ℕ := 19715709508360953114374661372140832573527668916105872794926333060297871449651734582409991668843441820266278378118728485148168052527337670919674223469012969178672977227072795398306263493830356381829963553984977106476223553289236874490965490814683907479774989742598973059492724655933525009014366770606113797909787756429946279379148422779873023509692425578789431844457340362331184484513003069790241825471100067435615791316203952602424495432459080705440658240652502007397553198195118594362221080000427604407098288753451636312836956904634164235592657407712347190431248214702715894315629036857892557110457128346323257946583100638693178044822811318079790804932655795200315297303921003642387711141261860563345607520337980150595956420269786329953669494070024182468864254588770792312987994835613679486548183532710482875782243678422568782859055176331229157823021755575280190
private def factors : List ℕ := [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251,257,263,269,271,277,281,283,293,307,311,313,317,331,337,347,349,353,359,367,373,379,383,389,397,401,409,419,421,431,433,439,443,449,457,461,463,467,479,487,491,499,503,509,521,523,541,547,557,563,569,571,577,587,593,599,601,607,613,617,619,631,641,643,647,653,659,661,673,677,683,691,701,709,719,727,733,739,743,751,757,761,769,773,787,797,809,811,821,823,827,829,839,853,857,859,863,877,881,883,887,907,911,919,929,937,941,947,953,967,971,977,983,991,997,1009,1013,1019,1021,1031,1033,1039,1049,1051,1061,1063,1069,1087,1091,1093,1097,1103,1109,1117,1123,1129,1151,1153,1163,1171,1181,1187,1193,1201,1213,1217,1223,1229,1231,1237,1249,1259,1277,1279,1283,1289,1291,1297,1301,1303,1307,1319,1321,1327,1361,1367,1373,1381,1399,1409,1423,1427,1429,1433,1439,1447,1451,1453,1459,1471,1481,1483,1487,1489,1493,1499,1511,1523,1531,1543,1549,1553,1559,1567,1571,1579,1583,1597,1601,1607,1609,1613,1619,1621,1627,1637,1657,1663,1667,1669,1693,1697,1699,1709,1721,1723,1733,1741,1747,1753,1759,1777,1783,1787,1789,1801,1811,1823,1831,1847,1861,1867,1871,1873,1877,1879,1889,1901,1907,1913,1931,1933,1949,1951,1973,1979,1987,1993,1997,1999,2003,2011,2017,2027,2029,2039]
set_option maxRecDepth 8192 in
private theorem wheel_factors : wheel = factors.prod := by decide +kernel
private theorem factors_valid : factors.all (fun n => decide (0 < n ∧ n≤2048)) := by decide +kernel
private theorem bounded_prime_factor {p : ℕ} (hp : p.Prime) (l : List ℕ)
    (all : ∀ n ∈ l, 0 < n ∧ n≤2048) (hd : p∣l.prod) : p≤2048 := by
  induction l with
  | nil => simp at hd; exact (hp.ne_one hd).elim
  | cons n rest ih =>
    rw [List.prod_cons] at hd
    rcases hp.dvd_mul.mp hd with hn|ht
    · obtain ⟨hl,hu⟩ := all n (by simp); exact (Nat.le_of_dvd hl hn).trans hu
    · exact ih (fun q hq => all q (by simp [hq])) ht
private def covers (p : ℕ) := decide (p ≤ 1 ∨ 1 < p.gcd wheel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem small_factors : rows covers 0 2049 := by decide +kernel

theorem divides_wheel {p : ℕ} (h : p.Prime) : p ∣ wheel ↔ p ≤ 2048 := by
  constructor
  · intro hd; rw [wheel_factors] at hd
    exact bounded_prime_factor h factors (fun n hn => of_decide_eq_true (List.all_eq_true.mp factors_valid n hn)) hd
  · intro hp
    have H := of_decide_eq_true (show covers p from rows_sound small_factors (Nat.zero_le p) (by omega))
    change p ≤ 1 ∨ 1 < p.gcd wheel at H
    rcases H with small|large
    · exact (h.one_lt.not_ge small).elim
    by_contra hn
    have cop := h.coprime_iff_not_dvd.mpr hn
    rw [cop.gcd_eq_one] at large; omega

private theorem wheel_small : 9699690 ∣ wheel := by decide +kernel

def test (n : ℕ) : Bool :=
  if n≤2048 then decide n.Prime else decide (Nat.gcd n 9699690=1) && decide (Nat.gcd n wheel=1)

theorem test_spec {n : ℕ} (h : n≤4194304) : test n ↔ n.Prime := by
  by_cases hn : n≤2048
  · simp [test,hn]
  simp only [test,if_neg hn,Bool.and_eq_true_iff,decide_eq_true_eq]
  have redundant : n.gcd 9699690=1 ∧ n.gcd wheel=1 ↔ n.gcd wheel=1 :=
    ⟨And.right, fun h => ⟨(show n.Coprime wheel from h).coprime_dvd_right wheel_small,h⟩⟩
  rw [redundant]
  change n.Coprime wheel ↔ n.Prime
  constructor
  · intro hc
    by_contra hp
    have hl := Nat.minFac_sq_le_self (show 0 < n by omega) hp
    have hprime := Nat.minFac_prime (show n≠1 by omega)
    have hb : n.minFac≤2048 := by by_contra! hh; nlinarith only [hl,h,sq_nonneg (n.minFac-2049:ℤ),hh]
    have hd := Nat.dvd_gcd (Nat.minFac_dvd n) ((divides_wheel hprime).2 hb)
    rw [hc.gcd_eq_one] at hd
    exact hprime.ne_one (Nat.dvd_one.mp hd)
  · intro hp; exact hp.coprime_iff_not_dvd.mpr (fun hd => hn ((divides_wheel hp).1 hd))

def countFrom (base : ℕ) : ℕ → ℕ → ℕ
  | 0, acc => acc
  | k+1, acc => countFrom base k (acc+(test (base+(k+1))).toNat)

theorem test_step {n : ℕ} (h : n+1 ≤ 4194304) :
    (n+1).primeCounting = n.primeCounting + (test (n+1)).toNat := by
  change Nat.count Nat.Prime (n+1+1) = Nat.count Nat.Prime (n+1) + _
  rw [Nat.count_succ]
  cases e : test (n+1)
  · have hn : ¬ (n+1).Prime := by intro hp; have hh := (test_spec h).2 hp; simp [e] at hh
    simp [hn]
  · have hp := (test_spec h).1 e
    simp [hp]

theorem countFrom_sound (base k acc : ℕ) (h : base+k ≤ 4194304) :
    countFrom base k acc + base.primeCounting = acc + (base+k).primeCounting := by
  induction k generalizing acc with
  | zero => simp [countFrom]
  | succ k ih =>
    rw [countFrom,ih _ (by omega),← Nat.add_assoc base k 1,test_step (by omega)]
    omega

def link (l h : Px) : Bool := decide (l.x ≤ h.x ∧ h.x ≤ 4194304 ∧
  countFrom l.x (h.x-l.x) l.p=h.p)

def chain (l : Px) : List Px → Bool
  | [] => true
  | r::rs => link l r && chain r rs

theorem link_sound {l h : Px} (hl : l.sound) (hm : link l h) : h.sound := by
  obtain ⟨le,cap,hp⟩ := of_decide_eq_true hm
  have he : l.x+(h.x-l.x)=h.x := by omega
  have z := countFrom_sound l.x (h.x-l.x) l.p (by omega)
  rw [hp,he,← hl] at z; exact Nat.add_left_cancel (by omega : l.p+h.p=l.p+h.x.primeCounting)

theorem chain_sound {l : Px} {rs : List Px} (hl : l.sound) (hc : chain l rs) :
    ∀ r ∈ rs, r.sound := by
  induction rs generalizing l with
  | nil => simp
  | cons h t ih =>
    obtain ⟨s,c⟩ := Bool.and_eq_true_iff.mp hc
    have hh := link_sound hl s
    intro r hr; rcases List.mem_cons.mp hr with e|ht
    · simpa [e] using hh
    · exact ih hh c r ht
end NoeDyadic.FiniteCheck

open Nat OMA.S_oeis_a192820
namespace NoeDyadic.FiniteCheck
structure Span where
  l : Px
  h : Px
  hh : Px
  z : Px
  zh : Px
  top : ℕ

def validSpan (tab : List Px) (start prior : ℕ) (s : Span) : Bool := decide (
  s.l ∈ tab ∧ s.h ∈ tab ∧ s.hh ∈ tab ∧ s.z ∈ tab ∧ s.zh ∈ tab ∧
  s.l.x = start ∧ s.l.x ≤ s.h.x ∧ s.hh.x = s.h.x/2 ∧ s.zh.x = s.z.x/2 ∧
  s.hh.x ≤ s.z.x ∧ prior ≤ s.top ∧
  s.z.p - s.zh.p + s.h.p/7 ≤ s.top ∧ s.top ≤ s.l.p-s.hh.p)

def validCover (tab : List Px) (start prior : ℕ) : List Span → Bool
  | [] => decide (4194304 ≤ start ∧ prior ≤ 127466)
  | s::rs => validSpan tab start prior s && validCover tab (s.h.x+1) s.top rs

theorem cover_sound {tab : List Px} (trusted : ∀ r ∈ tab, r.sound)
    (tail : ∀ y : ℕ, 4194304 ≤ y → 127466 ≤ halfCount y)
    {start prior : ℕ} {ss : List Span} (hc : validCover tab start prior ss) :
    (∀ y : ℕ, start ≤ y → prior ≤ halfCount y) ∧
    (∀ x : ℕ, start ≤ x → x < 4194304 → ∃ z : ℕ, x/2 ≤ z ∧ ∀ y : ℕ, x ≤ y →
       halfCount z + x.primeCounting/7 ≤ halfCount y) := by
  induction ss generalizing start prior with
  | nil =>
    obtain ⟨hl,hu⟩ := of_decide_eq_true hc
    exact ⟨fun y hy => hu.trans (tail y (hl.trans hy)),fun _ hx h => by omega⟩
  | cons s rs ih =>
    obtain ⟨v,rest⟩ := Bool.and_eq_true_iff.mp hc
    obtain ⟨ml,mh,mb,mz,mzh,sl,lh,hh,zh,hz,pr,need,supply⟩ := of_decide_eq_true v
    obtain ⟨later,future⟩ := ih rest
    have low (y : ℕ) (a : start ≤ y) (b : y ≤ s.h.x) : s.top ≤ halfCount y := by
      have l := Nat.monotone_primeCounting (show s.l.x ≤ y by omega)
      have u := Nat.monotone_primeCounting (Nat.div_le_div_right (c:=2) b)
      have l' := trusted _ ml; have b' := trusted _ mb
      change s.l.p = _ at l'; change s.hh.p = _ at b'
      unfold halfCount; rw [hh] at b'; omega
    have everywhere (y : ℕ) (a : start ≤ y) : s.top ≤ halfCount y := by
      by_cases b : y ≤ s.h.x
      · exact low y a b
      · exact later y (by omega)
    refine ⟨fun y hy => pr.trans (everywhere y hy),?_⟩
    intro x hx cap
    by_cases small : x ≤ s.h.x
    · have hxb := Nat.div_le_div_right (c:=2) small
      refine ⟨s.z.x,by omega,?_⟩
      intro y hy
      have h := everywhere y (hx.trans hy)
      have hpc := Nat.monotone_primeCounting small
      have a := trusted _ mz; have b := trusted _ mzh; have c := trusted _ mh
      change s.z.p = _ at a; change s.zh.p = _ at b; change s.h.p = _ at c
      rw [zh] at b; apply le_trans _ h; unfold halfCount
      rw [a,b,c] at need
      exact (Nat.add_le_add_left (Nat.div_le_div_right (c:=7) hpc) _).trans need
    · exact future x (by omega) cap

structure PiSpan where
  l : ℕ
  h : Px

def validPi (tab : List Px) (start : ℕ) : List PiSpan → Bool
  | [] => decide (2097152 ≤ start)
  | s::rs => decide (s.h∈tab ∧ s.l=start ∧ s.h.p*(21*694) ≤ 1180*s.l) &&
      validPi tab (s.h.x+1) rs

theorem piBase_sound {tab : List Px} (trusted : ∀ r ∈ tab, r.sound)
    {start : ℕ} {ss : List PiSpan} (hc : validPi tab start ss) {x : ℕ}
    (hl : start ≤ x) (hu : x < 2097152) : x.primeCounting*(21*694) ≤ 1180*x := by
  induction ss generalizing start with
  | nil => have := of_decide_eq_true hc; omega
  | cons s rs ih =>
    obtain ⟨step,rest⟩ := Bool.and_eq_true_iff.mp hc
    obtain ⟨mem,he,bound⟩ := of_decide_eq_true step
    by_cases small : x ≤ s.h.x
    · have hp := Nat.monotone_primeCounting small
      have a := trusted _ mem; change s.h.p = _ at a
      rw [a] at bound
      exact ((Nat.mul_le_mul_right (21*694) hp).trans bound).trans (Nat.mul_le_mul_left 1180 (he ▸ hl))
    · exact ih rest (by omega)
end NoeDyadic.FiniteCheck

namespace NoeDyadic.FiniteCheck

set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
theorem appendSound {a b : List Px} (ha : ∀ r ∈ a, r.sound) (hb : ∀ r ∈ b, r.sound) :
    ∀ r ∈ a++b, r.sound := by
  intro r h; rcases List.mem_append.mp h with l|u
  · exact ha r l
  · exact hb r u
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t0 : List Px := [⟨0,0⟩,⟨1,0⟩,⟨2,1⟩,⟨3,2⟩,⟨4,2⟩,⟨5,3⟩,⟨6,3⟩,⟨7,4⟩,⟨8,4⟩,⟨9,4⟩,⟨10,4⟩,⟨11,5⟩,⟨12,5⟩,⟨13,6⟩,⟨14,6⟩,⟨15,6⟩,⟨16,6⟩,⟨17,7⟩,⟨18,7⟩,⟨19,8⟩,⟨20,8⟩,⟨21,8⟩,⟨22,8⟩,⟨23,9⟩,⟨24,9⟩,⟨25,9⟩,⟨26,9⟩,⟨27,9⟩,⟨28,9⟩,⟨29,10⟩,⟨30,10⟩,⟨31,11⟩,⟨32,11⟩,⟨33,11⟩,⟨34,11⟩,⟨35,11⟩,⟨36,11⟩,⟨37,12⟩,⟨38,12⟩,⟨39,12⟩,⟨40,12⟩,⟨41,13⟩,⟨42,13⟩,⟨43,14⟩,⟨44,14⟩,⟨45,14⟩,⟨46,14⟩,⟨47,15⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert0 : chain ⟨0,0⟩ t0 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound0 : ∀ r ∈ t0, r.sound := chain_sound (by simp [Px.sound]) cert0
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last0 : (⟨47,15⟩ : Px).sound := sound0 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t1 : List Px := [⟨48,15⟩,⟨49,15⟩,⟨50,15⟩,⟨51,15⟩,⟨52,15⟩,⟨53,16⟩,⟨54,16⟩,⟨55,16⟩,⟨56,16⟩,⟨57,16⟩,⟨58,16⟩,⟨59,17⟩,⟨60,17⟩,⟨61,18⟩,⟨62,18⟩,⟨63,18⟩,⟨64,18⟩,⟨65,18⟩,⟨66,18⟩,⟨67,19⟩,⟨68,19⟩,⟨69,19⟩,⟨70,19⟩,⟨71,20⟩,⟨72,20⟩,⟨73,21⟩,⟨74,21⟩,⟨75,21⟩,⟨76,21⟩,⟨77,21⟩,⟨78,21⟩,⟨79,22⟩,⟨80,22⟩,⟨81,22⟩,⟨82,22⟩,⟨83,23⟩,⟨84,23⟩,⟨85,23⟩,⟨86,23⟩,⟨87,23⟩,⟨88,23⟩,⟨89,24⟩,⟨90,24⟩,⟨91,24⟩,⟨92,24⟩,⟨93,24⟩,⟨94,24⟩,⟨95,24⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert1 : chain ⟨47,15⟩ t1 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound1 : ∀ r ∈ t1, r.sound := chain_sound last0 cert1
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last1 : (⟨95,24⟩ : Px).sound := sound1 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t2 : List Px := [⟨96,24⟩,⟨97,25⟩,⟨98,25⟩,⟨99,25⟩,⟨100,25⟩,⟨101,26⟩,⟨102,26⟩,⟨103,27⟩,⟨104,27⟩,⟨105,27⟩,⟨106,27⟩,⟨107,28⟩,⟨108,28⟩,⟨109,29⟩,⟨110,29⟩,⟨111,29⟩,⟨112,29⟩,⟨113,30⟩,⟨114,30⟩,⟨115,30⟩,⟨116,30⟩,⟨117,30⟩,⟨118,30⟩,⟨119,30⟩,⟨120,30⟩,⟨121,30⟩,⟨122,30⟩,⟨123,30⟩,⟨124,30⟩,⟨125,30⟩,⟨126,30⟩,⟨127,31⟩,⟨128,31⟩,⟨129,31⟩,⟨131,32⟩,⟨132,32⟩,⟨133,32⟩,⟨134,32⟩,⟨135,32⟩,⟨137,33⟩,⟨138,33⟩,⟨140,34⟩,⟨141,34⟩,⟨143,34⟩,⟨144,34⟩,⟨145,34⟩,⟨146,34⟩,⟨147,34⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert2 : chain ⟨95,24⟩ t2 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound2 : ∀ r ∈ t2, r.sound := chain_sound last1 cert2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last2 : (⟨147,34⟩ : Px).sound := sound2 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t3 : List Px := [⟨148,34⟩,⟨149,35⟩,⟨151,36⟩,⟨152,36⟩,⟨154,36⟩,⟨155,36⟩,⟨157,37⟩,⟨158,37⟩,⟨159,37⟩,⟨160,37⟩,⟨161,37⟩,⟨162,37⟩,⟨163,38⟩,⟨164,38⟩,⟨165,38⟩,⟨166,38⟩,⟨167,39⟩,⟨168,39⟩,⟨169,39⟩,⟨170,39⟩,⟨172,39⟩,⟨173,40⟩,⟨174,40⟩,⟨176,40⟩,⟨177,40⟩,⟨178,40⟩,⟨179,41⟩,⟨180,41⟩,⟨181,42⟩,⟨182,42⟩,⟨184,42⟩,⟨185,42⟩,⟨187,42⟩,⟨188,42⟩,⟨189,42⟩,⟨191,43⟩,⟨192,43⟩,⟨193,44⟩,⟨196,44⟩,⟨197,45⟩,⟨200,46⟩,⟨201,46⟩,⟨205,46⟩,⟨206,46⟩,⟨210,46⟩,⟨211,47⟩,⟨215,47⟩,⟨216,47⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert3 : chain ⟨147,34⟩ t3 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound3 : ∀ r ∈ t3, r.sound := chain_sound last2 cert3
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last3 : (⟨216,47⟩ : Px).sound := sound3 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t4 : List Px := [⟨218,47⟩,⟨220,47⟩,⟨221,47⟩,⟨223,48⟩,⟨225,48⟩,⟨226,48⟩,⟨227,49⟩,⟨231,50⟩,⟨232,50⟩,⟨233,51⟩,⟨236,51⟩,⟨237,51⟩,⟨239,52⟩,⟨241,53⟩,⟨242,53⟩,⟨244,53⟩,⟨247,53⟩,⟨248,53⟩,⟨251,54⟩,⟨253,54⟩,⟨254,54⟩,⟨257,55⟩,⟨259,55⟩,⟨260,55⟩,⟨262,55⟩,⟨265,56⟩,⟨266,56⟩,⟨267,56⟩,⟨269,57⟩,⟨271,58⟩,⟨272,58⟩,⟨273,58⟩,⟨274,58⟩,⟨277,59⟩,⟨278,59⟩,⟨280,59⟩,⟨283,61⟩,⟨284,61⟩,⟨287,61⟩,⟨290,61⟩,⟨291,61⟩,⟨293,62⟩,⟨294,62⟩,⟨296,62⟩,⟨297,62⟩,⟨298,62⟩,⟨301,62⟩,⟨302,62⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert4 : chain ⟨216,47⟩ t4 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound4 : ∀ r ∈ t4, r.sound := chain_sound last3 cert4
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last4 : (⟨302,62⟩ : Px).sound := sound4 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t5 : List Px := [⟨303,62⟩,⟨304,62⟩,⟨305,62⟩,⟨308,63⟩,⟨311,64⟩,⟨312,64⟩,⟨316,65⟩,⟨318,66⟩,⟨319,66⟩,⟨323,66⟩,⟨325,66⟩,⟨326,66⟩,⟨331,67⟩,⟨333,67⟩,⟨334,67⟩,⟨339,68⟩,⟨341,68⟩,⟨342,68⟩,⟨346,68⟩,⟨348,69⟩,⟨349,70⟩,⟨350,70⟩,⟨351,70⟩,⟨356,71⟩,⟨357,71⟩,⟨358,71⟩,⟨360,72⟩,⟨365,72⟩,⟨366,72⟩,⟨369,73⟩,⟨374,74⟩,⟨375,74⟩,⟨378,74⟩,⟨383,76⟩,⟨384,76⟩,⟨386,76⟩,⟨387,76⟩,⟨392,77⟩,⟨393,77⟩,⟨394,77⟩,⟨396,77⟩,⟨401,79⟩,⟨402,79⟩,⟨406,79⟩,⟨411,80⟩,⟨412,80⟩,⟨416,80⟩,⟨421,82⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert5 : chain ⟨302,62⟩ t5 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound5 : ∀ r ∈ t5, r.sound := chain_sound last4 cert5
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last5 : (⟨421,82⟩ : Px).sound := sound5 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t6 : List Px := [⟨422,82⟩,⟨426,82⟩,⟨431,83⟩,⟨432,83⟩,⟨437,84⟩,⟨441,85⟩,⟨442,85⟩,⟨443,86⟩,⟨446,86⟩,⟨448,86⟩,⟨452,87⟩,⟨453,87⟩,⟨454,87⟩,⟨459,88⟩,⟨463,90⟩,⟨464,90⟩,⟨465,90⟩,⟨466,90⟩,⟨470,91⟩,⟨474,91⟩,⟨475,91⟩,⟨476,91⟩,⟨478,91⟩,⟨482,92⟩,⟨485,92⟩,⟨486,92⟩,⟨488,93⟩,⟨494,94⟩,⟨497,94⟩,⟨498,94⟩,⟨500,95⟩,⟨502,95⟩,⟨506,96⟩,⟨509,97⟩,⟨510,97⟩,⟨512,97⟩,⟨514,97⟩,⟨518,97⟩,⟨521,98⟩,⟨522,98⟩,⟨525,99⟩,⟨531,99⟩,⟨534,99⟩,⟨535,99⟩,⟨538,99⟩,⟨544,100⟩,⟨547,101⟩,⟨548,101⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert6 : chain ⟨421,82⟩ t6 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound6 : ∀ r ∈ t6, r.sound := chain_sound last5 cert6
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last6 : (⟨548,101⟩ : Px).sound := sound6 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t7 : List Px := [⟨551,101⟩,⟨554,101⟩,⟨558,102⟩,⟨560,102⟩,⟨561,102⟩,⟨564,103⟩,⟨566,103⟩,⟨572,105⟩,⟨574,105⟩,⟨575,105⟩,⟨578,106⟩,⟨586,106⟩,⟨588,107⟩,⟨589,107⟩,⟨592,107⟩,⟨600,109⟩,⟨602,110⟩,⟨603,110⟩,⟨607,111⟩,⟨615,112⟩,⟨617,113⟩,⟨618,113⟩,⟨622,114⟩,⟨631,115⟩,⟨632,115⟩,⟨633,115⟩,⟨637,115⟩,⟨646,117⟩,⟨647,118⟩,⟨648,118⟩,⟨653,119⟩,⟨662,121⟩,⟨663,121⟩,⟨664,121⟩,⟨669,121⟩,⟨679,123⟩,⟨680,123⟩,⟨685,124⟩,⟨696,125⟩,⟨697,125⟩,⟨702,126⟩,⟨713,127⟩,⟨714,127⟩,⟨720,128⟩,⟨730,129⟩,⟨731,129⟩,⟨738,130⟩,⟨748,132⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert7 : chain ⟨548,101⟩ t7 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound7 : ∀ r ∈ t7, r.sound := chain_sound last6 cert7
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last7 : (⟨748,132⟩ : Px).sound := sound7 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t8 : List Px := [⟨749,132⟩,⟨756,133⟩,⟨766,135⟩,⟨767,135⟩,⟨774,137⟩,⟨785,137⟩,⟨786,137⟩,⟨793,138⟩,⟨804,139⟩,⟨805,139⟩,⟨806,139⟩,⟨813,141⟩,⟨824,143⟩,⟨825,143⟩,⟨826,143⟩,⟨833,145⟩,⟨844,146⟩,⟨845,146⟩,⟨846,146⟩,⟨853,147⟩,⟨865,150⟩,⟨866,150⟩,⟨867,150⟩,⟨874,150⟩,⟨886,153⟩,⟨887,154⟩,⟨889,154⟩,⟨896,154⟩,⟨908,155⟩,⟨909,155⟩,⟨911,156⟩,⟨918,156⟩,⟨930,158⟩,⟨931,158⟩,⟨934,158⟩,⟨940,159⟩,⟨953,162⟩,⟨954,162⟩,⟨957,162⟩,⟨964,162⟩,⟨976,164⟩,⟨977,165⟩,⟨981,165⟩,⟨988,166⟩,⟨1000,168⟩,⟨1001,168⟩,⟨1005,168⟩,⟨1012,169⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert8 : chain ⟨748,132⟩ t8 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound8 : ∀ r ∈ t8, r.sound := chain_sound last7 cert8
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last8 : (⟨1012,169⟩ : Px).sound := sound8 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t9 : List Px := [⟨1025,172⟩,⟨1026,172⟩,⟨1030,172⟩,⟨1037,174⟩,⟨1050,176⟩,⟨1051,177⟩,⟨1056,177⟩,⟨1063,179⟩,⟨1076,180⟩,⟨1077,180⟩,⟨1082,180⟩,⟨1089,181⟩,⟨1102,184⟩,⟨1103,185⟩,⟨1109,186⟩,⟨1116,186⟩,⟨1129,189⟩,⟨1130,189⟩,⟨1137,189⟩,⟨1144,189⟩,⟨1157,191⟩,⟨1158,191⟩,⟨1165,192⟩,⟨1172,193⟩,⟨1185,194⟩,⟨1186,194⟩,⟨1194,196⟩,⟨1201,197⟩,⟨1214,198⟩,⟨1215,198⟩,⟨1224,200⟩,⟨1231,202⟩,⟨1244,203⟩,⟨1245,203⟩,⟨1254,204⟩,⟨1262,205⟩,⟨1275,205⟩,⟨1276,205⟩,⟨1285,208⟩,⟨1293,210⟩,⟨1306,213⟩,⟨1307,214⟩,⟨1317,214⟩,⟨1325,216⟩,⟨1338,217⟩,⟨1339,217⟩,⟨1350,217⟩,⟨1358,217⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert9 : chain ⟨1012,169⟩ t9 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound9 : ∀ r ∈ t9, r.sound := chain_sound last8 cert9
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last9 : (⟨1358,217⟩ : Px).sound := sound9 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t10 : List Px := [⟨1371,219⟩,⟨1372,219⟩,⟨1384,221⟩,⟨1392,221⟩,⟨1405,222⟩,⟨1406,222⟩,⟨1418,223⟩,⟨1426,224⟩,⟨1440,228⟩,⟨1441,228⟩,⟨1454,231⟩,⟨1462,232⟩,⟨1476,233⟩,⟨1477,233⟩,⟨1490,237⟩,⟨1498,238⟩,⟨1512,240⟩,⟨1513,240⟩,⟨1527,241⟩,⟨1535,242⟩,⟨1549,244⟩,⟨1550,244⟩,⟨1565,246⟩,⟨1573,248⟩,⟨1587,250⟩,⟨1588,250⟩,⟨1604,252⟩,⟨1612,254⟩,⟨1626,257⟩,⟨1627,258⟩,⟨1644,259⟩,⟨1652,259⟩,⟨1666,261⟩,⟨1667,262⟩,⟨1685,263⟩,⟨1693,264⟩,⟨1707,266⟩,⟨1708,266⟩,⟨1727,269⟩,⟨1735,270⟩,⟨1749,272⟩,⟨1750,272⟩,⟨1770,274⟩,⟨1778,275⟩,⟨1792,278⟩,⟨1793,278⟩,⟨1814,280⟩,⟨1822,280⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert10 : chain ⟨1358,217⟩ t10 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound10 : ∀ r ∈ t10, r.sound := chain_sound last9 cert10
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last10 : (⟨1822,280⟩ : Px).sound := sound10 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t11 : List Px := [⟨1836,282⟩,⟨1837,282⟩,⟨1860,283⟩,⟨1868,285⟩,⟨1881,289⟩,⟨1882,289⟩,⟨1906,291⟩,⟨1914,293⟩,⟨1928,293⟩,⟨1929,293⟩,⟨1954,297⟩,⟨1962,297⟩,⟨1976,298⟩,⟨1977,298⟩,⟨2002,303⟩,⟨2011,305⟩,⟨2025,306⟩,⟨2026,306⟩,⟨2048,309⟩,⟨2052,309⟩,⟨2061,310⟩,⟨2075,312⟩,⟨2076,312⟩,⟨2104,317⟩,⟨2112,318⟩,⟨2126,319⟩,⟨2127,319⟩,⟨2156,325⟩,⟨2165,326⟩,⟨2179,327⟩,⟨2180,327⟩,⟨2210,329⟩,⟨2219,330⟩,⟨2233,331⟩,⟨2234,331⟩,⟨2265,335⟩,⟨2274,338⟩,⟨2288,340⟩,⟨2289,340⟩,⟨2322,344⟩,⟨2330,344⟩,⟨2345,347⟩,⟨2346,347⟩,⟨2380,352⟩,⟨2388,354⟩,⟨2403,357⟩,⟨2404,357⟩,⟨2439,361⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert11 : chain ⟨1822,280⟩ t11 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound11 : ∀ r ∈ t11, r.sound := chain_sound last10 cert11
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last11 : (⟨2439,361⟩ : Px).sound := sound11 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t12 : List Px := [⟨2448,363⟩,⟨2463,364⟩,⟨2464,364⟩,⟨2500,367⟩,⟨2509,368⟩,⟨2524,369⟩,⟨2525,369⟩,⟨2562,375⟩,⟨2571,375⟩,⟨2587,376⟩,⟨2588,376⟩,⟨2626,381⟩,⟨2635,382⟩,⟨2651,383⟩,⟨2652,383⟩,⟨2692,391⟩,⟨2701,393⟩,⟨2717,396⟩,⟨2718,396⟩,⟨2759,402⟩,⟨2768,403⟩,⟨2784,404⟩,⟨2785,404⟩,⟨2828,410⟩,⟨2837,412⟩,⟨2853,414⟩,⟨2854,414⟩,⟨2898,419⟩,⟨2908,420⟩,⟨2924,422⟩,⟨2925,422⟩,⟨2971,429⟩,⟨2980,429⟩,⟨2997,429⟩,⟨2998,429⟩,⟨3045,436⟩,⟨3055,437⟩,⟨3071,439⟩,⟨3072,439⟩,⟨3121,445⟩,⟨3131,445⟩,⟨3147,446⟩,⟨3148,446⟩,⟨3199,452⟩,⟨3209,454⟩,⟨3225,456⟩,⟨3226,456⟩,⟨3279,462⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert12 : chain ⟨2439,361⟩ t12 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound12 : ∀ r ∈ t12, r.sound := chain_sound last11 cert12
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last12 : (⟨3279,462⟩ : Px).sound := sound12 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t13 : List Px := [⟨3289,462⟩,⟨3305,464⟩,⟨3306,464⟩,⟨3360,473⟩,⟨3371,475⟩,⟨3387,476⟩,⟨3388,476⟩,⟨3444,481⟩,⟨3455,482⟩,⟨3471,487⟩,⟨3472,487⟩,⟨3530,493⟩,⟨3541,496⟩,⟨3557,498⟩,⟨3558,498⟩,⟨3619,506⟩,⟨3629,507⟩,⟨3645,510⟩,⟨3646,510⟩,⟨3709,518⟩,⟨3720,519⟩,⟨3736,521⟩,⟨3737,521⟩,⟨3801,528⟩,⟨3813,529⟩,⟨3829,531⟩,⟨3830,531⟩,⟨3896,539⟩,⟨3908,540⟩,⟨3924,544⟩,⟨3925,544⟩,⟨3994,550⟩,⟨4005,552⟩,⟨4022,556⟩,⟨4023,556⟩,⟨4093,564⟩,⟨4096,564⟩,⟨4105,565⟩,⟨4122,566⟩,⟨4123,566⟩,⟨4196,574⟩,⟨4208,575⟩,⟨4225,578⟩,⟨4226,578⟩,⟨4300,590⟩,⟨4313,590⟩,⟨4330,591⟩,⟨4331,591⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert13 : chain ⟨3279,462⟩ t13 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound13 : ∀ r ∈ t13, r.sound := chain_sound last12 cert13
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last13 : (⟨4331,591⟩ : Px).sound := sound13 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t14 : List Px := [⟨4408,599⟩,⟨4420,600⟩,⟨4438,602⟩,⟨4439,602⟩,⟨4518,613⟩,⟨4531,615⟩,⟨4548,616⟩,⟨4549,617⟩,⟨4631,624⟩,⟨4644,627⟩,⟨4661,630⟩,⟨4662,630⟩,⟨4746,639⟩,⟨4760,641⟩,⟨4777,641⟩,⟨4778,641⟩,⟨4865,651⟩,⟨4879,653⟩,⟨4896,654⟩,⟨4897,654⟩,⟨4986,666⟩,⟨5000,669⟩,⟨5018,672⟩,⟨5019,672⟩,⟨5111,683⟩,⟨5125,685⟩,⟨5143,685⟩,⟨5144,685⟩,⟨5239,697⟩,⟨5253,697⟩,⟨5271,698⟩,⟨5272,698⟩,⟨5369,708⟩,⟨5384,709⟩,⟨5402,712⟩,⟨5403,712⟩,⟨5504,727⟩,⟨5519,729⟩,⟨5537,732⟩,⟨5538,732⟩,⟨5641,741⟩,⟨5656,744⟩,⟨5675,747⟩,⟨5676,747⟩,⟨5782,758⟩,⟨5797,760⟩,⟨5816,763⟩,⟨5817,763⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert14 : chain ⟨4331,591⟩ t14 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound14 : ∀ r ∈ t14, r.sound := chain_sound last13 cert14
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last14 : (⟨5817,763⟩ : Px).sound := sound14 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t15 : List Px := [⟨5927,779⟩,⟨5942,780⟩,⟨5961,781⟩,⟨5962,781⟩,⟨6075,792⟩,⟨6090,794⟩,⟨6110,796⟩,⟨6111,796⟩,⟨6144,801⟩,⟨6226,810⟩,⟨6242,811⟩,⟨6262,813⟩,⟨6263,814⟩,⟨6382,832⟩,⟨6398,834⟩,⟨6418,834⟩,⟨6419,834⟩,⟨6541,844⟩,⟨6558,847⟩,⟨6578,851⟩,⟨6579,851⟩,⟨6705,865⟩,⟨6721,867⟩,⟨6742,869⟩,⟨6743,869⟩,⟨6872,885⟩,⟨6889,886⟩,⟨6910,888⟩,⟨6911,889⟩,⟨7044,906⟩,⟨7061,907⟩,⟨7082,909⟩,⟨7083,909⟩,⟨7220,923⟩,⟨7238,925⟩,⟨7259,928⟩,⟨7260,928⟩,⟨7401,939⟩,⟨7418,941⟩,⟨7440,942⟩,⟨7441,942⟩,⟨7586,963⟩,⟨7603,966⟩,⟨7626,968⟩,⟨7627,968⟩,⟨7775,985⟩,⟨7793,987⟩,⟨7816,987⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert15 : chain ⟨5817,763⟩ t15 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound15 : ∀ r ∈ t15, r.sound := chain_sound last14 cert15
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last15 : (⟨7816,987⟩ : Px).sound := sound15 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t16 : List Px := [⟨7817,988⟩,⟨7969,1006⟩,⟨7988,1006⟩,⟨8011,1009⟩,⟨8012,1009⟩,⟨8169,1025⟩,⟨8187,1027⟩,⟨8192,1028⟩,⟨8211,1029⟩,⟨8212,1029⟩,⟨8373,1048⟩,⟨8392,1051⟩,⟨8416,1051⟩,⟨8417,1051⟩,⟨8582,1069⟩,⟨8601,1071⟩,⟨8626,1073⟩,⟨8627,1074⟩,⟨8796,1095⟩,⟨8816,1097⟩,⟨8841,1102⟩,⟨8842,1102⟩,⟨9016,1121⟩,⟨9036,1122⟩,⟨9062,1126⟩,⟨9063,1126⟩,⟨9241,1146⟩,⟨9262,1147⟩,⟨9288,1150⟩,⟨9289,1150⟩,⟨9472,1173⟩,⟨9493,1176⟩,⟨9520,1178⟩,⟨9521,1179⟩,⟨9709,1197⟩,⟨9730,1199⟩,⟨9758,1203⟩,⟨9759,1203⟩,⟨9952,1227⟩,⟨9973,1229⟩,⟨10001,1229⟩,⟨10002,1229⟩,⟨10200,1252⟩,⟨10222,1253⟩,⟨10240,1254⟩,⟨10251,1256⟩,⟨10252,1256⟩,⟨10455,1278⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert16 : chain ⟨7816,987⟩ t16 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound16 : ∀ r ∈ t16, r.sound := chain_sound last15 cert16
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last16 : (⟨10455,1278⟩ : Px).sound := sound16 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t17 : List Px := [⟨10478,1282⟩,⟨10507,1285⟩,⟨10508,1285⟩,⟨10717,1306⟩,⟨10739,1310⟩,⟨10769,1311⟩,⟨10770,1311⟩,⟨10984,1333⟩,⟨11008,1336⟩,⟨11038,1337⟩,⟨11039,1337⟩,⟨11259,1361⟩,⟨11283,1364⟩,⟨11313,1367⟩,⟨11314,1367⟩,⟨11540,1390⟩,⟨11565,1392⟩,⟨11595,1395⟩,⟨11596,1395⟩,⟨11829,1418⟩,⟨11854,1421⟩,⟨11884,1423⟩,⟨11885,1423⟩,⟨12124,1452⟩,⟨12150,1454⟩,⟨12181,1457⟩,⟨12182,1457⟩,⟨12288,1469⟩,⟨12427,1483⟩,⟨12453,1486⟩,⟨12485,1489⟩,⟨12486,1489⟩,⟨12738,1519⟩,⟨12764,1523⟩,⟨12797,1525⟩,⟨12798,1525⟩,⟨13056,1555⟩,⟨13083,1556⟩,⟨13116,1560⟩,⟨13117,1560⟩,⟨13382,1587⟩,⟨13410,1589⟩,⟨13443,1593⟩,⟨13444,1593⟩,⟨13717,1622⟩,⟨13745,1625⟩,⟨13779,1629⟩,⟨13780,1629⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert17 : chain ⟨10455,1278⟩ t17 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound17 : ∀ r ∈ t17, r.sound := chain_sound last16 cert17
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last17 : (⟨13780,1629⟩ : Px).sound := sound17 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t18 : List Px := [⟨14059,1658⟩,⟨14089,1662⟩,⟨14123,1663⟩,⟨14124,1663⟩,⟨14336,1681⟩,⟨14411,1689⟩,⟨14441,1693⟩,⟨14476,1696⟩,⟨14477,1696⟩,⟨14771,1731⟩,⟨14802,1734⟩,⟨14837,1738⟩,⟨14838,1738⟩,⟨15140,1769⟩,⟨15172,1771⟩,⟨15207,1775⟩,⟨15208,1775⟩,⟨15519,1811⟩,⟨15551,1814⟩,⟨15587,1818⟩,⟨15588,1818⟩,⟨15907,1854⟩,⟨15939,1858⟩,⟨15976,1861⟩,⟨15977,1861⟩,⟨16304,1892⟩,⟨16338,1894⟩,⟨16375,1899⟩,⟨16376,1899⟩,⟨16384,1900⟩,⟨16712,1933⟩,⟨16746,1935⟩,⟨16784,1938⟩,⟨16785,1938⟩,⟨17129,1974⟩,⟨17164,1976⟩,⟨17203,1981⟩,⟨17204,1981⟩,⟨17558,2018⟩,⟨17593,2022⟩,⟨17633,2027⟩,⟨17634,2027⟩,⟨17996,2064⟩,⟨18033,2065⟩,⟨18073,2071⟩,⟨18074,2071⟩,⟨18432,2110⟩,⟨18446,2113⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert18 : chain ⟨13780,1629⟩ t18 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound18 : ∀ r ∈ t18, r.sound := chain_sound last17 cert18
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last18 : (⟨18446,2113⟩ : Px).sound := sound18 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t19 : List Px := [⟨18483,2117⟩,⟨18524,2122⟩,⟨18525,2122⟩,⟨18907,2150⟩,⟨18945,2154⟩,⟨18987,2158⟩,⟨18988,2158⟩,⟨19380,2193⟩,⟨19419,2198⟩,⟨19461,2206⟩,⟨19462,2206⟩,⟨19864,2247⟩,⟨19904,2250⟩,⟨19947,2254⟩,⟨19948,2254⟩,⟨20361,2301⟩,⟨20401,2305⟩,⟨20445,2310⟩,⟨20446,2310⟩,⟨20480,2312⟩,⟨20870,2346⟩,⟨20911,2352⟩,⟨20956,2356⟩,⟨20957,2356⟩,⟨21391,2401⟩,⟨21434,2406⟩,⟨21479,2407⟩,⟨21480,2407⟩,⟨21926,2457⟩,⟨21969,2461⟩,⟨22016,2466⟩,⟨22017,2466⟩,⟨22474,2513⟩,⟨22518,2517⟩,⟨22528,2517⟩,⟨22566,2521⟩,⟨22567,2522⟩,⟨23036,2570⟩,⟨23081,2578⟩,⟨23130,2581⟩,⟨23131,2582⟩,⟨23612,2627⟩,⟨23658,2631⟩,⟨23708,2637⟩,⟨23709,2637⟩,⟨24202,2693⟩,⟨24249,2698⟩,⟨24300,2700⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert19 : chain ⟨18446,2113⟩ t19 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound19 : ∀ r ∈ t19, r.sound := chain_sound last18 cert19
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last19 : (⟨24300,2700⟩ : Px).sound := sound19 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t20 : List Px := [⟨24301,2700⟩,⟨24576,2725⟩,⟨24807,2743⟩,⟨24855,2748⟩,⟨24907,2752⟩,⟨24908,2752⟩,⟨25427,2803⟩,⟨25476,2810⟩,⟨25529,2811⟩,⟨25530,2811⟩,⟨26062,2866⟩,⟨26112,2870⟩,⟨26167,2875⟩,⟨26168,2875⟩,⟨26624,2918⟩,⟨26714,2931⟩,⟨26765,2937⟩,⟨26821,2942⟩,⟨26822,2942⟩,⟨27382,2993⟩,⟨27434,2998⟩,⟨27491,3004⟩,⟨27492,3004⟩,⟨28066,3061⟩,⟨28119,3068⟩,⟨28178,3071⟩,⟨28179,3071⟩,⟨28672,3124⟩,⟨28768,3133⟩,⟨28822,3139⟩,⟨28882,3145⟩,⟨28883,3145⟩,⟨29487,3203⟩,⟨29543,3207⟩,⟨29604,3213⟩,⟨29605,3213⟩,⟨30224,3269⟩,⟨30281,3274⟩,⟨30344,3280⟩,⟨30345,3280⟩,⟨30720,3314⟩,⟨30979,3339⟩,⟨31038,3343⟩,⟨31102,3350⟩,⟨31103,3350⟩,⟨31753,3415⟩,⟨31814,3419⟩,⟨31879,3424⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert20 : chain ⟨24300,2700⟩ t20 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound20 : ∀ r ∈ t20, r.sound := chain_sound last19 cert20
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last20 : (⟨31879,3424⟩ : Px).sound := sound20 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t21 : List Px := [⟨31880,3424⟩,⟨32547,3492⟩,⟨32609,3500⟩,⟨32676,3505⟩,⟨32677,3505⟩,⟨32768,3512⟩,⟨33361,3574⟩,⟨33424,3579⟩,⟨33492,3585⟩,⟨33493,3586⟩,⟨34195,3653⟩,⟨34259,3659⟩,⟨34329,3669⟩,⟨34330,3669⟩,⟨34816,3716⟩,⟨35049,3734⟩,⟨35116,3744⟩,⟨35187,3751⟩,⟨35188,3751⟩,⟨35926,3816⟩,⟨35993,3823⟩,⟨36066,3830⟩,⟨36067,3831⟩,⟨36824,3905⟩,⟨36864,3908⟩,⟨36893,3911⟩,⟨36967,3920⟩,⟨36968,3920⟩,⟨37744,3994⟩,⟨37815,4000⟩,⟨37891,4007⟩,⟨37892,4007⟩,⟨38688,4075⟩,⟨38760,4085⟩,⟨38838,4091⟩,⟨38839,4092⟩,⟨38912,4098⟩,⟨39655,4168⟩,⟨39729,4176⟩,⟨39808,4183⟩,⟨39809,4183⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert21 : chain ⟨31879,3424⟩ t21 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound21 : ∀ r ∈ t21, r.sound := chain_sound last20 cert21
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last21 : (⟨39809,4183⟩ : Px).sound := sound21 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t22 : List Px := [⟨40646,4260⟩,⟨40722,4264⟩,⟨40803,4271⟩,⟨40804,4271⟩,⟨40960,4288⟩,⟨41662,4359⟩,⟨41740,4365⟩,⟨41823,4372⟩,⟨41824,4372⟩,⟨42703,4465⟩,⟨42783,4473⟩,⟨42868,4483⟩,⟨42869,4483⟩,⟨43008,4495⟩,⟨43771,4557⟩,⟨43853,4565⟩,⟨43939,4570⟩,⟨43940,4570⟩,⟨44865,4661⟩,⟨44949,4669⟩,⟨45037,4677⟩,⟨45038,4677⟩,⟨45056,4678⟩,⟨45987,4760⟩,⟨46072,4766⟩,⟨46162,4775⟩,⟨46163,4775⟩,⟨47104,4858⟩,⟨47136,4862⟩,⟨47224,4870⟩,⟨47316,4879⟩,⟨47317,4880⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert22 : chain ⟨39809,4183⟩ t22 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound22 : ∀ r ∈ t22, r.sound := chain_sound last21 cert22
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last22 : (⟨47317,4880⟩ : Px).sound := sound22 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t23 : List Px := [⟨48314,4972⟩,⟨48404,4978⟩,⟨48498,4990⟩,⟨48499,4990⟩,⟨49152,5051⟩,⟨49522,5086⟩,⟨49614,5096⟩,⟨49710,5104⟩,⟨49711,5105⟩,⟨50760,5200⟩,⟨50854,5208⟩,⟨50952,5217⟩,⟨50953,5217⟩,⟨51200,5239⟩,⟨52029,5322⟩,⟨52125,5329⟩,⟨52225,5339⟩,⟨52226,5339⟩,⟨53248,5432⟩,⟨53330,5440⟩,⟨53428,5448⟩,⟨53530,5455⟩,⟨53531,5455⟩,⟨54663,5562⟩,⟨54764,5570⟩,⟨54868,5578⟩,⟨54869,5579⟩,⟨55296,5616⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert23 : chain ⟨47317,4880⟩ t23 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound23 : ∀ r ∈ t23, r.sound := chain_sound last22 cert23
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last23 : (⟨55296,5616⟩ : Px).sound := sound23 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t24 : List Px := [⟨56029,5685⟩,⟨56133,5696⟩,⟨56239,5705⟩,⟨56240,5705⟩,⟨57344,5814⟩,⟨57430,5823⟩,⟨57536,5830⟩,⟨57645,5838⟩,⟨57646,5838⟩,⟨58866,5949⟩,⟨58974,5960⟩,⟨59086,5974⟩,⟨59087,5974⟩,⟨59392,6003⟩,⟨60337,6088⟩,⟨60448,6096⟩,⟨60563,6104⟩,⟨60564,6104⟩,⟨61440,6179⟩,⟨61846,6219⟩,⟨61959,6226⟩,⟨62077,6240⟩,⟨62078,6240⟩,⟨63392,6353⟩,⟨63488,6363⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert24 : chain ⟨55296,5616⟩ t24 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound24 : ∀ r ∈ t24, r.sound := chain_sound last23 cert24
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last24 : (⟨63488,6363⟩ : Px).sound := sound24 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t25 : List Px := [⟨63507,6365⟩,⟨63628,6378⟩,⟨63629,6379⟩,⟨64976,6492⟩,⟨65095,6502⟩,⟨65218,6517⟩,⟨65219,6517⟩,⟨65536,6542⟩,⟨66601,6641⟩,⟨66722,6650⟩,⟨66848,6660⟩,⟨66849,6660⟩,⟨67584,6734⟩,⟨68266,6794⟩,⟨68390,6801⟩,⟨68519,6813⟩,⟨68520,6813⟩,⟨69632,6906⟩,⟨69972,6933⟩,⟨70099,6945⟩,⟨70232,6961⟩,⟨70233,6961⟩,⟨71680,7095⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert25 : chain ⟨63488,6363⟩ t25 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound25 : ∀ r ∈ t25, r.sound := chain_sound last24 cert25
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last25 : (⟨71680,7095⟩ : Px).sound := sound25 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t26 : List Px := [⟨71721,7101⟩,⟨71852,7111⟩,⟨71987,7126⟩,⟨71988,7126⟩,⟨73514,7257⟩,⟨73648,7272⟩,⟨73728,7281⟩,⟨73786,7285⟩,⟨73787,7285⟩,⟨75352,7424⟩,⟨75489,7435⟩,⟨75630,7451⟩,⟨75631,7451⟩,⟨75776,7465⟩,⟨77236,7585⟩,⟨77376,7602⟩,⟨77520,7615⟩,⟨77521,7616⟩,⟨77824,7649⟩,⟨79167,7759⟩,⟨79310,7772⟩,⟨79458,7787⟩,⟨79459,7787⟩,⟨79872,7824⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert26 : chain ⟨71680,7095⟩ t26 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound26 : ∀ r ∈ t26, r.sound := chain_sound last25 cert26
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last26 : (⟨79872,7824⟩ : Px).sound := sound26 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t27 : List Px := [⟨81146,7942⟩,⟨81292,7954⟩,⟨81444,7968⟩,⟨81445,7968⟩,⟨81920,8009⟩,⟨83174,8119⟩,⟨83324,8134⟩,⟨83480,8151⟩,⟨83481,8151⟩,⟨83968,8187⟩,⟨85253,8302⟩,⟨85407,8312⟩,⟨85567,8326⟩,⟨85568,8326⟩,⟨86016,8363⟩,⟨87385,8483⟩,⟨87542,8498⟩,⟨87706,8518⟩,⟨87707,8518⟩,⟨88064,8548⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert27 : chain ⟨79872,7824⟩ t27 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound27 : ∀ r ∈ t27, r.sound := chain_sound last26 cert27
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last27 : (⟨88064,8548⟩ : Px).sound := sound27 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t28 : List Px := [⟨89569,8674⟩,⟨89731,8688⟩,⟨89898,8703⟩,⟨89899,8704⟩,⟨90112,8727⟩,⟨91808,8870⟩,⟨91974,8886⟩,⟨92145,8898⟩,⟨92146,8898⟩,⟨92160,8899⟩,⟨94103,9078⟩,⟨94208,9087⟩,⟨94273,9092⟩,⟨94448,9110⟩,⟨94449,9110⟩,⟨96256,9271⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert28 : chain ⟨88064,8548⟩ t28 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound28 : ∀ r ∈ t28, r.sound := chain_sound last27 cert28
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last28 : (⟨96256,9271⟩ : Px).sound := sound28 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t29 : List Px := [⟨96456,9288⟩,⟨96629,9303⟩,⟨96809,9320⟩,⟨96810,9320⟩,⟨98304,9439⟩,⟨98867,9488⟩,⟨99045,9509⟩,⟨99229,9525⟩,⟨99230,9525⟩,⟨100352,9618⟩,⟨101338,9704⟩,⟨101521,9722⟩,⟨101709,9739⟩,⟨101710,9739⟩,⟨102400,9805⟩,⟨103872,9920⟩,⟨104059,9940⟩,⟨104251,9957⟩,⟨104252,9957⟩,⟨104448,9971⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert29 : chain ⟨96256,9271⟩ t29 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound29 : ∀ r ∈ t29, r.sound := chain_sound last28 cert29
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last29 : (⟨104448,9971⟩ : Px).sound := sound29 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t30 : List Px := [⟨106468,10150⟩,⟨106496,10151⟩,⟨106660,10163⟩,⟨106857,10183⟩,⟨106858,10183⟩,⟨108544,10324⟩,⟨109130,10375⟩,⟨109326,10393⟩,⟨109528,10412⟩,⟨109529,10412⟩,⟨110592,10499⟩,⟨111858,10608⟩,⟨112059,10622⟩,⟨112266,10645⟩,⟨112267,10645⟩,⟨112640,10674⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert30 : chain ⟨104448,9971⟩ t30 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound30 : ∀ r ∈ t30, r.sound := chain_sound last29 cert30
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last30 : (⟨112640,10674⟩ : Px).sound := sound30 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t31 : List Px := [⟨114654,10842⟩,⟨114688,10846⟩,⟨114861,10863⟩,⟨115072,10878⟩,⟨115073,10878⟩,⟨116736,11021⟩,⟨117521,11089⟩,⟨117732,11108⟩,⟨117948,11129⟩,⟨117949,11129⟩,⟨118784,11196⟩,⟨120459,11338⟩,⟨120675,11355⟩,⟨120832,11371⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert31 : chain ⟨112640,10674⟩ t31 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound31 : ∀ r ∈ t31, r.sound := chain_sound last30 cert31
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last31 : (⟨120832,11371⟩ : Px).sound := sound31 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t32 : List Px := [⟨120896,11378⟩,⟨120897,11378⟩,⟨122880,11554⟩,⟨123470,11602⟩,⟨123692,11623⟩,⟨123918,11642⟩,⟨123919,11642⟩,⟨124928,11729⟩,⟨126557,11869⟩,⟨126784,11888⟩,⟨126976,11900⟩,⟨127015,11901⟩,⟨127016,11901⟩,⟨129024,12079⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert32 : chain ⟨120832,11371⟩ t32 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound32 : ∀ r ∈ t32, r.sound := chain_sound last31 cert32
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last32 : (⟨129024,12079⟩ : Px).sound := sound32 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t33 : List Px := [⟨129720,12139⟩,⟨129953,12156⟩,⟨130190,12175⟩,⟨130191,12175⟩,⟨131072,12251⟩,⟨132963,12411⟩,⟨133120,12425⟩,⟨133202,12432⟩,⟨133444,12453⟩,⟨133445,12453⟩,⟨135168,12589⟩,⟨136287,12689⟩,⟨136532,12718⟩,⟨136780,12741⟩,⟨136781,12741⟩,⟨137216,12777⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert33 : chain ⟨129024,12079⟩ t33 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound33 : ∀ r ∈ t33, r.sound := chain_sound last32 cert33
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last33 : (⟨137216,12777⟩ : Px).sound := sound33 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t34 : List Px := [⟨139264,12941⟩,⟨139694,12981⟩,⟨139945,13004⟩,⟨140199,13024⟩,⟨140200,13024⟩,⟨141312,13125⟩,⟨143187,13276⟩,⟨143360,13289⟩,⟨143443,13294⟩,⟨143704,13320⟩,⟨143705,13320⟩,⟨145408,13452⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert34 : chain ⟨137216,12777⟩ t34 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound34 : ∀ r ∈ t34, r.sound := chain_sound last33 cert34
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last34 : (⟨145408,13452⟩ : Px).sound := sound34 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t35 : List Px := [⟨146766,13570⟩,⟨147029,13593⟩,⟨147296,13616⟩,⟨147297,13616⟩,⟨147456,13631⟩,⟨149504,13807⟩,⟨150435,13888⟩,⟨150705,13907⟩,⟨150978,13930⟩,⟨150979,13931⟩,⟨151552,13982⟩,⟨153600,14159⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert35 : chain ⟨145408,13452⟩ t35 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound35 : ∀ r ∈ t35, r.sound := chain_sound last34 cert35
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last35 : (⟨153600,14159⟩ : Px).sound := sound35 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t36 : List Px := [⟨154196,14206⟩,⟨154472,14229⟩,⟨154752,14252⟩,⟨154753,14253⟩,⟨155648,14327⟩,⟨157696,14497⟩,⟨158051,14526⟩,⟨158334,14545⟩,⟨158620,14571⟩,⟨158621,14572⟩,⟨159744,14662⟩,⟨161792,14835⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert36 : chain ⟨153600,14159⟩ t36 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound36 : ∀ r ∈ t36, r.sound := chain_sound last35 cert36
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last36 : (⟨161792,14835⟩ : Px).sound := sound36 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t37 : List Px := [⟨162002,14852⟩,⟨162292,14872⟩,⟨162585,14893⟩,⟨162586,14893⟩,⟨163840,14999⟩,⟨165888,15167⟩,⟨166052,15178⟩,⟨166349,15199⟩,⟨166649,15224⟩,⟨166650,15224⟩,⟨167936,15334⟩,⟨169984,15495⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert37 : chain ⟨161792,14835⟩ t37 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound37 : ∀ r ∈ t37, r.sound := chain_sound last36 cert37
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last37 : (⟨169984,15495⟩ : Px).sound := sound37 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t38 : List Px := [⟨170203,15513⟩,⟨170507,15543⟩,⟨170815,15570⟩,⟨170816,15570⟩,⟨172032,15670⟩,⟨174080,15843⟩,⟨174458,15872⟩,⟨174770,15899⟩,⟨175085,15924⟩,⟨175086,15924⟩,⟨176128,16003⟩,⟨178176,16173⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert38 : chain ⟨169984,15495⟩ t38 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound38 : ∀ r ∈ t38, r.sound := chain_sound last37 cert38
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last38 : (⟨178176,16173⟩ : Px).sound := sound38 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t39 : List Px := [⟨178819,16231⟩,⟨179139,16260⟩,⟨179462,16289⟩,⟨179463,16289⟩,⟨180224,16357⟩,⟨182272,16519⟩,⟨183290,16601⟩,⟨183617,16636⟩,⟨183948,16657⟩,⟨183949,16658⟩,⟨184320,16690⟩,⟨186368,16869⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert39 : chain ⟨178176,16173⟩ t39 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound39 : ∀ r ∈ t39, r.sound := chain_sound last38 cert39
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last39 : (⟨186368,16869⟩ : Px).sound := sound39 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t40 : List Px := [⟨187872,16990⟩,⟨188207,17015⟩,⟨188416,17032⟩,⟨188546,17043⟩,⟨188547,17043⟩,⟨190464,17200⟩,⟨192512,17369⟩,⟨192569,17374⟩,⟨192912,17406⟩,⟨193259,17435⟩,⟨193260,17435⟩,⟨194560,17536⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert40 : chain ⟨186368,16869⟩ t40 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound40 : ∀ r ∈ t40, r.sound := chain_sound last39 cert40
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last40 : (⟨194560,17536⟩ : Px).sound := sound40 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t41 : List Px := [⟨196608,17704⟩,⟨197383,17772⟩,⟨197734,17798⟩,⟨198090,17828⟩,⟨198091,17829⟩,⟨198656,17877⟩,⟨200704,18038⟩,⟨202317,18171⟩,⟨202677,18198⟩,⟨202752,18205⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert41 : chain ⟨194560,17536⟩ t41 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound41 : ∀ r ∈ t41, r.sound := chain_sound last40 cert41
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last41 : (⟨202752,18205⟩ : Px).sound := sound41 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t42 : List Px := [⟨203042,18230⟩,⟨203043,18230⟩,⟨204800,18367⟩,⟨206848,18535⟩,⟨207375,18579⟩,⟨207744,18615⟩,⟨208118,18644⟩,⟨208119,18644⟩,⟨208896,18710⟩,⟨210944,18889⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert42 : chain ⟨202752,18205⟩ t42 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound42 : ∀ r ∈ t42, r.sound := chain_sound last41 cert42
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last42 : (⟨210944,18889⟩ : Px).sound := sound42 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t43 : List Px := [⟨212559,19013⟩,⟨212937,19042⟩,⟨212992,19045⟩,⟨213320,19075⟩,⟨213321,19075⟩,⟨215040,19213⟩,⟨217088,19370⟩,⟨217873,19435⟩,⟨218260,19464⟩,⟨218653,19497⟩,⟨218654,19497⟩,⟨219136,19541⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert43 : chain ⟨210944,18889⟩ t43 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound43 : ∀ r ∈ t43, r.sound := chain_sound last42 cert43
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last43 : (⟨219136,19541⟩ : Px).sound := sound43 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t44 : List Px := [⟨221184,19709⟩,⟨223232,19876⟩,⟨223320,19888⟩,⟨223717,19918⟩,⟨224119,19947⟩,⟨224120,19947⟩,⟨225280,20043⟩,⟨227328,20206⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert44 : chain ⟨219136,19541⟩ t44 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound44 : ∀ r ∈ t44, r.sound := chain_sound last43 cert44
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last44 : (⟨227328,20206⟩ : Px).sound := sound44 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t45 : List Px := [⟨228903,20340⟩,⟨229309,20375⟩,⟨229376,20379⟩,⟨229722,20411⟩,⟨229723,20411⟩,⟨231424,20552⟩,⟨233472,20709⟩,⟨234626,20799⟩,⟨235042,20837⟩,⟨235465,20865⟩,⟨235466,20865⟩,⟨235520,20870⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert45 : chain ⟨227328,20206⟩ t45 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound45 : ∀ r ∈ t45, r.sound := chain_sound last44 cert45
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last45 : (⟨235520,20870⟩ : Px).sound := sound45 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t46 : List Px := [⟨237568,21022⟩,⟨239616,21191⟩,⟨240491,21261⟩,⟨240918,21296⟩,⟨241351,21332⟩,⟨241352,21332⟩,⟨241664,21359⟩,⟨243712,21527⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert46 : chain ⟨235520,20870⟩ t46 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound46 : ∀ r ∈ t46, r.sound := chain_sound last45 cert46
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last46 : (⟨243712,21527⟩ : Px).sound := sound46 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t47 : List Px := [⟨245760,21695⟩,⟨246503,21750⟩,⟨246940,21793⟩,⟨247384,21823⟩,⟨247385,21823⟩,⟨247808,21859⟩,⟨249856,22031⟩,⟨251904,22196⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert47 : chain ⟨243712,21527⟩ t47 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound47 : ∀ r ∈ t47, r.sound := chain_sound last46 cert47
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last47 : (⟨251904,22196⟩ : Px).sound := sound47 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t48 : List Px := [⟨252666,22253⟩,⟨253114,22288⟩,⟨253568,22321⟩,⟨253569,22321⟩,⟨253952,22358⟩,⟨256000,22525⟩,⟨258048,22678⟩,⟨258982,22759⟩,⟨259441,22792⟩,⟨259907,22830⟩,⟨259908,22830⟩,⟨260096,22845⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert48 : chain ⟨251904,22196⟩ t48 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound48 : ∀ r ∈ t48, r.sound := chain_sound last47 cert48
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last48 : (⟨260096,22845⟩ : Px).sound := sound48 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t49 : List Px := [⟨262144,23000⟩,⟨264192,23168⟩,⟨265457,23266⟩,⟨265927,23305⟩,⟨266240,23332⟩,⟨266404,23345⟩,⟨266405,23345⟩,⟨268288,23509⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert49 : chain ⟨260096,22845⟩ t49 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound49 : ∀ r ∈ t49, r.sound := chain_sound last48 cert49
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last49 : (⟨268288,23509⟩ : Px).sound := sound49 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t50 : List Px := [⟨270336,23672⟩,⟨272093,23812⟩,⟨272384,23841⟩,⟨272575,23856⟩,⟨273064,23893⟩,⟨273065,23893⟩,⟨274432,23992⟩,⟨276480,24162⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert50 : chain ⟨268288,23509⟩ t50 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound50 : ∀ r ∈ t50, r.sound := chain_sound last49 cert50
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last50 : (⟨276480,24162⟩ : Px).sound := sound50 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t51 : List Px := [⟨278528,24318⟩,⟨278895,24353⟩,⟨279389,24384⟩,⟨279890,24425⟩,⟨279891,24425⟩,⟨280576,24477⟩,⟨282624,24651⟩,⟨284672,24812⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert51 : chain ⟨276480,24162⟩ t51 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound51 : ∀ r ∈ t51, r.sound := chain_sound last50 cert51
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last51 : (⟨284672,24812⟩ : Px).sound := sound51 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t52 : List Px := [⟨285868,24912⟩,⟨286374,24940⟩,⟨286720,24973⟩,⟨286887,24986⟩,⟨286888,24986⟩,⟨288768,25120⟩,⟨290816,25293⟩,⟨292864,25454⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert52 : chain ⟨284672,24812⟩ t52 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound52 : ∀ r ∈ t52, r.sound := chain_sound last51 cert52
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last52 : (⟨292864,25454⟩ : Px).sound := sound52 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t53 : List Px := [⟨293014,25463⟩,⟨293533,25500⟩,⟨294059,25538⟩,⟨294060,25538⟩,⟨294912,25607⟩,⟨296960,25768⟩,⟨299008,25919⟩,⟨300339,26024⟩,⟨300871,26071⟩,⟨301056,26086⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert53 : chain ⟨292864,25454⟩ t53 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound53 : ∀ r ∈ t53, r.sound := chain_sound last52 cert53
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last53 : (⟨301056,26086⟩ : Px).sound := sound53 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t54 : List Px := [⟨301410,26114⟩,⟨301411,26114⟩,⟨303104,26248⟩,⟨305152,26424⟩,⟨307200,26588⟩,⟨307848,26636⟩,⟨308392,26674⟩,⟨308945,26717⟩,⟨308946,26717⟩,⟨309248,26741⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert54 : chain ⟨301056,26086⟩ t54 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound54 : ∀ r ∈ t54, r.sound := chain_sound last53 cert54
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last54 : (⟨309248,26741⟩ : Px).sound := sound54 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t55 : List Px := [⟨311296,26899⟩,⟨313344,27063⟩,⟨315392,27223⟩,⟨315544,27237⟩,⟨316102,27282⟩,⟨316668,27328⟩,⟨316669,27328⟩,⟨317440,27393⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert55 : chain ⟨309248,26741⟩ t55 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound55 : ∀ r ∈ t55, r.sound := chain_sound last54 cert55
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last55 : (⟨317440,27393⟩ : Px).sound := sound55 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t56 : List Px := [⟨319488,27566⟩,⟨321536,27730⟩,⟨323432,27879⟩,⟨323584,27891⟩,⟨324004,27919⟩,⟨324584,27967⟩,⟨324585,27967⟩,⟨325632,28057⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert56 : chain ⟨317440,27393⟩ t56 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound56 : ∀ r ∈ t56, r.sound := chain_sound last55 cert56
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last56 : (⟨325632,28057⟩ : Px).sound := sound56 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t57 : List Px := [⟨327680,28223⟩,⟨329728,28384⟩,⟨331518,28524⟩,⟨331776,28546⟩,⟨332104,28573⟩,⟨332698,28616⟩,⟨332699,28617⟩,⟨333824,28709⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert57 : chain ⟨325632,28057⟩ t57 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound57 : ∀ r ∈ t57, r.sound := chain_sound last56 cert57
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last57 : (⟨333824,28709⟩ : Px).sound := sound57 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t58 : List Px := [⟨335872,28865⟩,⟨337920,29032⟩,⟨339806,29170⟩,⟨339968,29181⟩,⟨340407,29215⟩,⟨341015,29266⟩,⟨341016,29266⟩,⟨342016,29343⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert58 : chain ⟨333824,28709⟩ t58 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound58 : ∀ r ∈ t58, r.sound := chain_sound last57 cert58
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last58 : (⟨342016,29343⟩ : Px).sound := sound58 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t59 : List Px := [⟨344064,29504⟩,⟨346112,29664⟩,⟨348160,29828⟩,⟨348301,29841⟩,⟨348917,29889⟩,⟨349540,29940⟩,⟨349541,29940⟩,⟨350208,29990⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert59 : chain ⟨342016,29343⟩ t59 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound59 : ∀ r ∈ t59, r.sound := chain_sound last58 cert59
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last59 : (⟨350208,29990⟩ : Px).sound := sound59 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t60 : List Px := [⟨352256,30152⟩,⟨354304,30317⟩,⟨356352,30480⟩,⟨357008,30523⟩,⟨357639,30571⟩,⟨358278,30622⟩,⟨358279,30623⟩,⟨358400,30632⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert60 : chain ⟨350208,29990⟩ t60 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound60 : ∀ r ∈ t60, r.sound := chain_sound last59 cert60
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last60 : (⟨358400,30632⟩ : Px).sound := sound60 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t61 : List Px := [⟨360448,30789⟩,⟨362496,30948⟩,⟨364544,31107⟩,⟨365933,31215⟩,⟨366580,31269⟩,⟨366592,31269⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert61 : chain ⟨358400,30632⟩ t61 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound61 : ∀ r ∈ t61, r.sound := chain_sound last60 cert61
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last61 : (⟨366592,31269⟩ : Px).sound := sound61 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t62 : List Px := [⟨367234,31324⟩,⟨367235,31324⟩,⟨368640,31431⟩,⟨370688,31577⟩,⟨372736,31725⟩,⟨374784,31884⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert62 : chain ⟨366592,31269⟩ t62 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound62 : ∀ r ∈ t62, r.sound := chain_sound last61 cert62
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last62 : (⟨374784,31884⟩ : Px).sound := sound62 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t63 : List Px := [⟨375082,31910⟩,⟨375745,31971⟩,⟨376414,32017⟩,⟨376415,32017⟩,⟨376832,32055⟩,⟨378880,32206⟩,⟨380928,32366⟩,⟨382976,32520⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert63 : chain ⟨374784,31884⟩ t63 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound63 : ∀ r ∈ t63, r.sound := chain_sound last62 cert63
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last63 : (⟨382976,32520⟩ : Px).sound := sound63 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t64 : List Px := [⟨384459,32640⟩,⟨385024,32683⟩,⟨385138,32693⟩,⟨385824,32747⟩,⟨385825,32747⟩,⟨387072,32844⟩,⟨389120,32995⟩,⟨391168,33163⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert64 : chain ⟨382976,32520⟩ t64 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound64 : ∀ r ∈ t64, r.sound := chain_sound last63 cert64
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last64 : (⟨391168,33163⟩ : Px).sound := sound64 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t65 : List Px := [⟨393216,33335⟩,⟨394070,33405⟩,⟨394766,33457⟩,⟨395264,33498⟩,⟨395469,33514⟩,⟨395470,33514⟩,⟨397312,33647⟩,⟨399360,33807⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert65 : chain ⟨391168,33163⟩ t65 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound65 : ∀ r ∈ t65, r.sound := chain_sound last64 cert65
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last65 : (⟨399360,33807⟩ : Px).sound := sound65 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t66 : List Px := [⟨401408,33961⟩,⟨403456,34111⟩,⟨403922,34145⟩,⟨404635,34202⟩,⟨405355,34251⟩,⟨405356,34251⟩,⟨405504,34262⟩,⟨407552,34414⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert66 : chain ⟨399360,33807⟩ t66 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound66 : ∀ r ∈ t66, r.sound := chain_sound last65 cert66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last66 : (⟨407552,34414⟩ : Px).sound := sound66 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t67 : List Px := [⟨409600,34579⟩,⟨411648,34741⟩,⟨413696,34891⟩,⟨414020,34914⟩,⟨414751,34979⟩,⟨415488,35035⟩,⟨415489,35036⟩,⟨415744,35060⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert67 : chain ⟨407552,34414⟩ t67 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound67 : ∀ r ∈ t67, r.sound := chain_sound last66 cert67
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last67 : (⟨415744,35060⟩ : Px).sound := sound67 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t68 : List Px := [⟨417792,35213⟩,⟨419840,35381⟩,⟨421888,35531⟩,⟨423936,35693⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert68 : chain ⟨415744,35060⟩ t68 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound68 : ∀ r ∈ t68, r.sound := chain_sound last67 cert68
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last68 : (⟨423936,35693⟩ : Px).sound := sound68 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t69 : List Px := [⟨424370,35731⟩,⟨425119,35788⟩,⟨425875,35844⟩,⟨425876,35844⟩,⟨425984,35851⟩,⟨428032,36005⟩,⟨430080,36168⟩,⟨432128,36329⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert69 : chain ⟨423936,35693⟩ t69 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound69 : ∀ r ∈ t69, r.sound := chain_sound last68 cert69
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last69 : (⟨432128,36329⟩ : Px).sound := sound69 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t70 : List Px := [⟨434176,36493⟩,⟨434979,36564⟩,⟨435747,36628⟩,⟨436224,36663⟩,⟨436521,36684⟩,⟨436522,36684⟩,⟨438272,36809⟩,⟨440320,36964⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert70 : chain ⟨432128,36329⟩ t70 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound70 : ∀ r ∈ t70, r.sound := chain_sound last69 cert70
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last70 : (⟨440320,36964⟩ : Px).sound := sound70 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t71 : List Px := [⟨442368,37126⟩,⟨444416,37297⟩,⟨445854,37406⟩,⟨446464,37450⟩,⟨446641,37460⟩,⟨447434,37514⟩,⟨447435,37514⟩,⟨448512,37591⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert71 : chain ⟨440320,36964⟩ t71 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound71 : ∀ r ∈ t71, r.sound := chain_sound last70 cert71
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last71 : (⟨448512,37591⟩ : Px).sound := sound71 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t72 : List Px := [⟨450560,37757⟩,⟨452608,37914⟩,⟨454656,38057⟩,⟨456704,38219⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert72 : chain ⟨448512,37591⟩ t72 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound72 : ∀ r ∈ t72, r.sound := chain_sound last71 cert72
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last72 : (⟨456704,38219⟩ : Px).sound := sound72 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t73 : List Px := [⟨457000,38238⟩,⟨457807,38303⟩,⟨458619,38357⟩,⟨458620,38357⟩,⟨458752,38368⟩,⟨460800,38516⟩,⟨462848,38666⟩,⟨464896,38827⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert73 : chain ⟨456704,38219⟩ t73 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound73 : ∀ r ∈ t73, r.sound := chain_sound last72 cert73
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last73 : (⟨464896,38827⟩ : Px).sound := sound73 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t74 : List Px := [⟨466944,38980⟩,⟨468425,39100⟩,⟨468992,39151⟩,⟨469252,39167⟩,⟨470084,39229⟩,⟨470085,39229⟩,⟨471040,39311⟩,⟨473088,39464⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert74 : chain ⟨464896,38827⟩ t74 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound74 : ∀ r ∈ t74, r.sound := chain_sound last73 cert74
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last74 : (⟨473088,39464⟩ : Px).sound := sound74 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t75 : List Px := [⟨475136,39627⟩,⟨477184,39792⟩,⟨479232,39949⟩,⟨480136,40020⟩,⟨480983,40081⟩,⟨481280,40108⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert75 : chain ⟨473088,39464⟩ t75 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound75 : ∀ r ∈ t75, r.sound := chain_sound last74 cert75
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last75 : (⟨481280,40108⟩ : Px).sound := sound75 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t76 : List Px := [⟨481836,40148⟩,⟨481837,40149⟩,⟨483328,40264⟩,⟨485376,40406⟩,⟨487424,40558⟩,⟨489472,40724⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert76 : chain ⟨481280,40108⟩ t76 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound76 : ∀ r ∈ t76, r.sound := chain_sound last75 cert76
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last76 : (⟨489472,40724⟩ : Px).sound := sound76 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t77 : List Px := [⟨491520,40883⟩,⟨492139,40933⟩,⟨493007,40988⟩,⟨493568,41035⟩,⟨493881,41060⟩,⟨493882,41060⟩,⟨495616,41202⟩,⟨497664,41357⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert77 : chain ⟨489472,40724⟩ t77 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound77 : ∀ r ∈ t77, r.sound := chain_sound last76 cert77
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last77 : (⟨497664,41357⟩ : Px).sound := sound77 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t78 : List Px := [⟨499712,41519⟩,⟨501760,41674⟩,⟨503808,41817⟩,⟨504442,41867⟩,⟨505332,41941⟩,⟨505856,41983⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert78 : chain ⟨497664,41357⟩ t78 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound78 : ∀ r ∈ t78, r.sound := chain_sound last77 cert78
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last78 : (⟨505856,41983⟩ : Px).sound := sound78 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t79 : List Px := [⟨506228,42006⟩,⟨506229,42006⟩,⟨507904,42132⟩,⟨509952,42288⟩,⟨512000,42445⟩,⟨514048,42596⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert79 : chain ⟨505856,41983⟩ t79 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound79 : ∀ r ∈ t79, r.sound := chain_sound last78 cert79
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last79 : (⟨514048,42596⟩ : Px).sound := sound79 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t80 : List Px := [⟨516096,42745⟩,⟨517053,42826⟩,⟨517965,42903⟩,⟨518144,42919⟩,⟨518883,42976⟩,⟨518884,42976⟩,⟨520192,43073⟩,⟨522240,43237⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert80 : chain ⟨514048,42596⟩ t80 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound80 : ∀ r ∈ t80, r.sound := chain_sound last79 cert80
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last80 : (⟨522240,43237⟩ : Px).sound := sound80 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t81 : List Px := [⟨524288,43390⟩,⟨526336,43548⟩,⟨528384,43703⟩,⟨529979,43822⟩,⟨530432,43860⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert81 : chain ⟨522240,43237⟩ t81 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound81 : ∀ r ∈ t81, r.sound := chain_sound last80 cert81
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last81 : (⟨530432,43860⟩ : Px).sound := sound81 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t82 : List Px := [⟨530914,43900⟩,⟨531855,43962⟩,⟨531856,43962⟩,⟨532480,44011⟩,⟨534528,44164⟩,⟨536576,44319⟩,⟨538624,44474⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert82 : chain ⟨530432,43860⟩ t82 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound82 : ∀ r ∈ t82, r.sound := chain_sound last81 cert82
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last82 : (⟨538624,44474⟩ : Px).sound := sound82 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t83 : List Px := [⟨540672,44622⟩,⟨542720,44778⟩,⟨543229,44818⟩,⟨544187,44897⟩,⟨544768,44930⟩,⟨545151,44961⟩,⟨545152,44961⟩,⟨546816,45078⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert83 : chain ⟨538624,44474⟩ t83 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound83 : ∀ r ∈ t83, r.sound := chain_sound last82 cert83
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last83 : (⟨546816,45078⟩ : Px).sound := sound83 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t84 : List Px := [⟨548864,45235⟩,⟨550912,45393⟩,⟨552960,45544⟩,⟨555008,45704⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert84 : chain ⟨546816,45078⟩ t84 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound84 : ∀ r ∈ t84, r.sound := chain_sound last83 cert84
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last84 : (⟨555008,45704⟩ : Px).sound := sound84 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t85 : List Px := [⟨556809,45834⟩,⟨557056,45858⟩,⟨557791,45909⟩,⟨558779,45978⟩,⟨558780,45978⟩,⟨559104,46002⟩,⟨561152,46170⟩,⟨563200,46320⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert85 : chain ⟨555008,45704⟩ t85 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound85 : ∀ r ∈ t85, r.sound := chain_sound last84 cert85
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last85 : (⟨563200,46320⟩ : Px).sound := sound85 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t86 : List Px := [⟨565248,46463⟩,⟨567296,46614⟩,⟨569344,46769⟩,⟨570730,46883⟩,⟨571392,46932⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert86 : chain ⟨563200,46320⟩ t86 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound86 : ∀ r ∈ t86, r.sound := chain_sound last85 cert86
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last86 : (⟨571392,46932⟩ : Px).sound := sound86 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t87 : List Px := [⟨571736,46954⟩,⟨572748,47039⟩,⟨572749,47040⟩,⟨573440,47088⟩,⟨575488,47239⟩,⟨577536,47401⟩,⟨579584,47555⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert87 : chain ⟨571392,46932⟩ t87 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound87 : ∀ r ∈ t87, r.sound := chain_sound last86 cert87
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last87 : (⟨579584,47555⟩ : Px).sound := sound87 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t88 : List Px := [⟨581632,47711⟩,⟨583680,47869⟩,⟨584998,47962⟩,⟨585728,48018⟩,⟨586029,48045⟩,⟨587066,48130⟩,⟨587067,48130⟩,⟨587776,48192⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert88 : chain ⟨579584,47555⟩ t88 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound88 : ∀ r ∈ t88, r.sound := chain_sound last87 cert88
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last88 : (⟨587776,48192⟩ : Px).sound := sound88 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t89 : List Px := [⟨589824,48340⟩,⟨591872,48482⟩,⟨593920,48640⟩,⟨595968,48800⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert89 : chain ⟨587776,48192⟩ t89 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound89 : ∀ r ∈ t89, r.sound := chain_sound last88 cert89
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last89 : (⟨595968,48800⟩ : Px).sound := sound89 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t90 : List Px := [⟨598016,48954⟩,⟨599623,49070⟩,⟨600064,49101⟩,⟨600679,49149⟩,⟨601742,49225⟩,⟨601743,49225⟩,⟨602112,49258⟩,⟨604160,49414⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert90 : chain ⟨595968,48800⟩ t90 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound90 : ∀ r ∈ t90, r.sound := chain_sound last89 cert90
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last90 : (⟨604160,49414⟩ : Px).sound := sound90 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t91 : List Px := [⟨606208,49569⟩,⟨608256,49719⟩,⟨610304,49878⟩,⟨612352,50037⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert91 : chain ⟨604160,49414⟩ t91 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound91 : ∀ r ∈ t91, r.sound := chain_sound last90 cert91
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last91 : (⟨612352,50037⟩ : Px).sound := sound91 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t92 : List Px := [⟨614400,50185⟩,⟨614613,50199⟩,⟨615696,50281⟩,⟨616448,50345⟩,⟨616785,50372⟩,⟨616786,50372⟩,⟨618496,50505⟩,⟨620544,50653⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert92 : chain ⟨612352,50037⟩ t92 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound92 : ∀ r ∈ t92, r.sound := chain_sound last91 cert92
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last92 : (⟨620544,50653⟩ : Px).sound := sound92 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t93 : List Px := [⟨622592,50805⟩,⟨624640,50958⟩,⟨626688,51101⟩,⟨628736,51245⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert93 : chain ⟨620544,50653⟩ t93 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound93 : ∀ r ∈ t93, r.sound := chain_sound last92 cert93
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last93 : (⟨628736,51245⟩ : Px).sound := sound93 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t94 : List Px := [⟨629978,51339⟩,⟨630784,51392⟩,⟨631088,51412⟩,⟨632204,51503⟩,⟨632205,51503⟩,⟨632832,51552⟩,⟨634880,51709⟩,⟨636928,51863⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert94 : chain ⟨628736,51245⟩ t94 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound94 : ∀ r ∈ t94, r.sound := chain_sound last93 cert94
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last94 : (⟨636928,51863⟩ : Px).sound := sound94 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t95 : List Px := [⟨638976,51999⟩,⟨641024,52151⟩,⟨643072,52297⟩,⟨645120,52458⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert95 : chain ⟨636928,51863⟩ t95 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound95 : ∀ r ∈ t95, r.sound := chain_sound last94 cert95
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last95 : (⟨645120,52458⟩ : Px).sound := sound95 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t96 : List Px := [⟨645728,52502⟩,⟨646865,52581⟩,⟨647168,52609⟩,⟨648009,52675⟩,⟨648010,52675⟩,⟨649216,52763⟩,⟨651264,52915⟩,⟨653312,53068⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert96 : chain ⟨645120,52458⟩ t96 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound96 : ∀ r ∈ t96, r.sound := chain_sound last95 cert96
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last96 : (⟨653312,53068⟩ : Px).sound := sound96 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t97 : List Px := [⟨655360,53228⟩,⟨657408,53371⟩,⟨659456,53520⟩,⟨661504,53684⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert97 : chain ⟨653312,53068⟩ t97 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound97 : ∀ r ∈ t97, r.sound := chain_sound last96 cert97
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last97 : (⟨661504,53684⟩ : Px).sound := sound97 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t98 : List Px := [⟨661871,53703⟩,⟨663037,53795⟩,⟨663552,53828⟩,⟨664209,53885⟩,⟨664210,53885⟩,⟨665600,53995⟩,⟨667648,54141⟩,⟨669696,54286⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert98 : chain ⟨661504,53684⟩ t98 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound98 : ∀ r ∈ t98, r.sound := chain_sound last97 cert98
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last98 : (⟨669696,54286⟩ : Px).sound := sound98 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t99 : List Px := [⟨671744,54439⟩,⟨673792,54600⟩,⟨675840,54748⟩,⟨677888,54892⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert99 : chain ⟨669696,54286⟩ t99 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound99 : ∀ r ∈ t99, r.sound := chain_sound last98 cert99
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last99 : (⟨677888,54892⟩ : Px).sound := sound99 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t100 : List Px := [⟨678417,54929⟩,⟨679612,55027⟩,⟨679936,55056⟩,⟨680814,55125⟩,⟨680815,55125⟩,⟨681984,55215⟩,⟨684032,55362⟩,⟨686080,55515⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert100 : chain ⟨677888,54892⟩ t100 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound100 : ∀ r ∈ t100, r.sound := chain_sound last99 cert100
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last100 : (⟨686080,55515⟩ : Px).sound := sound100 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t101 : List Px := [⟨688128,55672⟩,⟨690176,55825⟩,⟨692224,55969⟩,⟨694272,56122⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert101 : chain ⟨686080,55515⟩ t101 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound101 : ∀ r ∈ t101, r.sound := chain_sound last100 cert101
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last101 : (⟨694272,56122⟩ : Px).sound := sound101 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t102 : List Px := [⟨695378,56212⟩,⟨696320,56277⟩,⟨696602,56298⟩,⟨697834,56397⟩,⟨697835,56397⟩,⟨698368,56432⟩,⟨700416,56576⟩,⟨702464,56728⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert102 : chain ⟨694272,56122⟩ t102 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound102 : ∀ r ∈ t102, r.sound := chain_sound last101 cert102
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last102 : (⟨702464,56728⟩ : Px).sound := sound102 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t103 : List Px := [⟨704512,56884⟩,⟨706560,57041⟩,⟨708608,57205⟩,⟨710656,57356⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert103 : chain ⟨702464,56728⟩ t103 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound103 : ∀ r ∈ t103, r.sound := chain_sound last102 cert103
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last103 : (⟨710656,57356⟩ : Px).sound := sound103 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t104 : List Px := [⟨712704,57510⟩,⟨712762,57513⟩,⟨714017,57605⟩,⟨714752,57649⟩,⟨715279,57693⟩,⟨715280,57693⟩,⟨716800,57808⟩,⟨718848,57946⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert104 : chain ⟨710656,57356⟩ t104 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound104 : ∀ r ∈ t104, r.sound := chain_sound last103 cert104
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last104 : (⟨718848,57946⟩ : Px).sound := sound104 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t105 : List Px := [⟨720896,58096⟩,⟨722944,58253⟩,⟨724992,58417⟩,⟨727040,58567⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert105 : chain ⟨718848,57946⟩ t105 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound105 : ∀ r ∈ t105, r.sound := chain_sound last104 cert105
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last105 : (⟨727040,58567⟩ : Px).sound := sound105 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t106 : List Px := [⟨729088,58720⟩,⟨730581,58823⟩,⟨731136,58865⟩,⟨731867,58923⟩,⟨733161,59017⟩,⟨733162,59017⟩,⟨733184,59019⟩,⟨735232,59175⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert106 : chain ⟨727040,58567⟩ t106 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound106 : ∀ r ∈ t106, r.sound := chain_sound last105 cert106
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last106 : (⟨735232,59175⟩ : Px).sound := sound106 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t107 : List Px := [⟨737280,59323⟩,⟨739328,59479⟩,⟨741376,59627⟩,⟨743424,59778⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert107 : chain ⟨735232,59175⟩ t107 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound107 : ∀ r ∈ t107, r.sound := chain_sound last106 cert107
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last107 : (⟨743424,59778⟩ : Px).sound := sound107 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t108 : List Px := [⟨745472,59906⟩,⟨747520,60053⟩,⟨748845,60154⟩,⟨749568,60209⟩,⟨750164,60253⟩,⟨751490,60350⟩,⟨751491,60350⟩,⟨751616,60357⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert108 : chain ⟨743424,59778⟩ t108 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound108 : ∀ r ∈ t108, r.sound := chain_sound last107 cert108
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last108 : (⟨751616,60357⟩ : Px).sound := sound108 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t109 : List Px := [⟨753664,60509⟩,⟨755712,60669⟩,⟨757760,60807⟩,⟨759808,60966⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert109 : chain ⟨751616,60357⟩ t109 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound109 : ∀ r ∈ t109, r.sound := chain_sound last108 cert109
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last109 : (⟨759808,60966⟩ : Px).sound := sound109 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t110 : List Px := [⟨761856,61124⟩,⟨763904,61273⟩,⟨765952,61432⟩,⟨767566,61553⟩,⟨768000,61582⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert110 : chain ⟨759808,60966⟩ t110 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound110 : ∀ r ∈ t110, r.sound := chain_sound last109 cert110
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last110 : (⟨768000,61582⟩ : Px).sound := sound110 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t111 : List Px := [⟨768918,61653⟩,⟨770048,61737⟩,⟨770277,61756⟩,⟨770278,61756⟩,⟨772096,61892⟩,⟨774144,62044⟩,⟨776192,62186⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert111 : chain ⟨768000,61582⟩ t111 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound111 : ∀ r ∈ t111, r.sound := chain_sound last110 cert111
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last111 : (⟨776192,62186⟩ : Px).sound := sound111 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t112 : List Px := [⟨778240,62336⟩,⟨780288,62487⟩,⟨782336,62648⟩,⟨784384,62794⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert112 : chain ⟨776192,62186⟩ t112 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound112 : ∀ r ∈ t112, r.sound := chain_sound last111 cert112
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last112 : (⟨784384,62794⟩ : Px).sound := sound112 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t113 : List Px := [⟨786432,62946⟩,⟨786755,62967⟩,⟨788140,63070⟩,⟨788480,63100⟩,⟨789533,63174⟩,⟨789534,63174⟩,⟨790528,63247⟩,⟨792576,63402⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert113 : chain ⟨784384,62794⟩ t113 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound113 : ∀ r ∈ t113, r.sound := chain_sound last112 cert113
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last113 : (⟨792576,63402⟩ : Px).sound := sound113 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t114 : List Px := [⟨794624,63560⟩,⟨796672,63707⟩,⟨798720,63864⟩,⟨800768,64020⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert114 : chain ⟨792576,63402⟩ t114 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound114 : ∀ r ∈ t114, r.sound := chain_sound last113 cert114
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last114 : (⟨800768,64020⟩ : Px).sound := sound114 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t115 : List Px := [⟨802816,64162⟩,⟨804864,64307⟩,⟨806424,64432⟩,⟨806912,64459⟩,⟨807844,64525⟩,⟨808960,64601⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert115 : chain ⟨800768,64020⟩ t115 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound115 : ∀ r ∈ t115, r.sound := chain_sound last114 cert115
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last115 : (⟨808960,64601⟩ : Px).sound := sound115 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t116 : List Px := [⟨809271,64626⟩,⟨809272,64626⟩,⟨811008,64761⟩,⟨813056,64907⟩,⟨815104,65057⟩,⟨817152,65210⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert116 : chain ⟨808960,64601⟩ t116 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound116 : ∀ r ∈ t116, r.sound := chain_sound last115 cert116
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last116 : (⟨817152,65210⟩ : Px).sound := sound116 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t117 : List Px := [⟨819200,65348⟩,⟨821248,65511⟩,⟨823296,65668⟩,⟨825344,65826⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert117 : chain ⟨817152,65210⟩ t117 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound117 : ∀ r ∈ t117, r.sound := chain_sound last116 cert117
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last117 : (⟨825344,65826⟩ : Px).sound := sound117 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t118 : List Px := [⟨826585,65920⟩,⟨827392,65978⟩,⟨828040,66028⟩,⟨829440,66119⟩,⟨829502,66124⟩,⟨829503,66124⟩,⟨831488,66270⟩,⟨833536,66433⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert118 : chain ⟨825344,65826⟩ t118 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound118 : ∀ r ∈ t118, r.sound := chain_sound last117 cert118
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last118 : (⟨833536,66433⟩ : Px).sound := sound118 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t119 : List Px := [⟨835584,66570⟩,⟨837632,66719⟩,⟨839680,66867⟩,⟨841728,67013⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert119 : chain ⟨833536,66433⟩ t119 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound119 : ∀ r ∈ t119, r.sound := chain_sound last118 cert119
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last119 : (⟨841728,67013⟩ : Px).sound := sound119 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t120 : List Px := [⟨843776,67166⟩,⟨845824,67312⟩,⟨847249,67420⟩,⟨847872,67463⟩,⟨848741,67525⟩,⟨849920,67610⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert120 : chain ⟨841728,67013⟩ t120 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound120 : ∀ r ∈ t120, r.sound := chain_sound last119 cert120
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last120 : (⟨849920,67610⟩ : Px).sound := sound120 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t121 : List Px := [⟨850239,67637⟩,⟨850240,67637⟩,⟨851968,67763⟩,⟨854016,67904⟩,⟨856064,68052⟩,⟨858112,68209⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert121 : chain ⟨849920,67610⟩ t121 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound121 : ∀ r ∈ t121, r.sound := chain_sound last120 cert121
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last121 : (⟨858112,68209⟩ : Px).sound := sound121 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t122 : List Px := [⟨860160,68356⟩,⟨862208,68511⟩,⟨864256,68662⟩,⟨866304,68818⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert122 : chain ⟨858112,68209⟩ t122 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound122 : ∀ r ∈ t122, r.sound := chain_sound last121 cert122
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last122 : (⟨866304,68818⟩ : Px).sound := sound122 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t123 : List Px := [⟨868352,68970⟩,⟨868430,68976⟩,⟨869959,69093⟩,⟨870400,69126⟩,⟨871495,69199⟩,⟨871496,69199⟩,⟨872448,69274⟩,⟨874496,69410⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert123 : chain ⟨866304,68818⟩ t123 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound123 : ∀ r ∈ t123, r.sound := chain_sound last122 cert123
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last123 : (⟨874496,69410⟩ : Px).sound := sound123 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t124 : List Px := [⟨876544,69571⟩,⟨878592,69713⟩,⟨880640,69872⟩,⟨882688,70021⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert124 : chain ⟨874496,69410⟩ t124 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound124 : ∀ r ∈ t124, r.sound := chain_sound last123 cert124
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last124 : (⟨882688,70021⟩ : Px).sound := sound124 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t125 : List Px := [⟨884736,70169⟩,⟨886784,70322⟩,⟨888832,70474⟩,⟨890141,70566⟩,⟨890880,70612⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert125 : chain ⟨882688,70021⟩ t125 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound125 : ∀ r ∈ t125, r.sound := chain_sound last124 cert125
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last125 : (⟨890880,70612⟩ : Px).sound := sound125 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t126 : List Px := [⟨891708,70679⟩,⟨892928,70767⟩,⟨893282,70797⟩,⟨893283,70797⟩,⟨894976,70917⟩,⟨897024,71065⟩,⟨899072,71217⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert126 : chain ⟨890880,70612⟩ t126 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound126 : ∀ r ∈ t126, r.sound := chain_sound last125 cert126
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last126 : (⟨899072,71217⟩ : Px).sound := sound126 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t127 : List Px := [⟨901120,71357⟩,⟨903168,71501⟩,⟨905216,71654⟩,⟨907264,71806⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert127 : chain ⟨899072,71217⟩ t127 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound127 : ∀ r ∈ t127, r.sound := chain_sound last126 cert127
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last127 : (⟨907264,71806⟩ : Px).sound := sound127 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t128 : List Px := [⟨909312,71971⟩,⟨911360,72123⟩,⟨912394,72194⟩,⟨913408,72262⟩,⟨914001,72294⟩,⟨915456,72399⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert128 : chain ⟨907264,71806⟩ t128 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound128 : ∀ r ∈ t128, r.sound := chain_sound last127 cert128
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last128 : (⟨915456,72399⟩ : Px).sound := sound128 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t129 : List Px := [⟨915614,72411⟩,⟨915615,72411⟩,⟨917504,72547⟩,⟨919552,72702⟩,⟨921600,72848⟩,⟨923648,73004⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert129 : chain ⟨915456,72399⟩ t129 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound129 : ∀ r ∈ t129, r.sound := chain_sound last128 cert129
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last129 : (⟨923648,73004⟩ : Px).sound := sound129 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t130 : List Px := [⟨925696,73166⟩,⟨927744,73309⟩,⟨929792,73460⟩,⟨931840,73597⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert130 : chain ⟨923648,73004⟩ t130 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound130 : ∀ r ∈ t130, r.sound := chain_sound last129 cert130
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last130 : (⟨931840,73597⟩ : Px).sound := sound130 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t131 : List Px := [⟨933888,73747⟩,⟨935204,73853⟩,⟨935936,73903⟩,⟨936851,73966⟩,⟨937984,74046⟩,⟨938504,74086⟩,⟨938505,74086⟩,⟨940032,74191⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert131 : chain ⟨931840,73597⟩ t131 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound131 : ∀ r ∈ t131, r.sound := chain_sound last130 cert131
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last131 : (⟨940032,74191⟩ : Px).sound := sound131 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t132 : List Px := [⟨942080,74349⟩,⟨944128,74495⟩,⟨946176,74640⟩,⟨948224,74782⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert132 : chain ⟨940032,74191⟩ t132 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound132 : ∀ r ∈ t132, r.sound := chain_sound last131 cert132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last132 : (⟨948224,74782⟩ : Px).sound := sound132 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t133 : List Px := [⟨950272,74928⟩,⟨952320,75080⟩,⟨954368,75224⟩,⟨956416,75372⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert133 : chain ⟨948224,74782⟩ t133 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound133 : ∀ r ∈ t133, r.sound := chain_sound last132 cert133
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last133 : (⟨956416,75372⟩ : Px).sound := sound133 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t134 : List Px := [⟨958464,75507⟩,⟨958584,75519⟩,⟨960272,75638⟩,⟨960512,75652⟩,⟨961966,75770⟩,⟨961967,75770⟩,⟨962560,75810⟩,⟨964608,75964⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert134 : chain ⟨956416,75372⟩ t134 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound134 : ∀ r ∈ t134, r.sound := chain_sound last133 cert134
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last134 : (⟨964608,75964⟩ : Px).sound := sound134 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t135 : List Px := [⟨966656,76114⟩,⟨968704,76258⟩,⟨970752,76401⟩,⟨972800,76565⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert135 : chain ⟨964608,75964⟩ t135 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound135 : ∀ r ∈ t135, r.sound := chain_sound last134 cert135
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last135 : (⟨972800,76565⟩ : Px).sound := sound135 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t136 : List Px := [⟨974848,76708⟩,⟨976896,76856⟩,⟨978944,76999⟩,⟨980992,77133⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert136 : chain ⟨972800,76565⟩ t136 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound136 : ∀ r ∈ t136, r.sound := chain_sound last135 cert136
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last136 : (⟨980992,77133⟩ : Px).sound := sound136 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t137 : List Px := [⟨982549,77244⟩,⟨983040,77279⟩,⟨984278,77365⟩,⟨985088,77426⟩,⟨986015,77495⟩,⟨986016,77495⟩,⟨987136,77584⟩,⟨989184,77715⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert137 : chain ⟨980992,77133⟩ t137 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound137 : ∀ r ∈ t137, r.sound := chain_sound last136 cert137
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last137 : (⟨989184,77715⟩ : Px).sound := sound137 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t138 : List Px := [⟨991232,77869⟩,⟨993280,78013⟩,⟨995328,78155⟩,⟨997376,78314⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert138 : chain ⟨989184,77715⟩ t138 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound138 : ∀ r ∈ t138, r.sound := chain_sound last137 cert138
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last138 : (⟨997376,78314⟩ : Px).sound := sound138 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t139 : List Px := [⟨999424,78460⟩,⟨1001472,78613⟩,⟨1003520,78769⟩,⟨1005568,78914⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert139 : chain ⟨997376,78314⟩ t139 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound139 : ∀ r ∈ t139, r.sound := chain_sound last138 cert139
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last139 : (⟨1005568,78914⟩ : Px).sound := sound139 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t140 : List Px := [⟨1007112,79028⟩,⟨1007616,79063⟩,⟨1008885,79166⟩,⟨1009664,79230⟩,⟨1010665,79289⟩,⟨1010666,79289⟩,⟨1011712,79368⟩,⟨1013760,79519⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert140 : chain ⟨1005568,78914⟩ t140 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound140 : ∀ r ∈ t140, r.sound := chain_sound last139 cert140
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last140 : (⟨1013760,79519⟩ : Px).sound := sound140 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t141 : List Px := [⟨1015808,79667⟩,⟨1017856,79818⟩,⟨1019904,79968⟩,⟨1021952,80120⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert141 : chain ⟨1013760,79519⟩ t141 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound141 : ∀ r ∈ t141, r.sound := chain_sound last140 cert141
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last141 : (⟨1021952,80120⟩ : Px).sound := sound141 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t142 : List Px := [⟨1024000,80265⟩,⟨1026048,80418⟩,⟨1028096,80563⟩,⟨1030144,80715⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert142 : chain ⟨1021952,80120⟩ t142 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound142 : ∀ r ∈ t142, r.sound := chain_sound last141 cert142
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last142 : (⟨1030144,80715⟩ : Px).sound := sound142 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t143 : List Px := [⟨1032192,80844⟩,⟨1032290,80850⟩,⟨1034107,80989⟩,⟨1034240,81003⟩,⟨1035931,81121⟩,⟨1035932,81121⟩,⟨1036288,81150⟩,⟨1038336,81297⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert143 : chain ⟨1030144,80715⟩ t143 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound143 : ∀ r ∈ t143, r.sound := chain_sound last142 cert143
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last143 : (⟨1038336,81297⟩ : Px).sound := sound143 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t144 : List Px := [⟨1040384,81432⟩,⟨1042432,81587⟩,⟨1044480,81737⟩,⟨1046528,81880⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert144 : chain ⟨1038336,81297⟩ t144 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound144 : ∀ r ∈ t144, r.sound := chain_sound last143 cert144
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last144 : (⟨1046528,81880⟩ : Px).sound := sound144 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t145 : List Px := [⟨1048575,82025⟩,⟨1048576,82025⟩,⟨1050624,82174⟩,⟨1052672,82314⟩,⟨1054720,82460⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert145 : chain ⟨1046528,81880⟩ t145 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound145 : ∀ r ∈ t145, r.sound := chain_sound last144 cert145
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last145 : (⟨1054720,82460⟩ : Px).sound := sound145 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t146 : List Px := [⟨1056767,82604⟩,⟨1056768,82604⟩,⟨1058816,82753⟩,⟨1059959,82832⟩,⟨1060864,82894⟩,⟨1061829,82961⟩,⟨1061830,82961⟩,⟨1062912,83026⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert146 : chain ⟨1054720,82460⟩ t146 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound146 : ∀ r ∈ t146, r.sound := chain_sound last145 cert146
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last146 : (⟨1062912,83026⟩ : Px).sound := sound146 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t147 : List Px := [⟨1064959,83184⟩,⟨1064960,83184⟩,⟨1067008,83326⟩,⟨1069056,83478⟩,⟨1071104,83627⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert147 : chain ⟨1062912,83026⟩ t147 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound147 : ∀ r ∈ t147, r.sound := chain_sound last146 cert147
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last147 : (⟨1071104,83627⟩ : Px).sound := sound147 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t148 : List Px := [⟨1073151,83772⟩,⟨1073152,83772⟩,⟨1075200,83924⟩,⟨1077248,84073⟩,⟨1079296,84213⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert148 : chain ⟨1071104,83627⟩ t148 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound148 : ∀ r ∈ t148, r.sound := chain_sound last147 cert148
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last148 : (⟨1079296,84213⟩ : Px).sound := sound148 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t149 : List Px := [⟨1081343,84379⟩,⟨1081344,84379⟩,⟨1083392,84523⟩,⟨1085440,84665⟩,⟨1086458,84738⟩,⟨1087488,84807⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert149 : chain ⟨1079296,84213⟩ t149 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound149 : ∀ r ∈ t149, r.sound := chain_sound last148 cert149
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last149 : (⟨1087488,84807⟩ : Px).sound := sound149 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t150 : List Px := [⟨1088374,84868⟩,⟨1088375,84868⟩,⟨1089535,84953⟩,⟨1089536,84953⟩,⟨1091584,85102⟩,⟨1093632,85251⟩,⟨1095680,85411⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert150 : chain ⟨1087488,84807⟩ t150 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound150 : ∀ r ∈ t150, r.sound := chain_sound last149 cert150
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last150 : (⟨1095680,85411⟩ : Px).sound := sound150 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t151 : List Px := [⟨1097727,85557⟩,⟨1097728,85557⟩,⟨1099776,85699⟩,⟨1101824,85846⟩,⟨1103872,85995⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert151 : chain ⟨1095680,85411⟩ t151 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound151 : ∀ r ∈ t151, r.sound := chain_sound last150 cert151
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last151 : (⟨1103872,85995⟩ : Px).sound := sound151 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t152 : List Px := [⟨1105919,86152⟩,⟨1105920,86152⟩,⟨1107968,86298⟩,⟨1110016,86452⟩,⟨1112064,86605⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert152 : chain ⟨1103872,85995⟩ t152 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound152 : ∀ r ∈ t152, r.sound := chain_sound last151 cert152
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last152 : (⟨1112064,86605⟩ : Px).sound := sound152 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t153 : List Px := [⟨1113619,86723⟩,⟨1114111,86756⟩,⟨1114112,86756⟩,⟨1115583,86867⟩,⟨1115584,86867⟩,⟨1116160,86901⟩,⟨1118208,87054⟩,⟨1120256,87181⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert153 : chain ⟨1112064,86605⟩ t153 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound153 : ∀ r ∈ t153, r.sound := chain_sound last152 cert153
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last153 : (⟨1120256,87181⟩ : Px).sound := sound153 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t154 : List Px := [⟨1122303,87337⟩,⟨1122304,87337⟩,⟨1124352,87476⟩,⟨1126400,87616⟩,⟨1128448,87764⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert154 : chain ⟨1120256,87181⟩ t154 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound154 : ∀ r ∈ t154, r.sound := chain_sound last153 cert154
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last154 : (⟨1128448,87764⟩ : Px).sound := sound154 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t155 : List Px := [⟨1130495,87917⟩,⟨1130496,87917⟩,⟨1132544,88067⟩,⟨1134592,88221⟩,⟨1136640,88371⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert155 : chain ⟨1128448,87764⟩ t155 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound155 : ∀ r ∈ t155, r.sound := chain_sound last154 cert155
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last155 : (⟨1136640,88371⟩ : Px).sound := sound155 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t156 : List Px := [⟨1138687,88507⟩,⟨1138688,88507⟩,⟨1140736,88651⟩,⟨1141460,88710⟩,⟨1142784,88795⟩,⟨1143472,88845⟩,⟨1143473,88846⟩,⟨1144832,88938⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert156 : chain ⟨1136640,88371⟩ t156 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound156 : ∀ r ∈ t156, r.sound := chain_sound last155 cert156
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last156 : (⟨1144832,88938⟩ : Px).sound := sound156 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t157 : List Px := [⟨1146879,89082⟩,⟨1146880,89082⟩,⟨1148928,89221⟩,⟨1150976,89378⟩,⟨1153024,89522⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert157 : chain ⟨1144832,88938⟩ t157 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound157 : ∀ r ∈ t157, r.sound := chain_sound last156 cert157
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last157 : (⟨1153024,89522⟩ : Px).sound := sound157 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t158 : List Px := [⟨1155071,89667⟩,⟨1155072,89667⟩,⟨1157120,89820⟩,⟨1159168,89975⟩,⟨1161216,90117⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert158 : chain ⟨1153024,89522⟩ t158 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound158 : ∀ r ∈ t158, r.sound := chain_sound last157 cert158
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last158 : (⟨1161216,90117⟩ : Px).sound := sound158 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t159 : List Px := [⟨1163263,90288⟩,⟨1163264,90288⟩,⟨1165312,90437⟩,⟨1167360,90580⟩,⟨1169408,90726⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert159 : chain ⟨1161216,90117⟩ t159 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound159 : ∀ r ∈ t159, r.sound := chain_sound last158 cert159
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last159 : (⟨1169408,90726⟩ : Px).sound := sound159 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t160 : List Px := [⟨1169996,90764⟩,⟨1171455,90871⟩,⟨1171456,90871⟩,⟨1172058,90916⟩,⟨1172059,90916⟩,⟨1173504,91010⟩,⟨1175552,91155⟩,⟨1177600,91305⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert160 : chain ⟨1169408,90726⟩ t160 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound160 : ∀ r ∈ t160, r.sound := chain_sound last159 cert160
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last160 : (⟨1177600,91305⟩ : Px).sound := sound160 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t161 : List Px := [⟨1179647,91465⟩,⟨1179648,91465⟩,⟨1181696,91620⟩,⟨1183744,91767⟩,⟨1185792,91921⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert161 : chain ⟨1177600,91305⟩ t161 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound161 : ∀ r ∈ t161, r.sound := chain_sound last160 cert161
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last161 : (⟨1185792,91921⟩ : Px).sound := sound161 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t162 : List Px := [⟨1187839,92066⟩,⟨1187840,92066⟩,⟨1189888,92217⟩,⟨1191936,92361⟩,⟨1193984,92514⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert162 : chain ⟨1185792,91921⟩ t162 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound162 : ∀ r ∈ t162, r.sound := chain_sound last161 cert162
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last162 : (⟨1193984,92514⟩ : Px).sound := sound162 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t163 : List Px := [⟨1196031,92654⟩,⟨1196032,92654⟩,⟨1198080,92800⟩,⟨1199246,92878⟩,⟨1200128,92943⟩,⟨1201359,93032⟩,⟨1201360,93032⟩,⟨1202176,93085⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert163 : chain ⟨1193984,92514⟩ t163 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound163 : ∀ r ∈ t163, r.sound := chain_sound last162 cert163
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last163 : (⟨1202176,93085⟩ : Px).sound := sound163 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t164 : List Px := [⟨1204223,93230⟩,⟨1204224,93230⟩,⟨1206272,93364⟩,⟨1208320,93503⟩,⟨1210368,93638⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert164 : chain ⟨1202176,93085⟩ t164 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound164 : ∀ r ∈ t164, r.sound := chain_sound last163 cert164
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last164 : (⟨1210368,93638⟩ : Px).sound := sound164 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t165 : List Px := [⟨1212415,93794⟩,⟨1212416,93794⟩,⟨1214464,93951⟩,⟨1216512,94092⟩,⟨1218560,94247⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert165 : chain ⟨1210368,93638⟩ t165 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound165 : ∀ r ∈ t165, r.sound := chain_sound last164 cert165
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last165 : (⟨1218560,94247⟩ : Px).sound := sound165 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t166 : List Px := [⟨1220607,94388⟩,⟨1220608,94388⟩,⟨1222656,94529⟩,⟨1224704,94671⟩,⟨1226752,94826⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert166 : chain ⟨1218560,94247⟩ t166 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound166 : ∀ r ∈ t166, r.sound := chain_sound last165 cert166
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last166 : (⟨1226752,94826⟩ : Px).sound := sound166 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t167 : List Px := [⟨1228799,94964⟩,⟨1228800,94964⟩,⟨1229227,94997⟩,⟨1230848,95106⟩,⟨1231393,95153⟩,⟨1231394,95153⟩,⟨1232896,95255⟩,⟨1234944,95385⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert167 : chain ⟨1226752,94826⟩ t167 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound167 : ∀ r ∈ t167, r.sound := chain_sound last166 cert167
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last167 : (⟨1234944,95385⟩ : Px).sound := sound167 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t168 : List Px := [⟨1236991,95521⟩,⟨1236992,95521⟩,⟨1239040,95674⟩,⟨1241088,95821⟩,⟨1243136,95960⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert168 : chain ⟨1234944,95385⟩ t168 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound168 : ∀ r ∈ t168, r.sound := chain_sound last167 cert168
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last168 : (⟨1243136,95960⟩ : Px).sound := sound168 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t169 : List Px := [⟨1245183,96113⟩,⟨1245184,96113⟩,⟨1247232,96259⟩,⟨1249280,96416⟩,⟨1251328,96560⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert169 : chain ⟨1243136,95960⟩ t169 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound169 : ∀ r ∈ t169, r.sound := chain_sound last168 cert169
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last169 : (⟨1251328,96560⟩ : Px).sound := sound169 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t170 : List Px := [⟨1253375,96693⟩,⟨1253376,96693⟩,⟨1255424,96852⟩,⟨1257472,96996⟩,⟨1259520,97147⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert170 : chain ⟨1251328,96560⟩ t170 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound170 : ∀ r ∈ t170, r.sound := chain_sound last169 cert170
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last170 : (⟨1259520,97147⟩ : Px).sound := sound170 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t171 : List Px := [⟨1259957,97180⟩,⟨1261567,97291⟩,⟨1261568,97291⟩,⟨1262177,97333⟩,⟨1262178,97333⟩,⟨1263616,97441⟩,⟨1265664,97588⟩,⟨1267712,97739⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert171 : chain ⟨1259520,97147⟩ t171 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound171 : ∀ r ∈ t171, r.sound := chain_sound last170 cert171
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last171 : (⟨1267712,97739⟩ : Px).sound := sound171 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t172 : List Px := [⟨1269759,97887⟩,⟨1269760,97887⟩,⟨1271808,98038⟩,⟨1273856,98187⟩,⟨1275904,98319⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert172 : chain ⟨1267712,97739⟩ t172 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound172 : ∀ r ∈ t172, r.sound := chain_sound last171 cert172
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last172 : (⟨1275904,98319⟩ : Px).sound := sound172 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t173 : List Px := [⟨1277951,98460⟩,⟨1277952,98460⟩,⟨1280000,98610⟩,⟨1282048,98751⟩,⟨1284096,98898⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert173 : chain ⟨1275904,98319⟩ t173 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound173 : ∀ r ∈ t173, r.sound := chain_sound last172 cert173
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last173 : (⟨1284096,98898⟩ : Px).sound := sound173 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t174 : List Px := [⟨1286143,99045⟩,⟨1286144,99045⟩,⟨1288192,99203⟩,⟨1290240,99349⟩,⟨1291456,99431⟩,⟨1292288,99483⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert174 : chain ⟨1284096,98898⟩ t174 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound174 : ∀ r ∈ t174, r.sound := chain_sound last173 cert174
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last174 : (⟨1292288,99483⟩ : Px).sound := sound174 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t175 : List Px := [⟨1293731,99582⟩,⟨1293732,99582⟩,⟨1294335,99627⟩,⟨1294336,99627⟩,⟨1296384,99767⟩,⟨1298432,99915⟩,⟨1300480,100058⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert175 : chain ⟨1292288,99483⟩ t175 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound175 : ∀ r ∈ t175, r.sound := chain_sound last174 cert175
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last175 : (⟨1300480,100058⟩ : Px).sound := sound175 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t176 : List Px := [⟨1302527,100205⟩,⟨1302528,100205⟩,⟨1304576,100352⟩,⟨1306624,100493⟩,⟨1308672,100635⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert176 : chain ⟨1300480,100058⟩ t176 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound176 : ∀ r ∈ t176, r.sound := chain_sound last175 cert176
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last176 : (⟨1308672,100635⟩ : Px).sound := sound176 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t177 : List Px := [⟨1310719,100786⟩,⟨1310720,100786⟩,⟨1312768,100929⟩,⟨1314816,101066⟩,⟨1316864,101209⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert177 : chain ⟨1308672,100635⟩ t177 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound177 : ∀ r ∈ t177, r.sound := chain_sound last176 cert177
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last177 : (⟨1316864,101209⟩ : Px).sound := sound177 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t178 : List Px := [⟨1318911,101361⟩,⟨1318912,101361⟩,⟨1320960,101495⟩,⟨1323008,101663⟩,⟨1323742,101718⟩,⟨1325056,101806⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert178 : chain ⟨1316864,101209⟩ t178 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound178 : ∀ r ∈ t178, r.sound := chain_sound last177 cert178
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last178 : (⟨1325056,101806⟩ : Px).sound := sound178 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t179 : List Px := [⟨1326074,101874⟩,⟨1326075,101874⟩,⟨1327103,101953⟩,⟨1327104,101953⟩,⟨1329152,102090⟩,⟨1331200,102222⟩,⟨1333248,102375⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert179 : chain ⟨1325056,101806⟩ t179 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound179 : ∀ r ∈ t179, r.sound := chain_sound last178 cert179
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last179 : (⟨1333248,102375⟩ : Px).sound := sound179 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t180 : List Px := [⟨1335295,102512⟩,⟨1335296,102512⟩,⟨1337344,102659⟩,⟨1339392,102808⟩,⟨1341440,102955⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert180 : chain ⟨1333248,102375⟩ t180 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound180 : ∀ r ∈ t180, r.sound := chain_sound last179 cert180
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last180 : (⟨1341440,102955⟩ : Px).sound := sound180 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t181 : List Px := [⟨1343487,103109⟩,⟨1343488,103109⟩,⟨1345536,103247⟩,⟨1347584,103388⟩,⟨1349632,103520⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert181 : chain ⟨1341440,102955⟩ t181 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound181 : ∀ r ∈ t181, r.sound := chain_sound last180 cert181
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last181 : (⟨1349632,103520⟩ : Px).sound := sound181 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t182 : List Px := [⟨1351679,103670⟩,⟨1351680,103670⟩,⟨1353728,103812⟩,⟨1355776,103960⟩,⟨1356835,104045⟩,⟨1357824,104104⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert182 : chain ⟨1349632,103520⟩ t182 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound182 : ∀ r ∈ t182, r.sound := chain_sound last181 cert182
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last182 : (⟨1357824,104104⟩ : Px).sound := sound182 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t183 : List Px := [⟨1359225,104204⟩,⟨1359226,104204⟩,⟨1359871,104248⟩,⟨1359872,104248⟩,⟨1361920,104396⟩,⟨1363968,104543⟩,⟨1366016,104682⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert183 : chain ⟨1357824,104104⟩ t183 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound183 : ∀ r ∈ t183, r.sound := chain_sound last182 cert183
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last183 : (⟨1366016,104682⟩ : Px).sound := sound183 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t184 : List Px := [⟨1368063,104826⟩,⟨1368064,104826⟩,⟨1370112,104978⟩,⟨1372160,105118⟩,⟨1374208,105256⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert184 : chain ⟨1366016,104682⟩ t184 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound184 : ∀ r ∈ t184, r.sound := chain_sound last183 cert184
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last184 : (⟨1374208,105256⟩ : Px).sound := sound184 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t185 : List Px := [⟨1376255,105407⟩,⟨1376256,105407⟩,⟨1378304,105564⟩,⟨1380352,105715⟩,⟨1382400,105862⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert185 : chain ⟨1374208,105256⟩ t185 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound185 : ∀ r ∈ t185, r.sound := chain_sound last184 cert185
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last185 : (⟨1382400,105862⟩ : Px).sound := sound185 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t186 : List Px := [⟨1384447,105991⟩,⟨1384448,105991⟩,⟨1386496,106144⟩,⟨1388544,106286⟩,⟨1390592,106425⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert186 : chain ⟨1382400,105862⟩ t186 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound186 : ∀ r ∈ t186, r.sound := chain_sound last185 cert186
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last186 : (⟨1390592,106425⟩ : Px).sound := sound186 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t187 : List Px := [⟨1390756,106439⟩,⟨1392639,106565⟩,⟨1392640,106565⟩,⟨1393205,106605⟩,⟨1393206,106605⟩,⟨1394688,106714⟩,⟨1396736,106870⟩,⟨1398784,107033⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert187 : chain ⟨1390592,106425⟩ t187 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound187 : ∀ r ∈ t187, r.sound := chain_sound last186 cert187
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last187 : (⟨1398784,107033⟩ : Px).sound := sound187 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t188 : List Px := [⟨1400831,107179⟩,⟨1400832,107179⟩,⟨1402880,107316⟩,⟨1404928,107454⟩,⟨1406976,107590⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert188 : chain ⟨1398784,107033⟩ t188 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound188 : ∀ r ∈ t188, r.sound := chain_sound last187 cert188
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last188 : (⟨1406976,107590⟩ : Px).sound := sound188 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t189 : List Px := [⟨1409023,107738⟩,⟨1409024,107738⟩,⟨1411072,107886⟩,⟨1413120,108040⟩,⟨1415168,108163⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert189 : chain ⟨1406976,107590⟩ t189 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound189 : ∀ r ∈ t189, r.sound := chain_sound last188 cert189
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last189 : (⟨1415168,108163⟩ : Px).sound := sound189 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t190 : List Px := [⟨1417215,108293⟩,⟨1417216,108293⟩,⟨1419264,108435⟩,⟨1421312,108580⟩,⟨1423360,108720⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert190 : chain ⟨1415168,108163⟩ t190 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound190 : ∀ r ∈ t190, r.sound := chain_sound last189 cert190
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last190 : (⟨1423360,108720⟩ : Px).sound := sound190 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t191 : List Px := [⟨1425407,108870⟩,⟨1425408,108870⟩,⟨1425524,108880⟩,⟨1427456,109026⟩,⟨1428035,109067⟩,⟨1428036,109067⟩,⟨1429504,109162⟩,⟨1431552,109316⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert191 : chain ⟨1423360,108720⟩ t191 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound191 : ∀ r ∈ t191, r.sound := chain_sound last190 cert191
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last191 : (⟨1431552,109316⟩ : Px).sound := sound191 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t192 : List Px := [⟨1433599,109464⟩,⟨1433600,109464⟩,⟨1435648,109623⟩,⟨1437696,109764⟩,⟨1439744,109913⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert192 : chain ⟨1431552,109316⟩ t192 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound192 : ∀ r ∈ t192, r.sound := chain_sound last191 cert192
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last192 : (⟨1439744,109913⟩ : Px).sound := sound192 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t193 : List Px := [⟨1441791,110056⟩,⟨1441792,110056⟩,⟨1443840,110195⟩,⟨1445888,110337⟩,⟨1447936,110489⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert193 : chain ⟨1439744,109913⟩ t193 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound193 : ∀ r ∈ t193, r.sound := chain_sound last192 cert193
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last193 : (⟨1447936,110489⟩ : Px).sound := sound193 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t194 : List Px := [⟨1449983,110630⟩,⟨1449984,110630⟩,⟨1452032,110769⟩,⟨1454080,110918⟩,⟨1456128,111078⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert194 : chain ⟨1447936,110489⟩ t194 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound194 : ∀ r ∈ t194, r.sound := chain_sound last193 cert194
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last194 : (⟨1456128,111078⟩ : Px).sound := sound194 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t195 : List Px := [⟨1458175,111213⟩,⟨1458176,111213⟩,⟨1460224,111353⟩,⟨1461162,111414⟩,⟨1462272,111505⟩,⟨1463735,111607⟩,⟨1463736,111607⟩,⟨1464320,111652⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert195 : chain ⟨1456128,111078⟩ t195 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound195 : ∀ r ∈ t195, r.sound := chain_sound last194 cert195
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last195 : (⟨1464320,111652⟩ : Px).sound := sound195 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t196 : List Px := [⟨1466367,111800⟩,⟨1466368,111800⟩,⟨1468416,111928⟩,⟨1470464,112075⟩,⟨1472512,112216⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert196 : chain ⟨1464320,111652⟩ t196 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound196 : ∀ r ∈ t196, r.sound := chain_sound last195 cert196
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last196 : (⟨1472512,112216⟩ : Px).sound := sound196 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t197 : List Px := [⟨1474559,112363⟩,⟨1474560,112363⟩,⟨1476608,112491⟩,⟨1478656,112648⟩,⟨1480704,112802⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert197 : chain ⟨1472512,112216⟩ t197 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound197 : ∀ r ∈ t197, r.sound := chain_sound last196 cert197
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last197 : (⟨1480704,112802⟩ : Px).sound := sound197 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t198 : List Px := [⟨1482751,112944⟩,⟨1482752,112944⟩,⟨1484800,113094⟩,⟨1486848,113231⟩,⟨1488896,113371⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert198 : chain ⟨1480704,112802⟩ t198 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound198 : ∀ r ∈ t198, r.sound := chain_sound last197 cert198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last198 : (⟨1488896,113371⟩ : Px).sound := sound198 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t199 : List Px := [⟨1490943,113528⟩,⟨1490944,113528⟩,⟨1492992,113674⟩,⟨1495040,113827⟩,⟨1497088,113967⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert199 : chain ⟨1488896,113371⟩ t199 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound199 : ∀ r ∈ t199, r.sound := chain_sound last198 cert199
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last199 : (⟨1497088,113967⟩ : Px).sound := sound199 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t200 : List Px := [⟨1497691,114009⟩,⟨1499135,114100⟩,⟨1499136,114100⟩,⟨1500328,114178⟩,⟨1500329,114178⟩,⟨1501184,114246⟩,⟨1503232,114390⟩,⟨1505280,114552⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert200 : chain ⟨1497088,113967⟩ t200 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound200 : ∀ r ∈ t200, r.sound := chain_sound last199 cert200
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last200 : (⟨1505280,114552⟩ : Px).sound := sound200 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t201 : List Px := [⟨1507327,114700⟩,⟨1507328,114700⟩,⟨1509376,114843⟩,⟨1511424,114992⟩,⟨1513472,115136⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert201 : chain ⟨1505280,114552⟩ t201 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound201 : ∀ r ∈ t201, r.sound := chain_sound last200 cert201
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last201 : (⟨1513472,115136⟩ : Px).sound := sound201 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t202 : List Px := [⟨1515519,115273⟩,⟨1515520,115273⟩,⟨1517568,115420⟩,⟨1519616,115562⟩,⟨1521664,115700⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert202 : chain ⟨1513472,115136⟩ t202 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound202 : ∀ r ∈ t202, r.sound := chain_sound last201 cert202
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last202 : (⟨1521664,115700⟩ : Px).sound := sound202 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t203 : List Px := [⟨1523711,115842⟩,⟨1523712,115842⟩,⟨1525760,115990⟩,⟨1527808,116124⟩,⟨1529856,116267⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert203 : chain ⟨1521664,115700⟩ t203 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound203 : ∀ r ∈ t203, r.sound := chain_sound last202 cert203
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last203 : (⟨1529856,116267⟩ : Px).sound := sound203 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t204 : List Px := [⟨1531903,116400⟩,⟨1531904,116400⟩,⟨1533952,116537⟩,⟨1535133,116617⟩,⟨1536000,116684⟩,⟨1537836,116812⟩,⟨1537837,116812⟩,⟨1538048,116830⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert204 : chain ⟨1529856,116267⟩ t204 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound204 : ∀ r ∈ t204, r.sound := chain_sound last203 cert204
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last204 : (⟨1538048,116830⟩ : Px).sound := sound204 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t205 : List Px := [⟨1540095,116973⟩,⟨1540096,116973⟩,⟨1542144,117120⟩,⟨1544192,117251⟩,⟨1546240,117393⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert205 : chain ⟨1538048,116830⟩ t205 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound205 : ∀ r ∈ t205, r.sound := chain_sound last204 cert205
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last205 : (⟨1546240,117393⟩ : Px).sound := sound205 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t206 : List Px := [⟨1548287,117542⟩,⟨1548288,117542⟩,⟨1550336,117689⟩,⟨1552384,117826⟩,⟨1554432,117972⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert206 : chain ⟨1546240,117393⟩ t206 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound206 : ∀ r ∈ t206, r.sound := chain_sound last205 cert206
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last206 : (⟨1554432,117972⟩ : Px).sound := sound206 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t207 : List Px := [⟨1556479,118120⟩,⟨1556480,118120⟩,⟨1558528,118263⟩,⟨1560576,118415⟩,⟨1562624,118547⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert207 : chain ⟨1554432,117972⟩ t207 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound207 : ∀ r ∈ t207, r.sound := chain_sound last206 cert207
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last207 : (⟨1562624,118547⟩ : Px).sound := sound207 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t208 : List Px := [⟨1564671,118688⟩,⟨1564672,118688⟩,⟨1566720,118834⟩,⟨1568768,118973⟩,⟨1570816,119113⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert208 : chain ⟨1562624,118547⟩ t208 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound208 : ∀ r ∈ t208, r.sound := chain_sound last207 cert208
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last208 : (⟨1570816,119113⟩ : Px).sound := sound208 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t209 : List Px := [⟨1572863,119268⟩,⟨1572864,119268⟩,⟨1573511,119308⟩,⟨1574912,119408⟩,⟨1576281,119503⟩,⟨1576282,119503⟩,⟨1576960,119553⟩,⟨1579008,119686⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert209 : chain ⟨1570816,119113⟩ t209 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound209 : ∀ r ∈ t209, r.sound := chain_sound last208 cert209
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last209 : (⟨1579008,119686⟩ : Px).sound := sound209 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t210 : List Px := [⟨1581055,119833⟩,⟨1581056,119833⟩,⟨1583104,119968⟩,⟨1585152,120114⟩,⟨1587200,120246⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert210 : chain ⟨1579008,119686⟩ t210 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound210 : ∀ r ∈ t210, r.sound := chain_sound last209 cert210
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last210 : (⟨1587200,120246⟩ : Px).sound := sound210 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t211 : List Px := [⟨1589247,120390⟩,⟨1589248,120390⟩,⟨1591296,120535⟩,⟨1593344,120669⟩,⟨1595392,120819⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert211 : chain ⟨1587200,120246⟩ t211 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound211 : ∀ r ∈ t211, r.sound := chain_sound last210 cert211
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last211 : (⟨1595392,120819⟩ : Px).sound := sound211 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t212 : List Px := [⟨1597439,120955⟩,⟨1597440,120955⟩,⟨1599488,121097⟩,⟨1601536,121241⟩,⟨1603584,121401⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert212 : chain ⟨1595392,120819⟩ t212 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound212 : ∀ r ∈ t212, r.sound := chain_sound last211 cert212
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last212 : (⟨1603584,121401⟩ : Px).sound := sound212 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t213 : List Px := [⟨1605631,121550⟩,⟨1605632,121550⟩,⟨1607680,121693⟩,⟨1609728,121827⟩,⟨1611776,121979⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert213 : chain ⟨1603584,121401⟩ t213 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound213 : ∀ r ∈ t213, r.sound := chain_sound last212 cert213
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last213 : (⟨1611776,121979⟩ : Px).sound := sound213 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t214 : List Px := [⟨1612849,122046⟩,⟨1613823,122106⟩,⟨1613824,122106⟩,⟨1615688,122237⟩,⟨1615689,122237⟩,⟨1615872,122252⟩,⟨1617920,122387⟩,⟨1619968,122538⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert214 : chain ⟨1611776,121979⟩ t214 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound214 : ∀ r ∈ t214, r.sound := chain_sound last213 cert214
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last214 : (⟨1619968,122538⟩ : Px).sound := sound214 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t215 : List Px := [⟨1622015,122682⟩,⟨1622016,122682⟩,⟨1624064,122822⟩,⟨1626112,122968⟩,⟨1628160,123122⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert215 : chain ⟨1619968,122538⟩ t215 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound215 : ∀ r ∈ t215, r.sound := chain_sound last214 cert215
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last215 : (⟨1628160,123122⟩ : Px).sound := sound215 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t216 : List Px := [⟨1630207,123265⟩,⟨1630208,123265⟩,⟨1632256,123407⟩,⟨1634304,123563⟩,⟨1636352,123710⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert216 : chain ⟨1628160,123122⟩ t216 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound216 : ∀ r ∈ t216, r.sound := chain_sound last215 cert216
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last216 : (⟨1636352,123710⟩ : Px).sound := sound216 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t217 : List Px := [⟨1638399,123841⟩,⟨1638400,123841⟩,⟨1640448,123971⟩,⟨1642496,124107⟩,⟨1644544,124255⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert217 : chain ⟨1636352,123710⟩ t217 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound217 : ∀ r ∈ t217, r.sound := chain_sound last216 cert217
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last217 : (⟨1644544,124255⟩ : Px).sound := sound217 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t218 : List Px := [⟨1646591,124403⟩,⟨1646592,124403⟩,⟨1648640,124540⟩,⟨1650688,124690⟩,⟨1652736,124818⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert218 : chain ⟨1644544,124255⟩ t218 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound218 : ∀ r ∈ t218, r.sound := chain_sound last217 cert218
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last218 : (⟨1652736,124818⟩ : Px).sound := sound218 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t219 : List Px := [⟨1653170,124859⟩,⟨1654783,124972⟩,⟨1654784,124972⟩,⟨1656080,125073⟩,⟨1656081,125073⟩,⟨1656832,125124⟩,⟨1658880,125261⟩,⟨1660928,125399⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert219 : chain ⟨1652736,124818⟩ t219 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound219 : ∀ r ∈ t219, r.sound := chain_sound last218 cert219
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last219 : (⟨1660928,125399⟩ : Px).sound := sound219 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t220 : List Px := [⟨1662975,125545⟩,⟨1662976,125545⟩,⟨1665024,125672⟩,⟨1667072,125825⟩,⟨1669120,125979⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert220 : chain ⟨1660928,125399⟩ t220 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound220 : ∀ r ∈ t220, r.sound := chain_sound last219 cert220
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last220 : (⟨1669120,125979⟩ : Px).sound := sound220 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t221 : List Px := [⟨1671167,126129⟩,⟨1671168,126129⟩,⟨1673216,126262⟩,⟨1675264,126411⟩,⟨1677312,126556⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert221 : chain ⟨1669120,125979⟩ t221 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound221 : ∀ r ∈ t221, r.sound := chain_sound last220 cert221
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last221 : (⟨1677312,126556⟩ : Px).sound := sound221 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t222 : List Px := [⟨1679359,126711⟩,⟨1679360,126711⟩,⟨1681408,126853⟩,⟨1683456,126986⟩,⟨1685504,127123⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert222 : chain ⟨1677312,126556⟩ t222 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound222 : ∀ r ∈ t222, r.sound := chain_sound last221 cert222
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last222 : (⟨1685504,127123⟩ : Px).sound := sound222 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t223 : List Px := [⟨1687551,127265⟩,⟨1687552,127265⟩,⟨1689600,127400⟩,⟨1691648,127546⟩,⟨1693696,127692⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert223 : chain ⟨1685504,127123⟩ t223 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound223 : ∀ r ∈ t223, r.sound := chain_sound last222 cert223
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last223 : (⟨1693696,127692⟩ : Px).sound := sound223 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t224 : List Px := [⟨1694499,127747⟩,⟨1695743,127829⟩,⟨1695744,127829⟩,⟨1697482,127955⟩,⟨1697483,127955⟩,⟨1697792,127976⟩,⟨1699840,128130⟩,⟨1701888,128282⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert224 : chain ⟨1693696,127692⟩ t224 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound224 : ∀ r ∈ t224, r.sound := chain_sound last223 cert224
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last224 : (⟨1701888,128282⟩ : Px).sound := sound224 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t225 : List Px := [⟨1703935,128413⟩,⟨1703936,128413⟩,⟨1705984,128554⟩,⟨1708032,128697⟩,⟨1710080,128841⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert225 : chain ⟨1701888,128282⟩ t225 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound225 : ∀ r ∈ t225, r.sound := chain_sound last224 cert225
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last225 : (⟨1710080,128841⟩ : Px).sound := sound225 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t226 : List Px := [⟨1712127,128981⟩,⟨1712128,128981⟩,⟨1714176,129117⟩,⟨1716224,129262⟩,⟨1718272,129399⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert226 : chain ⟨1710080,128841⟩ t226 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound226 : ∀ r ∈ t226, r.sound := chain_sound last225 cert226
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last226 : (⟨1718272,129399⟩ : Px).sound := sound226 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t227 : List Px := [⟨1720319,129549⟩,⟨1720320,129549⟩,⟨1722368,129689⟩,⟨1724416,129816⟩,⟨1726464,129964⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert227 : chain ⟨1718272,129399⟩ t227 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound227 : ∀ r ∈ t227, r.sound := chain_sound last226 cert227
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last227 : (⟨1726464,129964⟩ : Px).sound := sound227 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t228 : List Px := [⟨1728511,130109⟩,⟨1728512,130109⟩,⟨1730560,130245⟩,⟨1732608,130386⟩,⟨1734656,130527⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert228 : chain ⟨1726464,129964⟩ t228 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound228 : ∀ r ∈ t228, r.sound := chain_sound last227 cert228
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last228 : (⟨1734656,130527⟩ : Px).sound := sound228 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t229 : List Px := [⟨1736703,130666⟩,⟨1736704,130666⟩,⟨1736861,130677⟩,⟨1738752,130806⟩,⟨1739919,130897⟩,⟨1739920,130897⟩,⟨1740800,130960⟩,⟨1742848,131094⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert229 : chain ⟨1734656,130527⟩ t229 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound229 : ∀ r ∈ t229, r.sound := chain_sound last228 cert229
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last229 : (⟨1742848,131094⟩ : Px).sound := sound229 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t230 : List Px := [⟨1744895,131235⟩,⟨1744896,131235⟩,⟨1746944,131380⟩,⟨1748992,131526⟩,⟨1751040,131684⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert230 : chain ⟨1742848,131094⟩ t230 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound230 : ∀ r ∈ t230, r.sound := chain_sound last229 cert230
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last230 : (⟨1751040,131684⟩ : Px).sound := sound230 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t231 : List Px := [⟨1753087,131836⟩,⟨1753088,131836⟩,⟨1755136,131973⟩,⟨1757184,132109⟩,⟨1759232,132245⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert231 : chain ⟨1751040,131684⟩ t231 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound231 : ∀ r ∈ t231, r.sound := chain_sound last230 cert231
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last231 : (⟨1759232,132245⟩ : Px).sound := sound231 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t232 : List Px := [⟨1761279,132369⟩,⟨1761280,132369⟩,⟨1763328,132503⟩,⟨1765376,132647⟩,⟨1767424,132790⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert232 : chain ⟨1759232,132245⟩ t232 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound232 : ∀ r ∈ t232, r.sound := chain_sound last231 cert232
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last232 : (⟨1767424,132790⟩ : Px).sound := sound232 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t233 : List Px := [⟨1769471,132937⟩,⟨1769472,132937⟩,⟨1771520,133080⟩,⟨1773568,133210⟩,⟨1775616,133364⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert233 : chain ⟨1767424,132790⟩ t233 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound233 : ∀ r ∈ t233, r.sound := chain_sound last232 cert233
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last233 : (⟨1775616,133364⟩ : Px).sound := sound233 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t234 : List Px := [⟨1777663,133500⟩,⟨1777664,133500⟩,⟨1779712,133655⟩,⟨1780282,133694⟩,⟨1781760,133800⟩,⟨1783417,133915⟩,⟨1783418,133915⟩,⟨1783808,133946⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert234 : chain ⟨1775616,133364⟩ t234 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound234 : ∀ r ∈ t234, r.sound := chain_sound last233 cert234
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last234 : (⟨1783808,133946⟩ : Px).sound := sound234 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t235 : List Px := [⟨1785855,134085⟩,⟨1785856,134085⟩,⟨1787904,134228⟩,⟨1789952,134354⟩,⟨1792000,134505⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert235 : chain ⟨1783808,133946⟩ t235 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound235 : ∀ r ∈ t235, r.sound := chain_sound last234 cert235
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last235 : (⟨1792000,134505⟩ : Px).sound := sound235 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t236 : List Px := [⟨1794047,134650⟩,⟨1794048,134650⟩,⟨1796096,134798⟩,⟨1798144,134930⟩,⟨1800192,135086⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert236 : chain ⟨1792000,134505⟩ t236 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound236 : ∀ r ∈ t236, r.sound := chain_sound last235 cert236
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last236 : (⟨1800192,135086⟩ : Px).sound := sound236 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t237 : List Px := [⟨1802239,135227⟩,⟨1802240,135227⟩,⟨1804288,135358⟩,⟨1806336,135510⟩,⟨1808384,135655⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert237 : chain ⟨1800192,135086⟩ t237 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound237 : ∀ r ∈ t237, r.sound := chain_sound last236 cert237
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last237 : (⟨1808384,135655⟩ : Px).sound := sound237 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t238 : List Px := [⟨1810431,135805⟩,⟨1810432,135805⟩,⟨1812480,135946⟩,⟨1814528,136082⟩,⟨1816576,136231⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert238 : chain ⟨1808384,135655⟩ t238 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound238 : ∀ r ∈ t238, r.sound := chain_sound last237 cert238
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last238 : (⟨1816576,136231⟩ : Px).sound := sound238 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t239 : List Px := [⟨1818623,136361⟩,⟨1818624,136361⟩,⟨1820672,136500⟩,⟨1822720,136639⟩,⟨1824768,136793⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert239 : chain ⟨1816576,136231⟩ t239 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound239 : ∀ r ∈ t239, r.sound := chain_sound last238 cert239
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last239 : (⟨1824768,136793⟩ : Px).sound := sound239 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t240 : List Px := [⟨1824789,136794⟩,⟨1826815,136942⟩,⟨1826816,136942⟩,⟨1828002,137024⟩,⟨1828003,137025⟩,⟨1828864,137090⟩,⟨1830912,137232⟩,⟨1832960,137378⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert240 : chain ⟨1824768,136793⟩ t240 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound240 : ∀ r ∈ t240, r.sound := chain_sound last239 cert240
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last240 : (⟨1832960,137378⟩ : Px).sound := sound240 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t241 : List Px := [⟨1835007,137524⟩,⟨1835008,137524⟩,⟨1837056,137647⟩,⟨1839104,137778⟩,⟨1841152,137916⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert241 : chain ⟨1832960,137378⟩ t241 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound241 : ∀ r ∈ t241, r.sound := chain_sound last240 cert241
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last241 : (⟨1841152,137916⟩ : Px).sound := sound241 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t242 : List Px := [⟨1843199,138069⟩,⟨1843200,138069⟩,⟨1845248,138212⟩,⟨1847296,138350⟩,⟨1849344,138500⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert242 : chain ⟨1841152,137916⟩ t242 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound242 : ∀ r ∈ t242, r.sound := chain_sound last241 cert242
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last242 : (⟨1849344,138500⟩ : Px).sound := sound242 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t243 : List Px := [⟨1851391,138630⟩,⟨1851392,138630⟩,⟨1853440,138775⟩,⟨1855488,138931⟩,⟨1857536,139076⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert243 : chain ⟨1849344,138500⟩ t243 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound243 : ∀ r ∈ t243, r.sound := chain_sound last242 cert243
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last243 : (⟨1857536,139076⟩ : Px).sound := sound243 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t244 : List Px := [⟨1859583,139223⟩,⟨1859584,139223⟩,⟨1861632,139363⟩,⟨1863680,139508⟩,⟨1865728,139658⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert244 : chain ⟨1857536,139076⟩ t244 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound244 : ∀ r ∈ t244, r.sound := chain_sound last243 cert244
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last244 : (⟨1865728,139658⟩ : Px).sound := sound244 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t245 : List Px := [⟨1867775,139802⟩,⟨1867776,139802⟩,⟨1869824,139943⟩,⟨1870409,139983⟩,⟨1871872,140085⟩,⟨1873702,140211⟩,⟨1873703,140211⟩,⟨1873920,140221⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert245 : chain ⟨1865728,139658⟩ t245 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound245 : ∀ r ∈ t245, r.sound := chain_sound last244 cert245
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last245 : (⟨1873920,140221⟩ : Px).sound := sound245 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t246 : List Px := [⟨1875967,140360⟩,⟨1875968,140360⟩,⟨1878016,140506⟩,⟨1880064,140644⟩,⟨1882112,140797⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert246 : chain ⟨1873920,140221⟩ t246 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound246 : ∀ r ∈ t246, r.sound := chain_sound last245 cert246
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last246 : (⟨1882112,140797⟩ : Px).sound := sound246 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t247 : List Px := [⟨1884159,140930⟩,⟨1884160,140930⟩,⟨1886208,141075⟩,⟨1888256,141218⟩,⟨1890304,141363⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert247 : chain ⟨1882112,140797⟩ t247 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound247 : ∀ r ∈ t247, r.sound := chain_sound last246 cert247
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last247 : (⟨1890304,141363⟩ : Px).sound := sound247 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t248 : List Px := [⟨1892351,141504⟩,⟨1892352,141504⟩,⟨1894400,141656⟩,⟨1896448,141794⟩,⟨1898496,141931⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert248 : chain ⟨1890304,141363⟩ t248 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound248 : ∀ r ∈ t248, r.sound := chain_sound last247 cert248
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last248 : (⟨1898496,141931⟩ : Px).sound := sound248 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t249 : List Px := [⟨1900543,142071⟩,⟨1900544,142071⟩,⟨1902592,142203⟩,⟨1904640,142341⟩,⟨1906688,142478⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert249 : chain ⟨1898496,141931⟩ t249 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound249 : ∀ r ∈ t249, r.sound := chain_sound last248 cert249
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last249 : (⟨1906688,142478⟩ : Px).sound := sound249 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t250 : List Px := [⟨1908735,142626⟩,⟨1908736,142626⟩,⟨1910784,142771⟩,⟨1912832,142919⟩,⟨1914880,143062⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert250 : chain ⟨1906688,142478⟩ t250 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound250 : ∀ r ∈ t250, r.sound := chain_sound last249 cert250
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last250 : (⟨1914880,143062⟩ : Px).sound := sound250 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t251 : List Px := [⟨1916927,143210⟩,⟨1916928,143210⟩,⟨1917169,143226⟩,⟨1918976,143353⟩,⟨1920544,143452⟩,⟨1920545,143452⟩,⟨1921024,143489⟩,⟨1923072,143622⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert251 : chain ⟨1914880,143062⟩ t251 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound251 : ∀ r ∈ t251, r.sound := chain_sound last250 cert251
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last251 : (⟨1923072,143622⟩ : Px).sound := sound251 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t252 : List Px := [⟨1925119,143764⟩,⟨1925120,143764⟩,⟨1927168,143918⟩,⟨1929216,144066⟩,⟨1931264,144206⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert252 : chain ⟨1923072,143622⟩ t252 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound252 : ∀ r ∈ t252, r.sound := chain_sound last251 cert252
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last252 : (⟨1931264,144206⟩ : Px).sound := sound252 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t253 : List Px := [⟨1933311,144348⟩,⟨1933312,144348⟩,⟨1935360,144487⟩,⟨1937408,144622⟩,⟨1939456,144767⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert253 : chain ⟨1931264,144206⟩ t253 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound253 : ∀ r ∈ t253, r.sound := chain_sound last252 cert253
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last253 : (⟨1939456,144767⟩ : Px).sound := sound253 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t254 : List Px := [⟨1941503,144917⟩,⟨1941504,144917⟩,⟨1943552,145059⟩,⟨1945600,145200⟩,⟨1947648,145350⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert254 : chain ⟨1939456,144767⟩ t254 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound254 : ∀ r ∈ t254, r.sound := chain_sound last253 cert254
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last254 : (⟨1947648,145350⟩ : Px).sound := sound254 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t255 : List Px := [⟨1949695,145481⟩,⟨1949696,145481⟩,⟨1951744,145620⟩,⟨1953792,145760⟩,⟨1955840,145914⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert255 : chain ⟨1947648,145350⟩ t255 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound255 : ∀ r ∈ t255, r.sound := chain_sound last254 cert255
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last255 : (⟨1955840,145914⟩ : Px).sound := sound255 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t256 : List Px := [⟨1957887,146045⟩,⟨1957888,146045⟩,⟨1959936,146180⟩,⟨1961984,146330⟩,⟨1964032,146465⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert256 : chain ⟨1955840,145914⟩ t256 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound256 : ∀ r ∈ t256, r.sound := chain_sound last255 cert256
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last256 : (⟨1964032,146465⟩ : Px).sound := sound256 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t257 : List Px := [⟨1965098,146535⟩,⟨1966079,146605⟩,⟨1966080,146605⟩,⟨1968128,146737⟩,⟨1968557,146768⟩,⟨1968558,146768⟩,⟨1970176,146867⟩,⟨1972224,147001⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert257 : chain ⟨1964032,146465⟩ t257 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound257 : ∀ r ∈ t257, r.sound := chain_sound last256 cert257
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last257 : (⟨1972224,147001⟩ : Px).sound := sound257 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t258 : List Px := [⟨1974271,147139⟩,⟨1974272,147139⟩,⟨1976320,147267⟩,⟨1978368,147415⟩,⟨1980416,147566⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert258 : chain ⟨1972224,147001⟩ t258 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound258 : ∀ r ∈ t258, r.sound := chain_sound last257 cert258
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last258 : (⟨1980416,147566⟩ : Px).sound := sound258 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t259 : List Px := [⟨1982463,147705⟩,⟨1982464,147705⟩,⟨1984512,147857⟩,⟨1986560,147989⟩,⟨1988608,148136⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert259 : chain ⟨1980416,147566⟩ t259 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound259 : ∀ r ∈ t259, r.sound := chain_sound last258 cert259
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last259 : (⟨1988608,148136⟩ : Px).sound := sound259 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t260 : List Px := [⟨1990655,148272⟩,⟨1990656,148272⟩,⟨1992704,148414⟩,⟨1994752,148557⟩,⟨1996800,148707⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert260 : chain ⟨1988608,148136⟩ t260 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound260 : ∀ r ∈ t260, r.sound := chain_sound last259 cert260
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last260 : (⟨1996800,148707⟩ : Px).sound := sound260 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t261 : List Px := [⟨1998847,148858⟩,⟨1998848,148858⟩,⟨2000896,148993⟩,⟨2002944,149135⟩,⟨2004992,149276⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert261 : chain ⟨1996800,148707⟩ t261 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound261 : ∀ r ∈ t261, r.sound := chain_sound last260 cert261
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last261 : (⟨2004992,149276⟩ : Px).sound := sound261 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t262 : List Px := [⟨2007039,149417⟩,⟨2007040,149417⟩,⟨2009088,149573⟩,⟨2011136,149712⟩,⟨2013184,149849⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert262 : chain ⟨2004992,149276⟩ t262 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound262 : ∀ r ∈ t262, r.sound := chain_sound last261 cert262
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last262 : (⟨2013184,149849⟩ : Px).sound := sound262 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t263 : List Px := [⟨2014225,149930⟩,⟨2015231,150005⟩,⟨2015232,150005⟩,⟨2017280,150142⟩,⟨2017770,150177⟩,⟨2017771,150177⟩,⟨2019328,150284⟩,⟨2021376,150424⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert263 : chain ⟨2013184,149849⟩ t263 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound263 : ∀ r ∈ t263, r.sound := chain_sound last262 cert263
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last263 : (⟨2021376,150424⟩ : Px).sound := sound263 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t264 : List Px := [⟨2023423,150571⟩,⟨2023424,150571⟩,⟨2025472,150698⟩,⟨2027520,150843⟩,⟨2029568,150990⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert264 : chain ⟨2021376,150424⟩ t264 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound264 : ∀ r ∈ t264, r.sound := chain_sound last263 cert264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last264 : (⟨2029568,150990⟩ : Px).sound := sound264 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t265 : List Px := [⟨2031615,151128⟩,⟨2031616,151128⟩,⟨2033664,151283⟩,⟨2035712,151423⟩,⟨2037760,151561⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert265 : chain ⟨2029568,150990⟩ t265 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound265 : ∀ r ∈ t265, r.sound := chain_sound last264 cert265
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last265 : (⟨2037760,151561⟩ : Px).sound := sound265 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t266 : List Px := [⟨2039807,151693⟩,⟨2039808,151693⟩,⟨2041856,151831⟩,⟨2043904,151982⟩,⟨2045952,152115⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert266 : chain ⟨2037760,151561⟩ t266 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound266 : ∀ r ∈ t266, r.sound := chain_sound last265 cert266
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last266 : (⟨2045952,152115⟩ : Px).sound := sound266 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t267 : List Px := [⟨2047999,152252⟩,⟨2048000,152252⟩,⟨2050048,152386⟩,⟨2052096,152526⟩,⟨2054144,152666⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert267 : chain ⟨2045952,152115⟩ t267 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound267 : ∀ r ∈ t267, r.sound := chain_sound last266 cert267
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last267 : (⟨2054144,152666⟩ : Px).sound := sound267 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t268 : List Px := [⟨2056191,152798⟩,⟨2056192,152798⟩,⟨2058240,152954⟩,⟨2060288,153099⟩,⟨2062336,153233⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert268 : chain ⟨2054144,152666⟩ t268 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound268 : ∀ r ∈ t268, r.sound := chain_sound last267 cert268
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last268 : (⟨2062336,153233⟩ : Px).sound := sound268 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t269 : List Px := [⟨2064383,153384⟩,⟨2064384,153384⟩,⟨2064580,153399⟩,⟨2066432,153520⟩,⟨2068214,153640⟩,⟨2068215,153640⟩,⟨2068480,153659⟩,⟨2070528,153807⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert269 : chain ⟨2062336,153233⟩ t269 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound269 : ∀ r ∈ t269, r.sound := chain_sound last268 cert269
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last269 : (⟨2070528,153807⟩ : Px).sound := sound269 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t270 : List Px := [⟨2072575,153947⟩,⟨2072576,153947⟩,⟨2074624,154081⟩,⟨2076672,154214⟩,⟨2078720,154350⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert270 : chain ⟨2070528,153807⟩ t270 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound270 : ∀ r ∈ t270, r.sound := chain_sound last269 cert270
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last270 : (⟨2078720,154350⟩ : Px).sound := sound270 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t271 : List Px := [⟨2080767,154499⟩,⟨2080768,154499⟩,⟨2082816,154628⟩,⟨2084864,154765⟩,⟨2086912,154914⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert271 : chain ⟨2078720,154350⟩ t271 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound271 : ∀ r ∈ t271, r.sound := chain_sound last270 cert271
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last271 : (⟨2086912,154914⟩ : Px).sound := sound271 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t272 : List Px := [⟨2088959,155064⟩,⟨2088960,155064⟩,⟨2091008,155196⟩,⟨2093056,155341⟩,⟨2095104,155472⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert272 : chain ⟨2086912,154914⟩ t272 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound272 : ∀ r ∈ t272, r.sound := chain_sound last271 cert272
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last272 : (⟨2095104,155472⟩ : Px).sound := sound272 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t273 : List Px := [⟨2097151,155611⟩,⟨2097152,155611⟩,⟨2099200,155750⟩,⟨2101248,155899⟩,⟨2103296,156039⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert273 : chain ⟨2095104,155472⟩ t273 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound273 : ∀ r ∈ t273, r.sound := chain_sound last272 cert273
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last273 : (⟨2103296,156039⟩ : Px).sound := sound273 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t274 : List Px := [⟨2105344,156180⟩,⟨2107392,156329⟩,⟨2109440,156467⟩,⟨2111488,156607⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert274 : chain ⟨2103296,156039⟩ t274 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound274 : ∀ r ∈ t274, r.sound := chain_sound last273 cert274
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last274 : (⟨2111488,156607⟩ : Px).sound := sound274 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t275 : List Px := [⟨2113536,156742⟩,⟨2115584,156888⟩,⟨2117632,157032⟩,⟨2119680,157168⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert275 : chain ⟨2111488,156607⟩ t275 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound275 : ∀ r ∈ t275, r.sound := chain_sound last274 cert275
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last275 : (⟨2119680,157168⟩ : Px).sound := sound275 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t276 : List Px := [⟨2119919,157182⟩,⟨2119920,157182⟩,⟨2121728,157299⟩,⟨2123776,157442⟩,⟨2125824,157581⟩,⟨2127872,157725⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert276 : chain ⟨2119680,157168⟩ t276 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound276 : ∀ r ∈ t276, r.sound := chain_sound last275 cert276
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last276 : (⟨2127872,157725⟩ : Px).sound := sound276 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t277 : List Px := [⟨2129920,157880⟩,⟨2131968,158009⟩,⟨2134016,158150⟩,⟨2136064,158283⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert277 : chain ⟨2127872,157725⟩ t277 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound277 : ∀ r ∈ t277, r.sound := chain_sound last276 cert277
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last277 : (⟨2136064,158283⟩ : Px).sound := sound277 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t278 : List Px := [⟨2138112,158433⟩,⟨2140160,158570⟩,⟨2142208,158715⟩,⟨2144256,158859⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert278 : chain ⟨2136064,158283⟩ t278 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound278 : ∀ r ∈ t278, r.sound := chain_sound last277 cert278
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last278 : (⟨2144256,158859⟩ : Px).sound := sound278 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t279 : List Px := [⟨2146304,159005⟩,⟨2148352,159139⟩,⟨2150400,159272⟩,⟨2152448,159417⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert279 : chain ⟨2144256,158859⟩ t279 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound279 : ∀ r ∈ t279, r.sound := chain_sound last278 cert279
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last279 : (⟨2152448,159417⟩ : Px).sound := sound279 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t280 : List Px := [⟨2154496,159557⟩,⟨2156544,159705⟩,⟨2158592,159859⟩,⟨2160640,160005⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert280 : chain ⟨2152448,159417⟩ t280 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound280 : ∀ r ∈ t280, r.sound := chain_sound last279 cert280
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last280 : (⟨2160640,160005⟩ : Px).sound := sound280 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t281 : List Px := [⟨2162688,160144⟩,⟨2164736,160280⟩,⟨2166784,160409⟩,⟨2168832,160555⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert281 : chain ⟨2160640,160005⟩ t281 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound281 : ∀ r ∈ t281, r.sound := chain_sound last280 cert281
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last281 : (⟨2168832,160555⟩ : Px).sound := sound281 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t282 : List Px := [⟨2170880,160693⟩,⟨2172917,160839⟩,⟨2172918,160839⟩,⟨2172928,160839⟩,⟨2174976,160971⟩,⟨2177024,161119⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert282 : chain ⟨2168832,160555⟩ t282 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound282 : ∀ r ∈ t282, r.sound := chain_sound last281 cert282
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last282 : (⟨2177024,161119⟩ : Px).sound := sound282 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t283 : List Px := [⟨2179072,161261⟩,⟨2181120,161394⟩,⟨2183168,161522⟩,⟨2185216,161670⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert283 : chain ⟨2177024,161119⟩ t283 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound283 : ∀ r ∈ t283, r.sound := chain_sound last282 cert283
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last283 : (⟨2185216,161670⟩ : Px).sound := sound283 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t284 : List Px := [⟨2187264,161808⟩,⟨2189312,161953⟩,⟨2191360,162093⟩,⟨2193408,162233⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert284 : chain ⟨2185216,161670⟩ t284 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound284 : ∀ r ∈ t284, r.sound := chain_sound last283 cert284
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last284 : (⟨2193408,162233⟩ : Px).sound := sound284 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t285 : List Px := [⟨2195456,162373⟩,⟨2197504,162513⟩,⟨2199552,162636⟩,⟨2201600,162776⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert285 : chain ⟨2193408,162233⟩ t285 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound285 : ∀ r ∈ t285, r.sound := chain_sound last284 cert285
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last285 : (⟨2201600,162776⟩ : Px).sound := sound285 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t286 : List Px := [⟨2203648,162913⟩,⟨2205696,163056⟩,⟨2207744,163203⟩,⟨2209792,163345⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert286 : chain ⟨2201600,162776⟩ t286 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound286 : ∀ r ∈ t286, r.sound := chain_sound last285 cert286
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last286 : (⟨2209792,163345⟩ : Px).sound := sound286 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t287 : List Px := [⟨2211840,163488⟩,⟨2213888,163623⟩,⟨2215936,163755⟩,⟨2217984,163892⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert287 : chain ⟨2209792,163345⟩ t287 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound287 : ∀ r ∈ t287, r.sound := chain_sound last286 cert287
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last287 : (⟨2217984,163892⟩ : Px).sound := sound287 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t288 : List Px := [⟨2220032,164024⟩,⟨2222080,164156⟩,⟨2224128,164301⟩,⟨2226176,164440⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert288 : chain ⟨2217984,163892⟩ t288 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound288 : ∀ r ∈ t288, r.sound := chain_sound last287 cert288
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last288 : (⟨2226176,164440⟩ : Px).sound := sound288 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t289 : List Px := [⟨2227239,164518⟩,⟨2227240,164518⟩,⟨2228224,164598⟩,⟨2230272,164738⟩,⟨2232320,164872⟩,⟨2234368,165017⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert289 : chain ⟨2226176,164440⟩ t289 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound289 : ∀ r ∈ t289, r.sound := chain_sound last288 cert289
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last289 : (⟨2234368,165017⟩ : Px).sound := sound289 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t290 : List Px := [⟨2236416,165165⟩,⟨2238464,165297⟩,⟨2240512,165432⟩,⟨2242560,165569⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert290 : chain ⟨2234368,165017⟩ t290 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound290 : ∀ r ∈ t290, r.sound := chain_sound last289 cert290
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last290 : (⟨2242560,165569⟩ : Px).sound := sound290 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t291 : List Px := [⟨2244608,165704⟩,⟨2246656,165855⟩,⟨2248704,165999⟩,⟨2250752,166121⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert291 : chain ⟨2242560,165569⟩ t291 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound291 : ∀ r ∈ t291, r.sound := chain_sound last290 cert291
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last291 : (⟨2250752,166121⟩ : Px).sound := sound291 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t292 : List Px := [⟨2252800,166256⟩,⟨2254848,166402⟩,⟨2256896,166556⟩,⟨2258944,166703⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert292 : chain ⟨2250752,166121⟩ t292 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound292 : ∀ r ∈ t292, r.sound := chain_sound last291 cert292
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last292 : (⟨2258944,166703⟩ : Px).sound := sound292 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t293 : List Px := [⟨2260992,166849⟩,⟨2263040,166976⟩,⟨2265088,167127⟩,⟨2267136,167269⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert293 : chain ⟨2258944,166703⟩ t293 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound293 : ∀ r ∈ t293, r.sound := chain_sound last292 cert293
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last293 : (⟨2267136,167269⟩ : Px).sound := sound293 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t294 : List Px := [⟨2269184,167414⟩,⟨2271232,167560⟩,⟨2273280,167711⟩,⟨2275328,167858⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert294 : chain ⟨2267136,167269⟩ t294 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound294 : ∀ r ∈ t294, r.sound := chain_sound last293 cert294
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last294 : (⟨2275328,167858⟩ : Px).sound := sound294 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t295 : List Px := [⟨2277376,167986⟩,⟨2279424,168130⟩,⟨2281472,168262⟩,⟨2282920,168351⟩,⟨2282921,168351⟩,⟨2283520,168384⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert295 : chain ⟨2275328,167858⟩ t295 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound295 : ∀ r ∈ t295, r.sound := chain_sound last294 cert295
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last295 : (⟨2283520,168384⟩ : Px).sound := sound295 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t296 : List Px := [⟨2285568,168521⟩,⟨2287616,168665⟩,⟨2289664,168801⟩,⟨2291712,168944⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert296 : chain ⟨2283520,168384⟩ t296 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound296 : ∀ r ∈ t296, r.sound := chain_sound last295 cert296
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last296 : (⟨2291712,168944⟩ : Px).sound := sound296 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t297 : List Px := [⟨2293760,169084⟩,⟨2295808,169223⟩,⟨2297856,169358⟩,⟨2299904,169503⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert297 : chain ⟨2291712,168944⟩ t297 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound297 : ∀ r ∈ t297, r.sound := chain_sound last296 cert297
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last297 : (⟨2299904,169503⟩ : Px).sound := sound297 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t298 : List Px := [⟨2301952,169656⟩,⟨2304000,169789⟩,⟨2306048,169919⟩,⟨2308096,170061⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert298 : chain ⟨2299904,169503⟩ t298 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound298 : ∀ r ∈ t298, r.sound := chain_sound last297 cert298
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last298 : (⟨2308096,170061⟩ : Px).sound := sound298 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t299 : List Px := [⟨2310144,170208⟩,⟨2312192,170349⟩,⟨2314240,170479⟩,⟨2316288,170612⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert299 : chain ⟨2308096,170061⟩ t299 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound299 : ∀ r ∈ t299, r.sound := chain_sound last298 cert299
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last299 : (⟨2316288,170612⟩ : Px).sound := sound299 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t300 : List Px := [⟨2318336,170745⟩,⟨2320384,170883⟩,⟨2322432,171021⟩,⟨2324480,171158⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert300 : chain ⟨2316288,170612⟩ t300 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound300 : ∀ r ∈ t300, r.sound := chain_sound last299 cert300
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last300 : (⟨2324480,171158⟩ : Px).sound := sound300 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t301 : List Px := [⟨2326528,171292⟩,⟨2328576,171443⟩,⟨2330624,171569⟩,⟨2332672,171706⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert301 : chain ⟨2324480,171158⟩ t301 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound301 : ∀ r ∈ t301, r.sound := chain_sound last300 cert301
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last301 : (⟨2332672,171706⟩ : Px).sound := sound301 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t302 : List Px := [⟨2334720,171852⟩,⟨2336768,171993⟩,⟨2338816,172130⟩,⟨2339993,172206⟩,⟨2339994,172206⟩,⟨2340864,172270⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert302 : chain ⟨2332672,171706⟩ t302 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound302 : ∀ r ∈ t302, r.sound := chain_sound last301 cert302
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last302 : (⟨2340864,172270⟩ : Px).sound := sound302 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t303 : List Px := [⟨2342912,172410⟩,⟨2344960,172546⟩,⟨2347008,172672⟩,⟨2349056,172817⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert303 : chain ⟨2340864,172270⟩ t303 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound303 : ∀ r ∈ t303, r.sound := chain_sound last302 cert303
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last303 : (⟨2349056,172817⟩ : Px).sound := sound303 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t304 : List Px := [⟨2351104,172958⟩,⟨2353152,173089⟩,⟨2355200,173233⟩,⟨2357248,173364⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert304 : chain ⟨2349056,172817⟩ t304 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound304 : ∀ r ∈ t304, r.sound := chain_sound last303 cert304
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last304 : (⟨2357248,173364⟩ : Px).sound := sound304 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t305 : List Px := [⟨2359296,173514⟩,⟨2361344,173649⟩,⟨2363392,173795⟩,⟨2365440,173943⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert305 : chain ⟨2357248,173364⟩ t305 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound305 : ∀ r ∈ t305, r.sound := chain_sound last304 cert305
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last305 : (⟨2365440,173943⟩ : Px).sound := sound305 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t306 : List Px := [⟨2367488,174080⟩,⟨2369536,174222⟩,⟨2371584,174352⟩,⟨2373632,174501⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert306 : chain ⟨2365440,173943⟩ t306 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound306 : ∀ r ∈ t306, r.sound := chain_sound last305 cert306
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last306 : (⟨2373632,174501⟩ : Px).sound := sound306 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t307 : List Px := [⟨2375680,174621⟩,⟨2377728,174765⟩,⟨2379776,174903⟩,⟨2381824,175051⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert307 : chain ⟨2373632,174501⟩ t307 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound307 : ∀ r ∈ t307, r.sound := chain_sound last306 cert307
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last307 : (⟨2381824,175051⟩ : Px).sound := sound307 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t308 : List Px := [⟨2383872,175192⟩,⟨2385920,175320⟩,⟨2387968,175475⟩,⟨2390016,175622⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert308 : chain ⟨2381824,175051⟩ t308 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound308 : ∀ r ∈ t308, r.sound := chain_sound last307 cert308
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last308 : (⟨2390016,175622⟩ : Px).sound := sound308 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t309 : List Px := [⟨2392064,175761⟩,⟨2394112,175894⟩,⟨2396160,176020⟩,⟨2398208,176173⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert309 : chain ⟨2390016,175622⟩ t309 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound309 : ∀ r ∈ t309, r.sound := chain_sound last308 cert309
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last309 : (⟨2398208,176173⟩ : Px).sound := sound309 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t310 : List Px := [⟨2398492,176198⟩,⟨2398493,176199⟩,⟨2400256,176321⟩,⟨2402304,176445⟩,⟨2404352,176592⟩,⟨2406400,176726⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert310 : chain ⟨2398208,176173⟩ t310 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound310 : ∀ r ∈ t310, r.sound := chain_sound last309 cert310
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last310 : (⟨2406400,176726⟩ : Px).sound := sound310 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t311 : List Px := [⟨2408448,176861⟩,⟨2410496,176989⟩,⟨2412544,177129⟩,⟨2414592,177280⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert311 : chain ⟨2406400,176726⟩ t311 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound311 : ∀ r ∈ t311, r.sound := chain_sound last310 cert311
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last311 : (⟨2414592,177280⟩ : Px).sound := sound311 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t312 : List Px := [⟨2416640,177419⟩,⟨2418688,177565⟩,⟨2420736,177699⟩,⟨2422784,177851⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert312 : chain ⟨2414592,177280⟩ t312 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound312 : ∀ r ∈ t312, r.sound := chain_sound last311 cert312
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last312 : (⟨2422784,177851⟩ : Px).sound := sound312 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t313 : List Px := [⟨2424832,177974⟩,⟨2426880,178119⟩,⟨2428928,178258⟩,⟨2430976,178389⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert313 : chain ⟨2422784,177851⟩ t313 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound313 : ∀ r ∈ t313, r.sound := chain_sound last312 cert313
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last313 : (⟨2430976,178389⟩ : Px).sound := sound313 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t314 : List Px := [⟨2433024,178523⟩,⟨2435072,178666⟩,⟨2437120,178801⟩,⟨2439168,178931⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert314 : chain ⟨2430976,178389⟩ t314 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound314 : ∀ r ∈ t314, r.sound := chain_sound last313 cert314
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last314 : (⟨2439168,178931⟩ : Px).sound := sound314 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t315 : List Px := [⟨2441216,179082⟩,⟨2443264,179212⟩,⟨2445312,179358⟩,⟨2447360,179495⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert315 : chain ⟨2439168,178931⟩ t315 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound315 : ∀ r ∈ t315, r.sound := chain_sound last314 cert315
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last315 : (⟨2447360,179495⟩ : Px).sound := sound315 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t316 : List Px := [⟨2449408,179638⟩,⟨2451456,179774⟩,⟨2453504,179932⟩,⟨2455552,180063⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert316 : chain ⟨2447360,179495⟩ t316 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound316 : ∀ r ∈ t316, r.sound := chain_sound last315 cert316
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last316 : (⟨2455552,180063⟩ : Px).sound := sound316 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t317 : List Px := [⟨2457600,180197⟩,⟨2458454,180259⟩,⟨2458455,180259⟩,⟨2459648,180342⟩,⟨2461696,180486⟩,⟨2463744,180619⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert317 : chain ⟨2455552,180063⟩ t317 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound317 : ∀ r ∈ t317, r.sound := chain_sound last316 cert317
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last317 : (⟨2463744,180619⟩ : Px).sound := sound317 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t318 : List Px := [⟨2465792,180769⟩,⟨2467840,180898⟩,⟨2469888,181028⟩,⟨2471936,181173⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert318 : chain ⟨2463744,180619⟩ t318 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound318 : ∀ r ∈ t318, r.sound := chain_sound last317 cert318
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last318 : (⟨2471936,181173⟩ : Px).sound := sound318 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t319 : List Px := [⟨2473984,181311⟩,⟨2476032,181442⟩,⟨2478080,181583⟩,⟨2480128,181720⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert319 : chain ⟨2471936,181173⟩ t319 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound319 : ∀ r ∈ t319, r.sound := chain_sound last318 cert319
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last319 : (⟨2480128,181720⟩ : Px).sound := sound319 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t320 : List Px := [⟨2482176,181858⟩,⟨2484224,181991⟩,⟨2486272,182136⟩,⟨2488320,182289⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert320 : chain ⟨2480128,181720⟩ t320 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound320 : ∀ r ∈ t320, r.sound := chain_sound last319 cert320
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last320 : (⟨2488320,182289⟩ : Px).sound := sound320 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t321 : List Px := [⟨2490368,182420⟩,⟨2492416,182554⟩,⟨2494464,182692⟩,⟨2496512,182830⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert321 : chain ⟨2488320,182289⟩ t321 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound321 : ∀ r ∈ t321, r.sound := chain_sound last320 cert321
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last321 : (⟨2496512,182830⟩ : Px).sound := sound321 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t322 : List Px := [⟨2498560,182973⟩,⟨2500608,183105⟩,⟨2502656,183255⟩,⟨2504704,183395⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert322 : chain ⟨2496512,182830⟩ t322 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound322 : ∀ r ∈ t322, r.sound := chain_sound last321 cert322
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last322 : (⟨2504704,183395⟩ : Px).sound := sound322 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t323 : List Px := [⟨2506752,183536⟩,⟨2508800,183672⟩,⟨2510848,183806⟩,⟨2512896,183952⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert323 : chain ⟨2504704,183395⟩ t323 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound323 : ∀ r ∈ t323, r.sound := chain_sound last322 cert323
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last323 : (⟨2512896,183952⟩ : Px).sound := sound323 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t324 : List Px := [⟨2514944,184091⟩,⟨2516992,184222⟩,⟨2519040,184355⟩,⟨2519915,184415⟩,⟨2519916,184415⟩,⟨2521088,184496⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert324 : chain ⟨2512896,183952⟩ t324 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound324 : ∀ r ∈ t324, r.sound := chain_sound last323 cert324
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last324 : (⟨2521088,184496⟩ : Px).sound := sound324 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t325 : List Px := [⟨2523136,184634⟩,⟨2525184,184794⟩,⟨2527232,184934⟩,⟨2529280,185067⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert325 : chain ⟨2521088,184496⟩ t325 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound325 : ∀ r ∈ t325, r.sound := chain_sound last324 cert325
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last325 : (⟨2529280,185067⟩ : Px).sound := sound325 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t326 : List Px := [⟨2531328,185218⟩,⟨2533376,185358⟩,⟨2535424,185493⟩,⟨2537472,185619⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert326 : chain ⟨2529280,185067⟩ t326 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound326 : ∀ r ∈ t326, r.sound := chain_sound last325 cert326
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last326 : (⟨2537472,185619⟩ : Px).sound := sound326 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t327 : List Px := [⟨2539520,185766⟩,⟨2541568,185893⟩,⟨2543616,186027⟩,⟨2545664,186170⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert327 : chain ⟨2537472,185619⟩ t327 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound327 : ∀ r ∈ t327, r.sound := chain_sound last326 cert327
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last327 : (⟨2545664,186170⟩ : Px).sound := sound327 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t328 : List Px := [⟨2547712,186298⟩,⟨2549760,186448⟩,⟨2551808,186572⟩,⟨2553856,186720⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert328 : chain ⟨2545664,186170⟩ t328 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound328 : ∀ r ∈ t328, r.sound := chain_sound last327 cert328
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last328 : (⟨2553856,186720⟩ : Px).sound := sound328 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t329 : List Px := [⟨2555904,186866⟩,⟨2557952,186995⟩,⟨2560000,187134⟩,⟨2562048,187284⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert329 : chain ⟨2553856,186720⟩ t329 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound329 : ∀ r ∈ t329, r.sound := chain_sound last328 cert329
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last329 : (⟨2562048,187284⟩ : Px).sound := sound329 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t330 : List Px := [⟨2564096,187423⟩,⟨2566144,187548⟩,⟨2568192,187695⟩,⟨2570240,187827⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert330 : chain ⟨2562048,187284⟩ t330 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound330 : ∀ r ∈ t330, r.sound := chain_sound last329 cert330
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last330 : (⟨2570240,187827⟩ : Px).sound := sound330 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t331 : List Px := [⟨2572288,187974⟩,⟨2574336,188110⟩,⟨2576384,188257⟩,⟨2578432,188409⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert331 : chain ⟨2570240,187827⟩ t331 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound331 : ∀ r ∈ t331, r.sound := chain_sound last330 cert331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last331 : (⟨2578432,188409⟩ : Px).sound := sound331 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t332 : List Px := [⟨2580480,188538⟩,⟨2582528,188695⟩,⟨2582912,188720⟩,⟨2582913,188720⟩,⟨2584576,188837⟩,⟨2586624,188969⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert332 : chain ⟨2578432,188409⟩ t332 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound332 : ∀ r ∈ t332, r.sound := chain_sound last331 cert332
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last332 : (⟨2586624,188969⟩ : Px).sound := sound332 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t333 : List Px := [⟨2588672,189111⟩,⟨2590720,189250⟩,⟨2592768,189383⟩,⟨2594816,189521⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert333 : chain ⟨2586624,188969⟩ t333 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound333 : ∀ r ∈ t333, r.sound := chain_sound last332 cert333
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last333 : (⟨2594816,189521⟩ : Px).sound := sound333 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t334 : List Px := [⟨2596864,189665⟩,⟨2598912,189804⟩,⟨2600960,189941⟩,⟨2603008,190074⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert334 : chain ⟨2594816,189521⟩ t334 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound334 : ∀ r ∈ t334, r.sound := chain_sound last333 cert334
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last334 : (⟨2603008,190074⟩ : Px).sound := sound334 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t335 : List Px := [⟨2605056,190210⟩,⟨2607104,190340⟩,⟨2609152,190475⟩,⟨2611200,190616⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert335 : chain ⟨2603008,190074⟩ t335 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound335 : ∀ r ∈ t335, r.sound := chain_sound last334 cert335
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last335 : (⟨2611200,190616⟩ : Px).sound := sound335 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t336 : List Px := [⟨2613248,190757⟩,⟨2615296,190900⟩,⟨2617344,191048⟩,⟨2619392,191182⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert336 : chain ⟨2611200,190616⟩ t336 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound336 : ∀ r ∈ t336, r.sound := chain_sound last335 cert336
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last336 : (⟨2619392,191182⟩ : Px).sound := sound336 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t337 : List Px := [⟨2621440,191308⟩,⟨2623488,191452⟩,⟨2625536,191590⟩,⟨2627584,191722⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert337 : chain ⟨2619392,191182⟩ t337 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound337 : ∀ r ∈ t337, r.sound := chain_sound last336 cert337
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last337 : (⟨2627584,191722⟩ : Px).sound := sound337 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t338 : List Px := [⟨2629632,191854⟩,⟨2631680,192010⟩,⟨2633728,192166⟩,⟨2635776,192286⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert338 : chain ⟨2627584,191722⟩ t338 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound338 : ∀ r ∈ t338, r.sound := chain_sound last337 cert338
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last338 : (⟨2635776,192286⟩ : Px).sound := sound338 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t339 : List Px := [⟨2637824,192426⟩,⟨2639872,192554⟩,⟨2641920,192704⟩,⟨2643968,192841⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert339 : chain ⟨2635776,192286⟩ t339 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound339 : ∀ r ∈ t339, r.sound := chain_sound last338 cert339
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last339 : (⟨2643968,192841⟩ : Px).sound := sound339 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t340 : List Px := [⟨2646016,192993⟩,⟨2647484,193085⟩,⟨2647485,193085⟩,⟨2648064,193125⟩,⟨2650112,193266⟩,⟨2652160,193411⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert340 : chain ⟨2643968,192841⟩ t340 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound340 : ∀ r ∈ t340, r.sound := chain_sound last339 cert340
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last340 : (⟨2652160,193411⟩ : Px).sound := sound340 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t341 : List Px := [⟨2654208,193540⟩,⟨2656256,193686⟩,⟨2658304,193833⟩,⟨2660352,193971⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert341 : chain ⟨2652160,193411⟩ t341 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound341 : ∀ r ∈ t341, r.sound := chain_sound last340 cert341
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last341 : (⟨2660352,193971⟩ : Px).sound := sound341 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t342 : List Px := [⟨2662400,194105⟩,⟨2664448,194244⟩,⟨2666496,194387⟩,⟨2668544,194520⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert342 : chain ⟨2660352,193971⟩ t342 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound342 : ∀ r ∈ t342, r.sound := chain_sound last341 cert342
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last342 : (⟨2668544,194520⟩ : Px).sound := sound342 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t343 : List Px := [⟨2670592,194642⟩,⟨2672640,194779⟩,⟨2674688,194915⟩,⟨2676736,195063⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert343 : chain ⟨2668544,194520⟩ t343 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound343 : ∀ r ∈ t343, r.sound := chain_sound last342 cert343
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last343 : (⟨2676736,195063⟩ : Px).sound := sound343 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t344 : List Px := [⟨2678784,195190⟩,⟨2680832,195335⟩,⟨2682880,195468⟩,⟨2684928,195607⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert344 : chain ⟨2676736,195063⟩ t344 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound344 : ∀ r ∈ t344, r.sound := chain_sound last343 cert344
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last344 : (⟨2684928,195607⟩ : Px).sound := sound344 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t345 : List Px := [⟨2686976,195746⟩,⟨2689024,195889⟩,⟨2691072,196036⟩,⟨2693120,196170⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert345 : chain ⟨2684928,195607⟩ t345 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound345 : ∀ r ∈ t345, r.sound := chain_sound last344 cert345
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last345 : (⟨2693120,196170⟩ : Px).sound := sound345 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t346 : List Px := [⟨2695168,196314⟩,⟨2697216,196452⟩,⟨2699264,196591⟩,⟨2701312,196734⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert346 : chain ⟨2693120,196170⟩ t346 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound346 : ∀ r ∈ t346, r.sound := chain_sound last345 cert346
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last346 : (⟨2701312,196734⟩ : Px).sound := sound346 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t347 : List Px := [⟨2703360,196861⟩,⟨2705408,197011⟩,⟨2707456,197149⟩,⟨2709504,197291⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert347 : chain ⟨2701312,196734⟩ t347 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound347 : ∀ r ∈ t347, r.sound := chain_sound last346 cert347
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last347 : (⟨2709504,197291⟩ : Px).sound := sound347 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t348 : List Px := [⟨2711552,197428⟩,⟨2713600,197568⟩,⟨2713671,197573⟩,⟨2713672,197573⟩,⟨2715648,197711⟩,⟨2717696,197852⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert348 : chain ⟨2709504,197291⟩ t348 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound348 : ∀ r ∈ t348, r.sound := chain_sound last347 cert348
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last348 : (⟨2717696,197852⟩ : Px).sound := sound348 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t349 : List Px := [⟨2719744,198007⟩,⟨2721792,198125⟩,⟨2723840,198267⟩,⟨2725888,198395⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert349 : chain ⟨2717696,197852⟩ t349 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound349 : ∀ r ∈ t349, r.sound := chain_sound last348 cert349
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last349 : (⟨2725888,198395⟩ : Px).sound := sound349 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t350 : List Px := [⟨2727936,198520⟩,⟨2729984,198664⟩,⟨2732032,198805⟩,⟨2734080,198935⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert350 : chain ⟨2725888,198395⟩ t350 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound350 : ∀ r ∈ t350, r.sound := chain_sound last349 cert350
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last350 : (⟨2734080,198935⟩ : Px).sound := sound350 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t351 : List Px := [⟨2736128,199062⟩,⟨2738176,199192⟩,⟨2740224,199339⟩,⟨2742272,199481⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert351 : chain ⟨2734080,198935⟩ t351 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound351 : ∀ r ∈ t351, r.sound := chain_sound last350 cert351
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last351 : (⟨2742272,199481⟩ : Px).sound := sound351 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t352 : List Px := [⟨2744320,199622⟩,⟨2746368,199754⟩,⟨2748416,199898⟩,⟨2750464,200024⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert352 : chain ⟨2742272,199481⟩ t352 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound352 : ∀ r ∈ t352, r.sound := chain_sound last351 cert352
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last352 : (⟨2750464,200024⟩ : Px).sound := sound352 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t353 : List Px := [⟨2752512,200167⟩,⟨2754560,200298⟩,⟨2756608,200433⟩,⟨2758656,200571⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert353 : chain ⟨2750464,200024⟩ t353 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound353 : ∀ r ∈ t353, r.sound := chain_sound last352 cert353
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last353 : (⟨2758656,200571⟩ : Px).sound := sound353 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t354 : List Px := [⟨2760704,200712⟩,⟨2762752,200859⟩,⟨2764800,200994⟩,⟨2766848,201135⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert354 : chain ⟨2758656,200571⟩ t354 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound354 : ∀ r ∈ t354, r.sound := chain_sound last353 cert354
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last354 : (⟨2766848,201135⟩ : Px).sound := sound354 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t355 : List Px := [⟨2768896,201277⟩,⟨2770944,201405⟩,⟨2772992,201544⟩,⟨2775040,201689⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert355 : chain ⟨2766848,201135⟩ t355 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound355 : ∀ r ∈ t355, r.sound := chain_sound last354 cert355
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last355 : (⟨2775040,201689⟩ : Px).sound := sound355 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t356 : List Px := [⟨2777088,201819⟩,⟨2779136,201956⟩,⟨2781184,202093⟩,⟨2781512,202119⟩,⟨2781513,202119⟩,⟨2783232,202229⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert356 : chain ⟨2775040,201689⟩ t356 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound356 : ∀ r ∈ t356, r.sound := chain_sound last355 cert356
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last356 : (⟨2783232,202229⟩ : Px).sound := sound356 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t357 : List Px := [⟨2785280,202376⟩,⟨2787328,202515⟩,⟨2789376,202642⟩,⟨2791424,202769⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert357 : chain ⟨2783232,202229⟩ t357 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound357 : ∀ r ∈ t357, r.sound := chain_sound last356 cert357
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last357 : (⟨2791424,202769⟩ : Px).sound := sound357 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t358 : List Px := [⟨2793472,202918⟩,⟨2795520,203054⟩,⟨2797568,203185⟩,⟨2799616,203330⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert358 : chain ⟨2791424,202769⟩ t358 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound358 : ∀ r ∈ t358, r.sound := chain_sound last357 cert358
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last358 : (⟨2799616,203330⟩ : Px).sound := sound358 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t359 : List Px := [⟨2801664,203470⟩,⟨2803712,203615⟩,⟨2805760,203761⟩,⟨2807808,203887⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert359 : chain ⟨2799616,203330⟩ t359 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound359 : ∀ r ∈ t359, r.sound := chain_sound last358 cert359
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last359 : (⟨2807808,203887⟩ : Px).sound := sound359 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t360 : List Px := [⟨2809856,204045⟩,⟨2811904,204190⟩,⟨2813952,204340⟩,⟨2816000,204471⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert360 : chain ⟨2807808,203887⟩ t360 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound360 : ∀ r ∈ t360, r.sound := chain_sound last359 cert360
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last360 : (⟨2816000,204471⟩ : Px).sound := sound360 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t361 : List Px := [⟨2818048,204613⟩,⟨2820096,204754⟩,⟨2822144,204899⟩,⟨2824192,205042⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert361 : chain ⟨2816000,204471⟩ t361 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound361 : ∀ r ∈ t361, r.sound := chain_sound last360 cert361
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last361 : (⟨2824192,205042⟩ : Px).sound := sound361 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t362 : List Px := [⟨2826240,205177⟩,⟨2828288,205293⟩,⟨2830336,205436⟩,⟨2832384,205577⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert362 : chain ⟨2824192,205042⟩ t362 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound362 : ∀ r ∈ t362, r.sound := chain_sound last361 cert362
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last362 : (⟨2832384,205577⟩ : Px).sound := sound362 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t363 : List Px := [⟨2834432,205731⟩,⟨2836480,205870⟩,⟨2838528,206021⟩,⟨2840576,206156⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert363 : chain ⟨2832384,205577⟩ t363 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound363 : ∀ r ∈ t363, r.sound := chain_sound last362 cert363
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last363 : (⟨2840576,206156⟩ : Px).sound := sound363 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t364 : List Px := [⟨2842624,206289⟩,⟨2844672,206430⟩,⟨2846720,206551⟩,⟨2848768,206704⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert364 : chain ⟨2840576,206156⟩ t364 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound364 : ∀ r ∈ t364, r.sound := chain_sound last363 cert364
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last364 : (⟨2848768,206704⟩ : Px).sound := sound364 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t365 : List Px := [⟨2850816,206843⟩,⟨2851049,206858⟩,⟨2851050,206858⟩,⟨2852864,206976⟩,⟨2854912,207114⟩,⟨2856960,207241⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert365 : chain ⟨2848768,206704⟩ t365 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound365 : ∀ r ∈ t365, r.sound := chain_sound last364 cert365
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last365 : (⟨2856960,207241⟩ : Px).sound := sound365 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t366 : List Px := [⟨2859008,207381⟩,⟨2861056,207513⟩,⟨2863104,207653⟩,⟨2865152,207787⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert366 : chain ⟨2856960,207241⟩ t366 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound366 : ∀ r ∈ t366, r.sound := chain_sound last365 cert366
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last366 : (⟨2865152,207787⟩ : Px).sound := sound366 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t367 : List Px := [⟨2867200,207937⟩,⟨2869248,208072⟩,⟨2871296,208203⟩,⟨2873344,208340⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert367 : chain ⟨2865152,207787⟩ t367 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound367 : ∀ r ∈ t367, r.sound := chain_sound last366 cert367
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last367 : (⟨2873344,208340⟩ : Px).sound := sound367 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t368 : List Px := [⟨2875392,208476⟩,⟨2877440,208608⟩,⟨2879488,208736⟩,⟨2881536,208878⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert368 : chain ⟨2873344,208340⟩ t368 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound368 : ∀ r ∈ t368, r.sound := chain_sound last367 cert368
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last368 : (⟨2881536,208878⟩ : Px).sound := sound368 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t369 : List Px := [⟨2883584,209014⟩,⟨2885632,209153⟩,⟨2887680,209288⟩,⟨2889728,209429⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert369 : chain ⟨2881536,208878⟩ t369 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound369 : ∀ r ∈ t369, r.sound := chain_sound last368 cert369
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last369 : (⟨2889728,209429⟩ : Px).sound := sound369 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t370 : List Px := [⟨2891776,209568⟩,⟨2893824,209700⟩,⟨2895872,209830⟩,⟨2897920,209964⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert370 : chain ⟨2889728,209429⟩ t370 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound370 : ∀ r ∈ t370, r.sound := chain_sound last369 cert370
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last370 : (⟨2897920,209964⟩ : Px).sound := sound370 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t371 : List Px := [⟨2899968,210106⟩,⟨2902016,210244⟩,⟨2904064,210377⟩,⟨2906112,210520⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert371 : chain ⟨2897920,209964⟩ t371 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound371 : ∀ r ∈ t371, r.sound := chain_sound last370 cert371
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last371 : (⟨2906112,210520⟩ : Px).sound := sound371 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t372 : List Px := [⟨2908160,210661⟩,⟨2910208,210805⟩,⟨2912256,210931⟩,⟨2914304,211071⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert372 : chain ⟨2906112,210520⟩ t372 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound372 : ∀ r ∈ t372, r.sound := chain_sound last371 cert372
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last372 : (⟨2914304,211071⟩ : Px).sound := sound372 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t373 : List Px := [⟨2916352,211205⟩,⟨2918400,211340⟩,⟨2920448,211491⟩,⟨2922325,211611⟩,⟨2922326,211611⟩,⟨2922496,211623⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert373 : chain ⟨2914304,211071⟩ t373 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound373 : ∀ r ∈ t373, r.sound := chain_sound last372 cert373
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last373 : (⟨2922496,211623⟩ : Px).sound := sound373 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t374 : List Px := [⟨2924544,211765⟩,⟨2926592,211905⟩,⟨2928640,212031⟩,⟨2930688,212170⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert374 : chain ⟨2922496,211623⟩ t374 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound374 : ∀ r ∈ t374, r.sound := chain_sound last373 cert374
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last374 : (⟨2930688,212170⟩ : Px).sound := sound374 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t375 : List Px := [⟨2932736,212305⟩,⟨2934784,212435⟩,⟨2936832,212581⟩,⟨2938880,212728⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert375 : chain ⟨2930688,212170⟩ t375 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound375 : ∀ r ∈ t375, r.sound := chain_sound last374 cert375
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last375 : (⟨2938880,212728⟩ : Px).sound := sound375 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t376 : List Px := [⟨2940928,212863⟩,⟨2942976,212982⟩,⟨2945024,213123⟩,⟨2947072,213254⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert376 : chain ⟨2938880,212728⟩ t376 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound376 : ∀ r ∈ t376, r.sound := chain_sound last375 cert376
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last376 : (⟨2947072,213254⟩ : Px).sound := sound376 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t377 : List Px := [⟨2949120,213390⟩,⟨2951168,213536⟩,⟨2953216,213677⟩,⟨2955264,213805⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert377 : chain ⟨2947072,213254⟩ t377 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound377 : ∀ r ∈ t377, r.sound := chain_sound last376 cert377
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last377 : (⟨2955264,213805⟩ : Px).sound := sound377 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t378 : List Px := [⟨2957312,213929⟩,⟨2959360,214059⟩,⟨2961408,214202⟩,⟨2963456,214351⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert378 : chain ⟨2955264,213805⟩ t378 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound378 : ∀ r ∈ t378, r.sound := chain_sound last377 cert378
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last378 : (⟨2963456,214351⟩ : Px).sound := sound378 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t379 : List Px := [⟨2965504,214492⟩,⟨2967552,214635⟩,⟨2969600,214770⟩,⟨2971648,214908⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert379 : chain ⟨2963456,214351⟩ t379 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound379 : ∀ r ∈ t379, r.sound := chain_sound last378 cert379
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last379 : (⟨2971648,214908⟩ : Px).sound := sound379 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t380 : List Px := [⟨2973696,215042⟩,⟨2975744,215176⟩,⟨2977792,215309⟩,⟨2979840,215447⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert380 : chain ⟨2971648,214908⟩ t380 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound380 : ∀ r ∈ t380, r.sound := chain_sound last379 cert380
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last380 : (⟨2979840,215447⟩ : Px).sound := sound380 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t381 : List Px := [⟨2981888,215594⟩,⟨2983936,215735⟩,⟨2985984,215880⟩,⟨2988032,216011⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert381 : chain ⟨2979840,215447⟩ t381 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound381 : ∀ r ∈ t381, r.sound := chain_sound last380 cert381
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last381 : (⟨2988032,216011⟩ : Px).sound := sound381 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t382 : List Px := [⟨2990080,216137⟩,⟨2992128,216276⟩,⟨2994176,216419⟩,⟨2995383,216494⟩,⟨2995384,216494⟩,⟨2996224,216554⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert382 : chain ⟨2988032,216011⟩ t382 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound382 : ∀ r ∈ t382, r.sound := chain_sound last381 cert382
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last382 : (⟨2996224,216554⟩ : Px).sound := sound382 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t383 : List Px := [⟨2998272,216703⟩,⟨3000320,216836⟩,⟨3002368,216968⟩,⟨3004416,217122⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert383 : chain ⟨2996224,216554⟩ t383 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound383 : ∀ r ∈ t383, r.sound := chain_sound last382 cert383
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last383 : (⟨3004416,217122⟩ : Px).sound := sound383 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t384 : List Px := [⟨3006464,217250⟩,⟨3008512,217389⟩,⟨3010560,217522⟩,⟨3012608,217676⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert384 : chain ⟨3004416,217122⟩ t384 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound384 : ∀ r ∈ t384, r.sound := chain_sound last383 cert384
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last384 : (⟨3012608,217676⟩ : Px).sound := sound384 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t385 : List Px := [⟨3014656,217807⟩,⟨3016704,217934⟩,⟨3018752,218072⟩,⟨3020800,218202⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert385 : chain ⟨3012608,217676⟩ t385 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound385 : ∀ r ∈ t385, r.sound := chain_sound last384 cert385
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last385 : (⟨3020800,218202⟩ : Px).sound := sound385 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t386 : List Px := [⟨3022848,218336⟩,⟨3024896,218469⟩,⟨3026944,218611⟩,⟨3028992,218753⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert386 : chain ⟨3020800,218202⟩ t386 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound386 : ∀ r ∈ t386, r.sound := chain_sound last385 cert386
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last386 : (⟨3028992,218753⟩ : Px).sound := sound386 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t387 : List Px := [⟨3031040,218882⟩,⟨3033088,219019⟩,⟨3035136,219157⟩,⟨3037184,219276⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert387 : chain ⟨3028992,218753⟩ t387 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound387 : ∀ r ∈ t387, r.sound := chain_sound last386 cert387
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last387 : (⟨3037184,219276⟩ : Px).sound := sound387 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t388 : List Px := [⟨3039232,219420⟩,⟨3041280,219551⟩,⟨3043328,219698⟩,⟨3045376,219835⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert388 : chain ⟨3037184,219276⟩ t388 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound388 : ∀ r ∈ t388, r.sound := chain_sound last387 cert388
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last388 : (⟨3045376,219835⟩ : Px).sound := sound388 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t389 : List Px := [⟨3047424,219973⟩,⟨3049472,220101⟩,⟨3051520,220232⟩,⟨3053568,220376⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert389 : chain ⟨3045376,219835⟩ t389 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound389 : ∀ r ∈ t389, r.sound := chain_sound last388 cert389
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last389 : (⟨3053568,220376⟩ : Px).sound := sound389 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t390 : List Px := [⟨3055616,220508⟩,⟨3057664,220640⟩,⟨3059712,220781⟩,⟨3061760,220917⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert390 : chain ⟨3053568,220376⟩ t390 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound390 : ∀ r ∈ t390, r.sound := chain_sound last389 cert390
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last390 : (⟨3061760,220917⟩ : Px).sound := sound390 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t391 : List Px := [⟨3063808,221051⟩,⟨3065856,221175⟩,⟨3067904,221312⟩,⟨3069952,221455⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert391 : chain ⟨3061760,220917⟩ t391 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound391 : ∀ r ∈ t391, r.sound := chain_sound last390 cert391
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last391 : (⟨3069952,221455⟩ : Px).sound := sound391 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t392 : List Px := [⟨3070267,221476⟩,⟨3070268,221476⟩,⟨3072000,221603⟩,⟨3074048,221741⟩,⟨3076096,221886⟩,⟨3078144,222026⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert392 : chain ⟨3069952,221455⟩ t392 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound392 : ∀ r ∈ t392, r.sound := chain_sound last391 cert392
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last392 : (⟨3078144,222026⟩ : Px).sound := sound392 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t393 : List Px := [⟨3080192,222165⟩,⟨3082240,222306⟩,⟨3084288,222435⟩,⟨3086336,222578⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert393 : chain ⟨3078144,222026⟩ t393 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound393 : ∀ r ∈ t393, r.sound := chain_sound last392 cert393
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last393 : (⟨3086336,222578⟩ : Px).sound := sound393 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t394 : List Px := [⟨3088384,222722⟩,⟨3090432,222868⟩,⟨3092480,223006⟩,⟨3094528,223144⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert394 : chain ⟨3086336,222578⟩ t394 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound394 : ∀ r ∈ t394, r.sound := chain_sound last393 cert394
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last394 : (⟨3094528,223144⟩ : Px).sound := sound394 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t395 : List Px := [⟨3096576,223284⟩,⟨3098624,223405⟩,⟨3100672,223529⟩,⟨3102720,223664⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert395 : chain ⟨3094528,223144⟩ t395 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound395 : ∀ r ∈ t395, r.sound := chain_sound last394 cert395
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last395 : (⟨3102720,223664⟩ : Px).sound := sound395 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t396 : List Px := [⟨3104768,223811⟩,⟨3106816,223949⟩,⟨3108864,224093⟩,⟨3110912,224230⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert396 : chain ⟨3102720,223664⟩ t396 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound396 : ∀ r ∈ t396, r.sound := chain_sound last395 cert396
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last396 : (⟨3110912,224230⟩ : Px).sound := sound396 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t397 : List Px := [⟨3112960,224358⟩,⟨3115008,224497⟩,⟨3117056,224641⟩,⟨3119104,224791⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert397 : chain ⟨3110912,224230⟩ t397 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound397 : ∀ r ∈ t397, r.sound := chain_sound last396 cert397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last397 : (⟨3119104,224791⟩ : Px).sound := sound397 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t398 : List Px := [⟨3121152,224923⟩,⟨3123200,225060⟩,⟨3125248,225193⟩,⟨3127296,225323⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert398 : chain ⟨3119104,224791⟩ t398 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound398 : ∀ r ∈ t398, r.sound := chain_sound last397 cert398
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last398 : (⟨3127296,225323⟩ : Px).sound := sound398 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t399 : List Px := [⟨3129344,225464⟩,⟨3131392,225614⟩,⟨3133440,225740⟩,⟨3135488,225879⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert399 : chain ⟨3127296,225323⟩ t399 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound399 : ∀ r ∈ t399, r.sound := chain_sound last398 cert399
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last399 : (⟨3135488,225879⟩ : Px).sound := sound399 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t400 : List Px := [⟨3137536,226007⟩,⟨3139584,226144⟩,⟨3141632,226278⟩,⟨3143680,226412⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert400 : chain ⟨3135488,225879⟩ t400 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound400 : ∀ r ∈ t400, r.sound := chain_sound last399 cert400
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last400 : (⟨3143680,226412⟩ : Px).sound := sound400 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t401 : List Px := [⟨3145728,226549⟩,⟨3147023,226633⟩,⟨3147024,226633⟩,⟨3147776,226682⟩,⟨3149824,226820⟩,⟨3151872,226965⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert401 : chain ⟨3143680,226412⟩ t401 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound401 : ∀ r ∈ t401, r.sound := chain_sound last400 cert401
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last401 : (⟨3151872,226965⟩ : Px).sound := sound401 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t402 : List Px := [⟨3153920,227110⟩,⟨3155968,227245⟩,⟨3158016,227392⟩,⟨3160064,227519⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert402 : chain ⟨3151872,226965⟩ t402 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound402 : ∀ r ∈ t402, r.sound := chain_sound last401 cert402
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last402 : (⟨3160064,227519⟩ : Px).sound := sound402 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t403 : List Px := [⟨3162112,227641⟩,⟨3164160,227780⟩,⟨3166208,227929⟩,⟨3168256,228067⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert403 : chain ⟨3160064,227519⟩ t403 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound403 : ∀ r ∈ t403, r.sound := chain_sound last402 cert403
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last403 : (⟨3168256,228067⟩ : Px).sound := sound403 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t404 : List Px := [⟨3170304,228199⟩,⟨3172352,228349⟩,⟨3174400,228487⟩,⟨3176448,228617⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert404 : chain ⟨3168256,228067⟩ t404 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound404 : ∀ r ∈ t404, r.sound := chain_sound last403 cert404
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last404 : (⟨3176448,228617⟩ : Px).sound := sound404 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t405 : List Px := [⟨3178496,228754⟩,⟨3180544,228874⟩,⟨3182592,229022⟩,⟨3184640,229170⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert405 : chain ⟨3176448,228617⟩ t405 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound405 : ∀ r ∈ t405, r.sound := chain_sound last404 cert405
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last405 : (⟨3184640,229170⟩ : Px).sound := sound405 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t406 : List Px := [⟨3186688,229301⟩,⟨3188736,229440⟩,⟨3190784,229583⟩,⟨3192832,229722⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert406 : chain ⟨3184640,229170⟩ t406 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound406 : ∀ r ∈ t406, r.sound := chain_sound last405 cert406
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last406 : (⟨3192832,229722⟩ : Px).sound := sound406 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t407 : List Px := [⟨3194880,229861⟩,⟨3196928,229999⟩,⟨3198976,230139⟩,⟨3201024,230286⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert407 : chain ⟨3192832,229722⟩ t407 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound407 : ∀ r ∈ t407, r.sound := chain_sound last406 cert407
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last407 : (⟨3201024,230286⟩ : Px).sound := sound407 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t408 : List Px := [⟨3203072,230435⟩,⟨3205120,230566⟩,⟨3207168,230705⟩,⟨3209216,230844⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert408 : chain ⟨3201024,230286⟩ t408 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound408 : ∀ r ∈ t408, r.sound := chain_sound last407 cert408
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last408 : (⟨3209216,230844⟩ : Px).sound := sound408 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t409 : List Px := [⟨3211264,230984⟩,⟨3213312,231122⟩,⟨3215360,231260⟩,⟨3217408,231402⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert409 : chain ⟨3209216,230844⟩ t409 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound409 : ∀ r ∈ t409, r.sound := chain_sound last408 cert409
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last409 : (⟨3217408,231402⟩ : Px).sound := sound409 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t410 : List Px := [⟨3219456,231538⟩,⟨3221504,231674⟩,⟨3223552,231809⟩,⟨3225600,231947⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert410 : chain ⟨3217408,231402⟩ t410 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound410 : ∀ r ∈ t410, r.sound := chain_sound last409 cert410
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last410 : (⟨3225600,231947⟩ : Px).sound := sound410 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t411 : List Px := [⟨3225698,231952⟩,⟨3225699,231952⟩,⟨3227648,232077⟩,⟨3229696,232225⟩,⟨3231744,232354⟩,⟨3233792,232498⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert411 : chain ⟨3225600,231947⟩ t411 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound411 : ∀ r ∈ t411, r.sound := chain_sound last410 cert411
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last411 : (⟨3233792,232498⟩ : Px).sound := sound411 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t412 : List Px := [⟨3235840,232640⟩,⟨3237888,232783⟩,⟨3239936,232922⟩,⟨3241984,233053⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert412 : chain ⟨3233792,232498⟩ t412 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound412 : ∀ r ∈ t412, r.sound := chain_sound last411 cert412
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last412 : (⟨3241984,233053⟩ : Px).sound := sound412 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t413 : List Px := [⟨3244032,233182⟩,⟨3246080,233315⟩,⟨3248128,233459⟩,⟨3250176,233589⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert413 : chain ⟨3241984,233053⟩ t413 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound413 : ∀ r ∈ t413, r.sound := chain_sound last412 cert413
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last413 : (⟨3250176,233589⟩ : Px).sound := sound413 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t414 : List Px := [⟨3252224,233725⟩,⟨3254272,233858⟩,⟨3256320,233992⟩,⟨3258368,234129⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert414 : chain ⟨3250176,233589⟩ t414 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound414 : ∀ r ∈ t414, r.sound := chain_sound last413 cert414
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last414 : (⟨3258368,234129⟩ : Px).sound := sound414 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t415 : List Px := [⟨3260416,234274⟩,⟨3262464,234413⟩,⟨3264512,234543⟩,⟨3266560,234689⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert415 : chain ⟨3258368,234129⟩ t415 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound415 : ∀ r ∈ t415, r.sound := chain_sound last414 cert415
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last415 : (⟨3266560,234689⟩ : Px).sound := sound415 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t416 : List Px := [⟨3268608,234825⟩,⟨3270656,234959⟩,⟨3272704,235088⟩,⟨3274752,235224⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert416 : chain ⟨3266560,234689⟩ t416 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound416 : ∀ r ∈ t416, r.sound := chain_sound last415 cert416
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last416 : (⟨3274752,235224⟩ : Px).sound := sound416 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t417 : List Px := [⟨3276800,235370⟩,⟨3278848,235526⟩,⟨3280896,235645⟩,⟨3282944,235774⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert417 : chain ⟨3274752,235224⟩ t417 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound417 : ∀ r ∈ t417, r.sound := chain_sound last416 cert417
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last417 : (⟨3282944,235774⟩ : Px).sound := sound417 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t418 : List Px := [⟨3284992,235916⟩,⟨3287040,236052⟩,⟨3289088,236190⟩,⟨3291136,236329⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert418 : chain ⟨3282944,235774⟩ t418 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound418 : ∀ r ∈ t418, r.sound := chain_sound last417 cert418
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last418 : (⟨3291136,236329⟩ : Px).sound := sound418 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t419 : List Px := [⟨3293184,236466⟩,⟨3295232,236591⟩,⟨3297280,236731⟩,⟨3299328,236869⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert419 : chain ⟨3291136,236329⟩ t419 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound419 : ∀ r ∈ t419, r.sound := chain_sound last418 cert419
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last419 : (⟨3299328,236869⟩ : Px).sound := sound419 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t420 : List Px := [⟨3301376,236986⟩,⟨3303424,237121⟩,⟨3305472,237258⟩,⟨3306340,237316⟩,⟨3306341,237317⟩,⟨3307520,237398⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert420 : chain ⟨3299328,236869⟩ t420 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound420 : ∀ r ∈ t420, r.sound := chain_sound last419 cert420
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last420 : (⟨3307520,237398⟩ : Px).sound := sound420 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t421 : List Px := [⟨3309568,237544⟩,⟨3311616,237677⟩,⟨3313664,237817⟩,⟨3315712,237956⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert421 : chain ⟨3307520,237398⟩ t421 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound421 : ∀ r ∈ t421, r.sound := chain_sound last420 cert421
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last421 : (⟨3315712,237956⟩ : Px).sound := sound421 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t422 : List Px := [⟨3317760,238090⟩,⟨3319808,238220⟩,⟨3321856,238351⟩,⟨3323904,238484⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert422 : chain ⟨3315712,237956⟩ t422 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound422 : ∀ r ∈ t422, r.sound := chain_sound last421 cert422
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last422 : (⟨3323904,238484⟩ : Px).sound := sound422 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t423 : List Px := [⟨3325952,238636⟩,⟨3328000,238769⟩,⟨3330048,238911⟩,⟨3332096,239039⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert423 : chain ⟨3323904,238484⟩ t423 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound423 : ∀ r ∈ t423, r.sound := chain_sound last422 cert423
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last423 : (⟨3332096,239039⟩ : Px).sound := sound423 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t424 : List Px := [⟨3334144,239171⟩,⟨3336192,239298⟩,⟨3338240,239437⟩,⟨3340288,239573⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert424 : chain ⟨3332096,239039⟩ t424 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound424 : ∀ r ∈ t424, r.sound := chain_sound last423 cert424
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last424 : (⟨3340288,239573⟩ : Px).sound := sound424 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t425 : List Px := [⟨3342336,239725⟩,⟨3344384,239856⟩,⟨3346432,239986⟩,⟨3348480,240124⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert425 : chain ⟨3340288,239573⟩ t425 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound425 : ∀ r ∈ t425, r.sound := chain_sound last424 cert425
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last425 : (⟨3348480,240124⟩ : Px).sound := sound425 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t426 : List Px := [⟨3350528,240262⟩,⟨3352576,240391⟩,⟨3354624,240525⟩,⟨3356672,240653⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert426 : chain ⟨3348480,240124⟩ t426 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound426 : ∀ r ∈ t426, r.sound := chain_sound last425 cert426
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last426 : (⟨3356672,240653⟩ : Px).sound := sound426 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t427 : List Px := [⟨3358720,240777⟩,⟨3360768,240908⟩,⟨3362816,241034⟩,⟨3364864,241173⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert427 : chain ⟨3356672,240653⟩ t427 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound427 : ∀ r ∈ t427, r.sound := chain_sound last426 cert427
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last427 : (⟨3364864,241173⟩ : Px).sound := sound427 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t428 : List Px := [⟨3366912,241325⟩,⟨3368960,241467⟩,⟨3371008,241614⟩,⟨3373056,241740⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert428 : chain ⟨3364864,241173⟩ t428 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound428 : ∀ r ∈ t428, r.sound := chain_sound last427 cert428
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last428 : (⟨3373056,241740⟩ : Px).sound := sound428 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t429 : List Px := [⟨3375104,241873⟩,⟨3377152,242012⟩,⟨3379200,242159⟩,⟨3381248,242290⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert429 : chain ⟨3373056,241740⟩ t429 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound429 : ∀ r ∈ t429, r.sound := chain_sound last428 cert429
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last429 : (⟨3381248,242290⟩ : Px).sound := sound429 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t430 : List Px := [⟨3383296,242422⟩,⟨3385344,242564⟩,⟨3387392,242701⟩,⟨3388998,242812⟩,⟨3388999,242813⟩,⟨3389440,242841⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert430 : chain ⟨3381248,242290⟩ t430 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound430 : ∀ r ∈ t430, r.sound := chain_sound last429 cert430
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last430 : (⟨3389440,242841⟩ : Px).sound := sound430 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t431 : List Px := [⟨3391488,242977⟩,⟨3393536,243106⟩,⟨3395584,243243⟩,⟨3397632,243390⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert431 : chain ⟨3389440,242841⟩ t431 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound431 : ∀ r ∈ t431, r.sound := chain_sound last430 cert431
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last431 : (⟨3397632,243390⟩ : Px).sound := sound431 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t432 : List Px := [⟨3399680,243517⟩,⟨3401728,243653⟩,⟨3403776,243801⟩,⟨3405824,243938⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert432 : chain ⟨3397632,243390⟩ t432 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound432 : ∀ r ∈ t432, r.sound := chain_sound last431 cert432
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last432 : (⟨3405824,243938⟩ : Px).sound := sound432 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t433 : List Px := [⟨3407872,244069⟩,⟨3409920,244212⟩,⟨3411968,244359⟩,⟨3414016,244496⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert433 : chain ⟨3405824,243938⟩ t433 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound433 : ∀ r ∈ t433, r.sound := chain_sound last432 cert433
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last433 : (⟨3414016,244496⟩ : Px).sound := sound433 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t434 : List Px := [⟨3416064,244630⟩,⟨3418112,244768⟩,⟨3420160,244894⟩,⟨3422208,245034⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert434 : chain ⟨3414016,244496⟩ t434 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound434 : ∀ r ∈ t434, r.sound := chain_sound last433 cert434
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last434 : (⟨3422208,245034⟩ : Px).sound := sound434 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t435 : List Px := [⟨3424256,245167⟩,⟨3426304,245304⟩,⟨3428352,245447⟩,⟨3430400,245575⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert435 : chain ⟨3422208,245034⟩ t435 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound435 : ∀ r ∈ t435, r.sound := chain_sound last434 cert435
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last435 : (⟨3430400,245575⟩ : Px).sound := sound435 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t436 : List Px := [⟨3432448,245718⟩,⟨3434496,245862⟩,⟨3436544,245997⟩,⟨3438592,246142⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert436 : chain ⟨3430400,245575⟩ t436 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound436 : ∀ r ∈ t436, r.sound := chain_sound last435 cert436
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last436 : (⟨3438592,246142⟩ : Px).sound := sound436 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t437 : List Px := [⟨3440640,246282⟩,⟨3442688,246415⟩,⟨3444736,246560⟩,⟨3446784,246695⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert437 : chain ⟨3438592,246142⟩ t437 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound437 : ∀ r ∈ t437, r.sound := chain_sound last436 cert437
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last437 : (⟨3446784,246695⟩ : Px).sound := sound437 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t438 : List Px := [⟨3448832,246827⟩,⟨3450880,246976⟩,⟨3452928,247093⟩,⟨3454976,247233⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert438 : chain ⟨3446784,246695⟩ t438 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound438 : ∀ r ∈ t438, r.sound := chain_sound last437 cert438
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last438 : (⟨3454976,247233⟩ : Px).sound := sound438 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t439 : List Px := [⟨3457024,247365⟩,⟨3459072,247500⟩,⟨3461120,247625⟩,⟨3463168,247757⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert439 : chain ⟨3454976,247233⟩ t439 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound439 : ∀ r ∈ t439, r.sound := chain_sound last438 cert439
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last439 : (⟨3463168,247757⟩ : Px).sound := sound439 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t440 : List Px := [⟨3465216,247887⟩,⟨3467264,248022⟩,⟨3469312,248163⟩,⟨3471360,248288⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert440 : chain ⟨3463168,247757⟩ t440 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound440 : ∀ r ∈ t440, r.sound := chain_sound last439 cert440
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last440 : (⟨3471360,248288⟩ : Px).sound := sound440 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t441 : List Px := [⟨3473408,248429⟩,⟨3473722,248451⟩,⟨3473723,248451⟩,⟨3475456,248563⟩,⟨3477504,248684⟩,⟨3479552,248814⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert441 : chain ⟨3471360,248288⟩ t441 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound441 : ∀ r ∈ t441, r.sound := chain_sound last440 cert441
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last441 : (⟨3479552,248814⟩ : Px).sound := sound441 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t442 : List Px := [⟨3481600,248956⟩,⟨3483648,249077⟩,⟨3485696,249205⟩,⟨3487744,249338⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert442 : chain ⟨3479552,248814⟩ t442 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound442 : ∀ r ∈ t442, r.sound := chain_sound last441 cert442
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last442 : (⟨3487744,249338⟩ : Px).sound := sound442 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t443 : List Px := [⟨3489792,249467⟩,⟨3491840,249608⟩,⟨3493888,249748⟩,⟨3495936,249883⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert443 : chain ⟨3487744,249338⟩ t443 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound443 : ∀ r ∈ t443, r.sound := chain_sound last442 cert443
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last443 : (⟨3495936,249883⟩ : Px).sound := sound443 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t444 : List Px := [⟨3497984,250007⟩,⟨3500032,250152⟩,⟨3502080,250270⟩,⟨3504128,250421⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert444 : chain ⟨3495936,249883⟩ t444 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound444 : ∀ r ∈ t444, r.sound := chain_sound last443 cert444
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last444 : (⟨3504128,250421⟩ : Px).sound := sound444 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t445 : List Px := [⟨3506176,250562⟩,⟨3508224,250682⟩,⟨3510272,250814⟩,⟨3512320,250963⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert445 : chain ⟨3504128,250421⟩ t445 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound445 : ∀ r ∈ t445, r.sound := chain_sound last444 cert445
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last445 : (⟨3512320,250963⟩ : Px).sound := sound445 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t446 : List Px := [⟨3514368,251099⟩,⟨3516416,251234⟩,⟨3518464,251356⟩,⟨3520512,251495⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert446 : chain ⟨3512320,250963⟩ t446 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound446 : ∀ r ∈ t446, r.sound := chain_sound last445 cert446
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last446 : (⟨3520512,251495⟩ : Px).sound := sound446 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t447 : List Px := [⟨3522560,251628⟩,⟨3524608,251758⟩,⟨3526656,251882⟩,⟨3528704,252017⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert447 : chain ⟨3520512,251495⟩ t447 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound447 : ∀ r ∈ t447, r.sound := chain_sound last446 cert447
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last447 : (⟨3528704,252017⟩ : Px).sound := sound447 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t448 : List Px := [⟨3530752,252144⟩,⟨3532800,252290⟩,⟨3534848,252425⟩,⟨3536896,252564⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert448 : chain ⟨3528704,252017⟩ t448 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound448 : ∀ r ∈ t448, r.sound := chain_sound last447 cert448
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last448 : (⟨3536896,252564⟩ : Px).sound := sound448 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t449 : List Px := [⟨3538944,252687⟩,⟨3540992,252816⟩,⟨3543040,252952⟩,⟨3545088,253083⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert449 : chain ⟨3536896,252564⟩ t449 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound449 : ∀ r ∈ t449, r.sound := chain_sound last448 cert449
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last449 : (⟨3545088,253083⟩ : Px).sound := sound449 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t450 : List Px := [⟨3547136,253226⟩,⟨3549184,253365⟩,⟨3551232,253491⟩,⟨3553280,253627⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert450 : chain ⟨3545088,253083⟩ t450 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound450 : ∀ r ∈ t450, r.sound := chain_sound last449 cert450
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last450 : (⟨3553280,253627⟩ : Px).sound := sound450 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t451 : List Px := [⟨3555328,253764⟩,⟨3557376,253900⟩,⟨3559424,254039⟩,⟨3560565,254118⟩,⟨3560566,254118⟩,⟨3561472,254172⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert451 : chain ⟨3553280,253627⟩ t451 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound451 : ∀ r ∈ t451, r.sound := chain_sound last450 cert451
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last451 : (⟨3561472,254172⟩ : Px).sound := sound451 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t452 : List Px := [⟨3563520,254309⟩,⟨3565568,254450⟩,⟨3567616,254585⟩,⟨3569664,254726⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert452 : chain ⟨3561472,254172⟩ t452 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound452 : ∀ r ∈ t452, r.sound := chain_sound last451 cert452
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last452 : (⟨3569664,254726⟩ : Px).sound := sound452 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t453 : List Px := [⟨3571712,254867⟩,⟨3573760,254992⟩,⟨3575808,255117⟩,⟨3577856,255253⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert453 : chain ⟨3569664,254726⟩ t453 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound453 : ∀ r ∈ t453, r.sound := chain_sound last452 cert453
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last453 : (⟨3577856,255253⟩ : Px).sound := sound453 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t454 : List Px := [⟨3579904,255387⟩,⟨3581952,255524⟩,⟨3584000,255659⟩,⟨3586048,255791⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert454 : chain ⟨3577856,255253⟩ t454 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound454 : ∀ r ∈ t454, r.sound := chain_sound last453 cert454
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last454 : (⟨3586048,255791⟩ : Px).sound := sound454 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t455 : List Px := [⟨3588096,255943⟩,⟨3590144,256072⟩,⟨3592192,256195⟩,⟨3594240,256329⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert455 : chain ⟨3586048,255791⟩ t455 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound455 : ∀ r ∈ t455, r.sound := chain_sound last454 cert455
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last455 : (⟨3594240,256329⟩ : Px).sound := sound455 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t456 : List Px := [⟨3596288,256473⟩,⟨3598336,256615⟩,⟨3600384,256748⟩,⟨3602432,256891⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert456 : chain ⟨3594240,256329⟩ t456 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound456 : ∀ r ∈ t456, r.sound := chain_sound last455 cert456
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last456 : (⟨3602432,256891⟩ : Px).sound := sound456 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t457 : List Px := [⟨3604480,257024⟩,⟨3606528,257165⟩,⟨3608576,257313⟩,⟨3610624,257460⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert457 : chain ⟨3602432,256891⟩ t457 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound457 : ∀ r ∈ t457, r.sound := chain_sound last456 cert457
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last457 : (⟨3610624,257460⟩ : Px).sound := sound457 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t458 : List Px := [⟨3612672,257597⟩,⟨3614720,257741⟩,⟨3616768,257875⟩,⟨3618816,258017⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert458 : chain ⟨3610624,257460⟩ t458 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound458 : ∀ r ∈ t458, r.sound := chain_sound last457 cert458
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last458 : (⟨3618816,258017⟩ : Px).sound := sound458 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t459 : List Px := [⟨3620864,258142⟩,⟨3622912,258300⟩,⟨3624960,258438⟩,⟨3627008,258573⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert459 : chain ⟨3618816,258017⟩ t459 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound459 : ∀ r ∈ t459, r.sound := chain_sound last458 cert459
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last459 : (⟨3627008,258573⟩ : Px).sound := sound459 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t460 : List Px := [⟨3629056,258708⟩,⟨3631104,258850⟩,⟨3633152,258987⟩,⟨3635200,259115⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert460 : chain ⟨3627008,258573⟩ t460 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound460 : ∀ r ∈ t460, r.sound := chain_sound last459 cert460
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last460 : (⟨3635200,259115⟩ : Px).sound := sound460 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t461 : List Px := [⟨3637248,259244⟩,⟨3639296,259375⟩,⟨3641344,259510⟩,⟨3643392,259642⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert461 : chain ⟨3635200,259115⟩ t461 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound461 : ∀ r ∈ t461, r.sound := chain_sound last460 cert461
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last461 : (⟨3643392,259642⟩ : Px).sound := sound461 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t462 : List Px := [⟨3645440,259776⟩,⟨3647488,259911⟩,⟨3649536,260037⟩,⟨3649579,260041⟩,⟨3649580,260041⟩,⟨3651584,260158⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert462 : chain ⟨3643392,259642⟩ t462 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound462 : ∀ r ∈ t462, r.sound := chain_sound last461 cert462
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last462 : (⟨3651584,260158⟩ : Px).sound := sound462 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t463 : List Px := [⟨3653632,260285⟩,⟨3655680,260417⟩,⟨3657728,260569⟩,⟨3659776,260700⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert463 : chain ⟨3651584,260158⟩ t463 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound463 : ∀ r ∈ t463, r.sound := chain_sound last462 cert463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last463 : (⟨3659776,260700⟩ : Px).sound := sound463 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t464 : List Px := [⟨3661824,260825⟩,⟨3663872,260967⟩,⟨3665920,261108⟩,⟨3667968,261234⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert464 : chain ⟨3659776,260700⟩ t464 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound464 : ∀ r ∈ t464, r.sound := chain_sound last463 cert464
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last464 : (⟨3667968,261234⟩ : Px).sound := sound464 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t465 : List Px := [⟨3670016,261378⟩,⟨3672064,261515⟩,⟨3674112,261655⟩,⟨3676160,261795⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert465 : chain ⟨3667968,261234⟩ t465 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound465 : ∀ r ∈ t465, r.sound := chain_sound last464 cert465
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last465 : (⟨3676160,261795⟩ : Px).sound := sound465 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t466 : List Px := [⟨3678208,261947⟩,⟨3680256,262091⟩,⟨3682304,262214⟩,⟨3684352,262344⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert466 : chain ⟨3676160,261795⟩ t466 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound466 : ∀ r ∈ t466, r.sound := chain_sound last465 cert466
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last466 : (⟨3684352,262344⟩ : Px).sound := sound466 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t467 : List Px := [⟨3686400,262479⟩,⟨3688448,262613⟩,⟨3690496,262744⟩,⟨3692544,262894⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert467 : chain ⟨3684352,262344⟩ t467 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound467 : ∀ r ∈ t467, r.sound := chain_sound last466 cert467
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last467 : (⟨3692544,262894⟩ : Px).sound := sound467 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t468 : List Px := [⟨3694592,263024⟩,⟨3696640,263172⟩,⟨3698688,263304⟩,⟨3700736,263441⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert468 : chain ⟨3692544,262894⟩ t468 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound468 : ∀ r ∈ t468, r.sound := chain_sound last467 cert468
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last468 : (⟨3700736,263441⟩ : Px).sound := sound468 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t469 : List Px := [⟨3702784,263582⟩,⟨3704832,263721⟩,⟨3706880,263844⟩,⟨3708928,263986⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert469 : chain ⟨3700736,263441⟩ t469 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound469 : ∀ r ∈ t469, r.sound := chain_sound last468 cert469
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last469 : (⟨3708928,263986⟩ : Px).sound := sound469 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t470 : List Px := [⟨3710976,264106⟩,⟨3713024,264251⟩,⟨3715072,264388⟩,⟨3717120,264522⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert470 : chain ⟨3708928,263986⟩ t470 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound470 : ∀ r ∈ t470, r.sound := chain_sound last469 cert470
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last470 : (⟨3717120,264522⟩ : Px).sound := sound470 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t471 : List Px := [⟨3719168,264661⟩,⟨3721216,264803⟩,⟨3723264,264932⟩,⟨3725312,265078⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert471 : chain ⟨3717120,264522⟩ t471 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound471 : ∀ r ∈ t471, r.sound := chain_sound last470 cert471
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last471 : (⟨3725312,265078⟩ : Px).sound := sound471 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t472 : List Px := [⟨3727360,265224⟩,⟨3729408,265364⟩,⟨3731456,265505⟩,⟨3733504,265645⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert472 : chain ⟨3725312,265078⟩ t472 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound472 : ∀ r ∈ t472, r.sound := chain_sound last471 cert472
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last472 : (⟨3733504,265645⟩ : Px).sound := sound472 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t473 : List Px := [⟨3735552,265772⟩,⟨3737600,265914⟩,⟨3739648,266046⟩,⟨3740818,266114⟩,⟨3740819,266114⟩,⟨3741696,266169⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert473 : chain ⟨3733504,265645⟩ t473 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound473 : ∀ r ∈ t473, r.sound := chain_sound last472 cert473
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last473 : (⟨3741696,266169⟩ : Px).sound := sound473 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t474 : List Px := [⟨3743744,266309⟩,⟨3745792,266433⟩,⟨3747840,266565⟩,⟨3749888,266709⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert474 : chain ⟨3741696,266169⟩ t474 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound474 : ∀ r ∈ t474, r.sound := chain_sound last473 cert474
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last474 : (⟨3749888,266709⟩ : Px).sound := sound474 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t475 : List Px := [⟨3751936,266856⟩,⟨3753984,266996⟩,⟨3756032,267122⟩,⟨3758080,267261⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert475 : chain ⟨3749888,266709⟩ t475 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound475 : ∀ r ∈ t475, r.sound := chain_sound last474 cert475
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last475 : (⟨3758080,267261⟩ : Px).sound := sound475 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t476 : List Px := [⟨3760128,267396⟩,⟨3762176,267510⟩,⟨3764224,267633⟩,⟨3766272,267769⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert476 : chain ⟨3758080,267261⟩ t476 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound476 : ∀ r ∈ t476, r.sound := chain_sound last475 cert476
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last476 : (⟨3766272,267769⟩ : Px).sound := sound476 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t477 : List Px := [⟨3768320,267908⟩,⟨3770368,268042⟩,⟨3772416,268164⟩,⟨3774464,268300⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert477 : chain ⟨3766272,267769⟩ t477 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound477 : ∀ r ∈ t477, r.sound := chain_sound last476 cert477
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last477 : (⟨3774464,268300⟩ : Px).sound := sound477 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t478 : List Px := [⟨3776512,268433⟩,⟨3778560,268576⟩,⟨3780608,268714⟩,⟨3782656,268853⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert478 : chain ⟨3774464,268300⟩ t478 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound478 : ∀ r ∈ t478, r.sound := chain_sound last477 cert478
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last478 : (⟨3782656,268853⟩ : Px).sound := sound478 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t479 : List Px := [⟨3784704,268984⟩,⟨3786752,269128⟩,⟨3788800,269254⟩,⟨3790848,269380⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert479 : chain ⟨3782656,268853⟩ t479 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound479 : ∀ r ∈ t479, r.sound := chain_sound last478 cert479
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last479 : (⟨3790848,269380⟩ : Px).sound := sound479 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t480 : List Px := [⟨3792896,269521⟩,⟨3794944,269639⟩,⟨3796992,269778⟩,⟨3799040,269923⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert480 : chain ⟨3790848,269380⟩ t480 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound480 : ∀ r ∈ t480, r.sound := chain_sound last479 cert480
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last480 : (⟨3799040,269923⟩ : Px).sound := sound480 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t481 : List Px := [⟨3801088,270055⟩,⟨3803136,270189⟩,⟨3805184,270338⟩,⟨3807232,270465⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert481 : chain ⟨3799040,269923⟩ t481 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound481 : ∀ r ∈ t481, r.sound := chain_sound last480 cert481
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last481 : (⟨3807232,270465⟩ : Px).sound := sound481 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t482 : List Px := [⟨3809280,270587⟩,⟨3811328,270743⟩,⟨3813376,270870⟩,⟨3815424,271015⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert482 : chain ⟨3807232,270465⟩ t482 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound482 : ∀ r ∈ t482, r.sound := chain_sound last481 cert482
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last482 : (⟨3815424,271015⟩ : Px).sound := sound482 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t483 : List Px := [⟨3817472,271158⟩,⟨3819520,271296⟩,⟨3821568,271433⟩,⟨3823616,271579⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert483 : chain ⟨3815424,271015⟩ t483 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound483 : ∀ r ∈ t483, r.sound := chain_sound last482 cert483
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last483 : (⟨3823616,271579⟩ : Px).sound := sound483 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t484 : List Px := [⟨3825664,271715⟩,⟨3827712,271834⟩,⟨3829760,271978⟩,⟨3831808,272117⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert484 : chain ⟨3823616,271579⟩ t484 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound484 : ∀ r ∈ t484, r.sound := chain_sound last483 cert484
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last484 : (⟨3831808,272117⟩ : Px).sound := sound484 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t485 : List Px := [⟨3833856,272244⟩,⟨3834338,272275⟩,⟨3834339,272275⟩,⟨3835904,272376⟩,⟨3837952,272513⟩,⟨3840000,272645⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert485 : chain ⟨3831808,272117⟩ t485 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound485 : ∀ r ∈ t485, r.sound := chain_sound last484 cert485
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last485 : (⟨3840000,272645⟩ : Px).sound := sound485 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t486 : List Px := [⟨3842048,272793⟩,⟨3844096,272924⟩,⟨3846144,273059⟩,⟨3848192,273193⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert486 : chain ⟨3840000,272645⟩ t486 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound486 : ∀ r ∈ t486, r.sound := chain_sound last485 cert486
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last486 : (⟨3848192,273193⟩ : Px).sound := sound486 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t487 : List Px := [⟨3850240,273336⟩,⟨3852288,273464⟩,⟨3854336,273601⟩,⟨3856384,273729⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert487 : chain ⟨3848192,273193⟩ t487 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound487 : ∀ r ∈ t487, r.sound := chain_sound last486 cert487
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last487 : (⟨3856384,273729⟩ : Px).sound := sound487 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t488 : List Px := [⟨3858432,273865⟩,⟨3860480,274007⟩,⟨3862528,274141⟩,⟨3864576,274269⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert488 : chain ⟨3856384,273729⟩ t488 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound488 : ∀ r ∈ t488, r.sound := chain_sound last487 cert488
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last488 : (⟨3864576,274269⟩ : Px).sound := sound488 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t489 : List Px := [⟨3866624,274394⟩,⟨3868672,274537⟩,⟨3870720,274666⟩,⟨3872768,274789⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert489 : chain ⟨3864576,274269⟩ t489 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound489 : ∀ r ∈ t489, r.sound := chain_sound last488 cert489
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last489 : (⟨3872768,274789⟩ : Px).sound := sound489 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t490 : List Px := [⟨3874816,274932⟩,⟨3876864,275061⟩,⟨3878912,275195⟩,⟨3880960,275335⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert490 : chain ⟨3872768,274789⟩ t490 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound490 : ∀ r ∈ t490, r.sound := chain_sound last489 cert490
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last490 : (⟨3880960,275335⟩ : Px).sound := sound490 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t491 : List Px := [⟨3883008,275467⟩,⟨3885056,275597⟩,⟨3887104,275741⟩,⟨3889152,275869⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert491 : chain ⟨3880960,275335⟩ t491 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound491 : ∀ r ∈ t491, r.sound := chain_sound last490 cert491
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last491 : (⟨3889152,275869⟩ : Px).sound := sound491 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t492 : List Px := [⟨3891200,276012⟩,⟨3893248,276159⟩,⟨3895296,276301⟩,⟨3897344,276436⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert492 : chain ⟨3889152,275869⟩ t492 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound492 : ∀ r ∈ t492, r.sound := chain_sound last491 cert492
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last492 : (⟨3897344,276436⟩ : Px).sound := sound492 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t493 : List Px := [⟨3899392,276570⟩,⟨3901440,276697⟩,⟨3903488,276824⟩,⟨3905536,276957⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert493 : chain ⟨3897344,276436⟩ t493 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound493 : ∀ r ∈ t493, r.sound := chain_sound last492 cert493
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last493 : (⟨3905536,276957⟩ : Px).sound := sound493 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t494 : List Px := [⟨3907584,277095⟩,⟨3909632,277237⟩,⟨3911680,277380⟩,⟨3913728,277506⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert494 : chain ⟨3905536,276957⟩ t494 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound494 : ∀ r ∈ t494, r.sound := chain_sound last493 cert494
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last494 : (⟨3913728,277506⟩ : Px).sound := sound494 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t495 : List Px := [⟨3915776,277639⟩,⟨3917824,277769⟩,⟨3919872,277912⟩,⟨3921920,278038⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert495 : chain ⟨3913728,277506⟩ t495 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound495 : ∀ r ∈ t495, r.sound := chain_sound last494 cert495
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last495 : (⟨3921920,278038⟩ : Px).sound := sound495 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t496 : List Px := [⟨3923968,278174⟩,⟨3926016,278318⟩,⟨3928064,278458⟩,⟨3930112,278599⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert496 : chain ⟨3921920,278038⟩ t496 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound496 : ∀ r ∈ t496, r.sound := chain_sound last495 cert496
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last496 : (⟨3930112,278599⟩ : Px).sound := sound496 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t497 : List Px := [⟨3930196,278601⟩,⟨3930197,278602⟩,⟨3932160,278737⟩,⟨3934208,278866⟩,⟨3936256,278997⟩,⟨3938304,279134⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert497 : chain ⟨3930112,278599⟩ t497 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound497 : ∀ r ∈ t497, r.sound := chain_sound last496 cert497
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last497 : (⟨3938304,279134⟩ : Px).sound := sound497 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t498 : List Px := [⟨3940352,279272⟩,⟨3942400,279403⟩,⟨3944448,279547⟩,⟨3946496,279682⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert498 : chain ⟨3938304,279134⟩ t498 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound498 : ∀ r ∈ t498, r.sound := chain_sound last497 cert498
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last498 : (⟨3946496,279682⟩ : Px).sound := sound498 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t499 : List Px := [⟨3948544,279821⟩,⟨3950592,279962⟩,⟨3952640,280098⟩,⟨3954688,280215⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert499 : chain ⟨3946496,279682⟩ t499 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound499 : ∀ r ∈ t499, r.sound := chain_sound last498 cert499
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last499 : (⟨3954688,280215⟩ : Px).sound := sound499 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t500 : List Px := [⟨3956736,280351⟩,⟨3958784,280484⟩,⟨3960832,280614⟩,⟨3962880,280746⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert500 : chain ⟨3954688,280215⟩ t500 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound500 : ∀ r ∈ t500, r.sound := chain_sound last499 cert500
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last500 : (⟨3962880,280746⟩ : Px).sound := sound500 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t501 : List Px := [⟨3964928,280882⟩,⟨3966976,280998⟩,⟨3969024,281133⟩,⟨3971072,281272⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert501 : chain ⟨3962880,280746⟩ t501 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound501 : ∀ r ∈ t501, r.sound := chain_sound last500 cert501
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last501 : (⟨3971072,281272⟩ : Px).sound := sound501 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t502 : List Px := [⟨3973120,281406⟩,⟨3975168,281550⟩,⟨3977216,281689⟩,⟨3979264,281831⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert502 : chain ⟨3971072,281272⟩ t502 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound502 : ∀ r ∈ t502, r.sound := chain_sound last501 cert502
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last502 : (⟨3979264,281831⟩ : Px).sound := sound502 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t503 : List Px := [⟨3981312,281955⟩,⟨3983360,282086⟩,⟨3985408,282209⟩,⟨3987456,282345⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert503 : chain ⟨3979264,281831⟩ t503 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound503 : ∀ r ∈ t503, r.sound := chain_sound last502 cert503
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last503 : (⟨3987456,282345⟩ : Px).sound := sound503 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t504 : List Px := [⟨3989504,282474⟩,⟨3991552,282594⟩,⟨3993600,282743⟩,⟨3995648,282873⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert504 : chain ⟨3987456,282345⟩ t504 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound504 : ∀ r ∈ t504, r.sound := chain_sound last503 cert504
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last504 : (⟨3995648,282873⟩ : Px).sound := sound504 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t505 : List Px := [⟨3997696,282992⟩,⟨3999744,283131⟩,⟨4001792,283272⟩,⟨4003840,283400⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert505 : chain ⟨3995648,282873⟩ t505 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound505 : ∀ r ∈ t505, r.sound := chain_sound last504 cert505
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last505 : (⟨4003840,283400⟩ : Px).sound := sound505 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t506 : List Px := [⟨4005888,283520⟩,⟨4007936,283675⟩,⟨4009984,283805⟩,⟨4012032,283946⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert506 : chain ⟨4003840,283400⟩ t506 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound506 : ∀ r ∈ t506, r.sound := chain_sound last505 cert506
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last506 : (⟨4012032,283946⟩ : Px).sound := sound506 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t507 : List Px := [⟨4014080,284073⟩,⟨4016128,284218⟩,⟨4018176,284349⟩,⟨4020224,284476⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert507 : chain ⟨4012032,283946⟩ t507 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound507 : ∀ r ∈ t507, r.sound := chain_sound last506 cert507
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last507 : (⟨4020224,284476⟩ : Px).sound := sound507 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t508 : List Px := [⟨4022272,284617⟩,⟨4024320,284760⟩,⟨4026368,284897⟩,⟨4028416,285029⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert508 : chain ⟨4020224,284476⟩ t508 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound508 : ∀ r ∈ t508, r.sound := chain_sound last507 cert508
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last508 : (⟨4028416,285029⟩ : Px).sound := sound508 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t509 : List Px := [⟨4028450,285031⟩,⟨4028451,285031⟩,⟨4030464,285162⟩,⟨4032512,285298⟩,⟨4034560,285435⟩,⟨4036608,285582⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert509 : chain ⟨4028416,285029⟩ t509 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound509 : ∀ r ∈ t509, r.sound := chain_sound last508 cert509
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last509 : (⟨4036608,285582⟩ : Px).sound := sound509 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t510 : List Px := [⟨4038656,285721⟩,⟨4040704,285861⟩,⟨4042752,286000⟩,⟨4044800,286142⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert510 : chain ⟨4036608,285582⟩ t510 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound510 : ∀ r ∈ t510, r.sound := chain_sound last509 cert510
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last510 : (⟨4044800,286142⟩ : Px).sound := sound510 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t511 : List Px := [⟨4046848,286283⟩,⟨4048896,286421⟩,⟨4050944,286555⟩,⟨4052992,286682⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert511 : chain ⟨4044800,286142⟩ t511 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound511 : ∀ r ∈ t511, r.sound := chain_sound last510 cert511
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last511 : (⟨4052992,286682⟩ : Px).sound := sound511 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t512 : List Px := [⟨4055040,286809⟩,⟨4057088,286934⟩,⟨4059136,287083⟩,⟨4061184,287212⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert512 : chain ⟨4052992,286682⟩ t512 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound512 : ∀ r ∈ t512, r.sound := chain_sound last511 cert512
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last512 : (⟨4061184,287212⟩ : Px).sound := sound512 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t513 : List Px := [⟨4063232,287346⟩,⟨4065280,287473⟩,⟨4067328,287610⟩,⟨4069376,287748⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert513 : chain ⟨4061184,287212⟩ t513 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound513 : ∀ r ∈ t513, r.sound := chain_sound last512 cert513
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last513 : (⟨4069376,287748⟩ : Px).sound := sound513 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t514 : List Px := [⟨4071424,287877⟩,⟨4073472,288015⟩,⟨4075520,288158⟩,⟨4077568,288293⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert514 : chain ⟨4069376,287748⟩ t514 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound514 : ∀ r ∈ t514, r.sound := chain_sound last513 cert514
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last514 : (⟨4077568,288293⟩ : Px).sound := sound514 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t515 : List Px := [⟨4079616,288429⟩,⟨4081664,288568⟩,⟨4083712,288689⟩,⟨4085760,288825⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert515 : chain ⟨4077568,288293⟩ t515 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound515 : ∀ r ∈ t515, r.sound := chain_sound last514 cert515
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last515 : (⟨4085760,288825⟩ : Px).sound := sound515 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t516 : List Px := [⟨4087808,288969⟩,⟨4089856,289101⟩,⟨4091904,289232⟩,⟨4093952,289376⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert516 : chain ⟨4085760,288825⟩ t516 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound516 : ∀ r ∈ t516, r.sound := chain_sound last515 cert516
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last516 : (⟨4093952,289376⟩ : Px).sound := sound516 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t517 : List Px := [⟨4096000,289511⟩,⟨4098048,289643⟩,⟨4100096,289778⟩,⟨4102144,289904⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert517 : chain ⟨4093952,289376⟩ t517 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound517 : ∀ r ∈ t517, r.sound := chain_sound last516 cert517
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last517 : (⟨4102144,289904⟩ : Px).sound := sound517 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t518 : List Px := [⟨4104192,290035⟩,⟨4106240,290177⟩,⟨4108288,290315⟩,⟨4110336,290460⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert518 : chain ⟨4102144,289904⟩ t518 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound518 : ∀ r ∈ t518, r.sound := chain_sound last517 cert518
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last518 : (⟨4110336,290460⟩ : Px).sound := sound518 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t519 : List Px := [⟨4112384,290594⟩,⟨4114432,290715⟩,⟨4116480,290853⟩,⟨4118528,290975⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert519 : chain ⟨4110336,290460⟩ t519 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound519 : ∀ r ∈ t519, r.sound := chain_sound last518 cert519
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last519 : (⟨4118528,290975⟩ : Px).sound := sound519 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t520 : List Px := [⟨4120576,291100⟩,⟨4122624,291231⟩,⟨4124672,291369⟩,⟨4126720,291502⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert520 : chain ⟨4118528,290975⟩ t520 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound520 : ∀ r ∈ t520, r.sound := chain_sound last519 cert520
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last520 : (⟨4126720,291502⟩ : Px).sound := sound520 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t521 : List Px := [⟨4128768,291640⟩,⟨4129161,291666⟩,⟨4129162,291666⟩,⟨4130816,291768⟩,⟨4132864,291888⟩,⟨4134912,292023⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert521 : chain ⟨4126720,291502⟩ t521 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound521 : ∀ r ∈ t521, r.sound := chain_sound last520 cert521
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last521 : (⟨4134912,292023⟩ : Px).sound := sound521 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t522 : List Px := [⟨4136960,292147⟩,⟨4139008,292283⟩,⟨4141056,292414⟩,⟨4143104,292552⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert522 : chain ⟨4134912,292023⟩ t522 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound522 : ∀ r ∈ t522, r.sound := chain_sound last521 cert522
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last522 : (⟨4143104,292552⟩ : Px).sound := sound522 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t523 : List Px := [⟨4145152,292690⟩,⟨4147200,292813⟩,⟨4149248,292954⟩,⟨4151296,293101⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert523 : chain ⟨4143104,292552⟩ t523 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound523 : ∀ r ∈ t523, r.sound := chain_sound last522 cert523
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last523 : (⟨4151296,293101⟩ : Px).sound := sound523 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t524 : List Px := [⟨4153344,293228⟩,⟨4155392,293363⟩,⟨4157440,293503⟩,⟨4159488,293639⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert524 : chain ⟨4151296,293101⟩ t524 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound524 : ∀ r ∈ t524, r.sound := chain_sound last523 cert524
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last524 : (⟨4159488,293639⟩ : Px).sound := sound524 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t525 : List Px := [⟨4161536,293777⟩,⟨4163584,293926⟩,⟨4165632,294068⟩,⟨4167680,294201⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert525 : chain ⟨4159488,293639⟩ t525 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound525 : ∀ r ∈ t525, r.sound := chain_sound last524 cert525
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last525 : (⟨4167680,294201⟩ : Px).sound := sound525 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t526 : List Px := [⟨4169728,294329⟩,⟨4171776,294454⟩,⟨4173824,294589⟩,⟨4175872,294720⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert526 : chain ⟨4167680,294201⟩ t526 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound526 : ∀ r ∈ t526, r.sound := chain_sound last525 cert526
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last526 : (⟨4175872,294720⟩ : Px).sound := sound526 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t527 : List Px := [⟨4177920,294847⟩,⟨4179968,294992⟩,⟨4182016,295122⟩,⟨4184064,295263⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert527 : chain ⟨4175872,294720⟩ t527 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound527 : ∀ r ∈ t527, r.sound := chain_sound last526 cert527
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last527 : (⟨4184064,295263⟩ : Px).sound := sound527 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t528 : List Px := [⟨4186112,295410⟩,⟨4188160,295540⟩,⟨4190208,295685⟩,⟨4192256,295818⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert528 : chain ⟨4184064,295263⟩ t528 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound528 : ∀ r ∈ t528, r.sound := chain_sound last527 cert528
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last528 : (⟨4192256,295818⟩ : Px).sound := sound528 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t529 : List Px := [⟨4194303,295947⟩]
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem cert529 : chain ⟨4192256,295818⟩ t529 := by decide +kernel
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem sound529 : ∀ r ∈ t529, r.sound := chain_sound last528 cert529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem last529 : (⟨4194303,295947⟩ : Px).sound := sound529 _ (by decide +kernel)
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_0_1 := t0 ++ t1
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_0_1 : ∀ r ∈ t_0_1, r.sound := appendSound sound0 sound1
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_0_2 := t_0_1 ++ t2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_0_2 : ∀ r ∈ t_0_2, r.sound := appendSound s_0_1 sound2
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_3_4 := t3 ++ t4
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_3_4 : ∀ r ∈ t_3_4, r.sound := appendSound sound3 sound4
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_0_4 := t_0_2 ++ t_3_4
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_0_4 : ∀ r ∈ t_0_4, r.sound := appendSound s_0_2 s_3_4
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_5_6 := t5 ++ t6
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_5_6 : ∀ r ∈ t_5_6, r.sound := appendSound sound5 sound6
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_7_8 := t7 ++ t8
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_7_8 : ∀ r ∈ t_7_8, r.sound := appendSound sound7 sound8
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_5_8 := t_5_6 ++ t_7_8
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_5_8 : ∀ r ∈ t_5_8, r.sound := appendSound s_5_6 s_7_8
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_0_8 := t_0_4 ++ t_5_8
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_0_8 : ∀ r ∈ t_0_8, r.sound := appendSound s_0_4 s_5_8
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_9_10 := t9 ++ t10
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_9_10 : ∀ r ∈ t_9_10, r.sound := appendSound sound9 sound10
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_11_12 := t11 ++ t12
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_11_12 : ∀ r ∈ t_11_12, r.sound := appendSound sound11 sound12
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_9_12 := t_9_10 ++ t_11_12
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_9_12 : ∀ r ∈ t_9_12, r.sound := appendSound s_9_10 s_11_12
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_13_14 := t13 ++ t14
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_13_14 : ∀ r ∈ t_13_14, r.sound := appendSound sound13 sound14
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_15_16 := t15 ++ t16
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_15_16 : ∀ r ∈ t_15_16, r.sound := appendSound sound15 sound16
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_13_16 := t_13_14 ++ t_15_16
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_13_16 : ∀ r ∈ t_13_16, r.sound := appendSound s_13_14 s_15_16
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_9_16 := t_9_12 ++ t_13_16
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_9_16 : ∀ r ∈ t_9_16, r.sound := appendSound s_9_12 s_13_16
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_0_16 := t_0_8 ++ t_9_16
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_0_16 : ∀ r ∈ t_0_16, r.sound := appendSound s_0_8 s_9_16
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_17_18 := t17 ++ t18
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_17_18 : ∀ r ∈ t_17_18, r.sound := appendSound sound17 sound18
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_17_19 := t_17_18 ++ t19
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_17_19 : ∀ r ∈ t_17_19, r.sound := appendSound s_17_18 sound19
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_20_21 := t20 ++ t21
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_20_21 : ∀ r ∈ t_20_21, r.sound := appendSound sound20 sound21
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_17_21 := t_17_19 ++ t_20_21
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_17_21 : ∀ r ∈ t_17_21, r.sound := appendSound s_17_19 s_20_21
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_22_23 := t22 ++ t23
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_22_23 : ∀ r ∈ t_22_23, r.sound := appendSound sound22 sound23
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_24_25 := t24 ++ t25
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_24_25 : ∀ r ∈ t_24_25, r.sound := appendSound sound24 sound25
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_22_25 := t_22_23 ++ t_24_25
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_22_25 : ∀ r ∈ t_22_25, r.sound := appendSound s_22_23 s_24_25
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_17_25 := t_17_21 ++ t_22_25
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_17_25 : ∀ r ∈ t_17_25, r.sound := appendSound s_17_21 s_22_25
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_26_27 := t26 ++ t27
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_26_27 : ∀ r ∈ t_26_27, r.sound := appendSound sound26 sound27
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_28_29 := t28 ++ t29
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_28_29 : ∀ r ∈ t_28_29, r.sound := appendSound sound28 sound29
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_26_29 := t_26_27 ++ t_28_29
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_26_29 : ∀ r ∈ t_26_29, r.sound := appendSound s_26_27 s_28_29
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_30_31 := t30 ++ t31
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_30_31 : ∀ r ∈ t_30_31, r.sound := appendSound sound30 sound31
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_32_33 := t32 ++ t33
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_32_33 : ∀ r ∈ t_32_33, r.sound := appendSound sound32 sound33
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_30_33 := t_30_31 ++ t_32_33
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_30_33 : ∀ r ∈ t_30_33, r.sound := appendSound s_30_31 s_32_33
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_26_33 := t_26_29 ++ t_30_33
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_26_33 : ∀ r ∈ t_26_33, r.sound := appendSound s_26_29 s_30_33
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_17_33 := t_17_25 ++ t_26_33
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_17_33 : ∀ r ∈ t_17_33, r.sound := appendSound s_17_25 s_26_33
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_0_33 := t_0_16 ++ t_17_33
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_0_33 : ∀ r ∈ t_0_33, r.sound := appendSound s_0_16 s_17_33
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_34_35 := t34 ++ t35
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_34_35 : ∀ r ∈ t_34_35, r.sound := appendSound sound34 sound35
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_34_36 := t_34_35 ++ t36
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_34_36 : ∀ r ∈ t_34_36, r.sound := appendSound s_34_35 sound36
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_37_38 := t37 ++ t38
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_37_38 : ∀ r ∈ t_37_38, r.sound := appendSound sound37 sound38
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_34_38 := t_34_36 ++ t_37_38
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_34_38 : ∀ r ∈ t_34_38, r.sound := appendSound s_34_36 s_37_38
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_39_40 := t39 ++ t40
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_39_40 : ∀ r ∈ t_39_40, r.sound := appendSound sound39 sound40
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_41_42 := t41 ++ t42
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_41_42 : ∀ r ∈ t_41_42, r.sound := appendSound sound41 sound42
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_39_42 := t_39_40 ++ t_41_42
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_39_42 : ∀ r ∈ t_39_42, r.sound := appendSound s_39_40 s_41_42
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_34_42 := t_34_38 ++ t_39_42
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_34_42 : ∀ r ∈ t_34_42, r.sound := appendSound s_34_38 s_39_42
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_43_44 := t43 ++ t44
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_43_44 : ∀ r ∈ t_43_44, r.sound := appendSound sound43 sound44
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_45_46 := t45 ++ t46
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_45_46 : ∀ r ∈ t_45_46, r.sound := appendSound sound45 sound46
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_43_46 := t_43_44 ++ t_45_46
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_43_46 : ∀ r ∈ t_43_46, r.sound := appendSound s_43_44 s_45_46
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_47_48 := t47 ++ t48
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_47_48 : ∀ r ∈ t_47_48, r.sound := appendSound sound47 sound48
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_49_50 := t49 ++ t50
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_49_50 : ∀ r ∈ t_49_50, r.sound := appendSound sound49 sound50
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_47_50 := t_47_48 ++ t_49_50
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_47_50 : ∀ r ∈ t_47_50, r.sound := appendSound s_47_48 s_49_50
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_43_50 := t_43_46 ++ t_47_50
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_43_50 : ∀ r ∈ t_43_50, r.sound := appendSound s_43_46 s_47_50
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_34_50 := t_34_42 ++ t_43_50
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_34_50 : ∀ r ∈ t_34_50, r.sound := appendSound s_34_42 s_43_50
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_51_52 := t51 ++ t52
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_51_52 : ∀ r ∈ t_51_52, r.sound := appendSound sound51 sound52
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_53_54 := t53 ++ t54
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_53_54 : ∀ r ∈ t_53_54, r.sound := appendSound sound53 sound54
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_51_54 := t_51_52 ++ t_53_54
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_51_54 : ∀ r ∈ t_51_54, r.sound := appendSound s_51_52 s_53_54
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_55_56 := t55 ++ t56
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_55_56 : ∀ r ∈ t_55_56, r.sound := appendSound sound55 sound56
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_57_58 := t57 ++ t58
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_57_58 : ∀ r ∈ t_57_58, r.sound := appendSound sound57 sound58
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_55_58 := t_55_56 ++ t_57_58
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_55_58 : ∀ r ∈ t_55_58, r.sound := appendSound s_55_56 s_57_58
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_51_58 := t_51_54 ++ t_55_58
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_51_58 : ∀ r ∈ t_51_58, r.sound := appendSound s_51_54 s_55_58
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_59_60 := t59 ++ t60
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_59_60 : ∀ r ∈ t_59_60, r.sound := appendSound sound59 sound60
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_61_62 := t61 ++ t62
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_61_62 : ∀ r ∈ t_61_62, r.sound := appendSound sound61 sound62
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_59_62 := t_59_60 ++ t_61_62
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_59_62 : ∀ r ∈ t_59_62, r.sound := appendSound s_59_60 s_61_62
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_63_64 := t63 ++ t64
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_63_64 : ∀ r ∈ t_63_64, r.sound := appendSound sound63 sound64
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_65_66 := t65 ++ t66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_65_66 : ∀ r ∈ t_65_66, r.sound := appendSound sound65 sound66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_63_66 := t_63_64 ++ t_65_66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_63_66 : ∀ r ∈ t_63_66, r.sound := appendSound s_63_64 s_65_66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_59_66 := t_59_62 ++ t_63_66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_59_66 : ∀ r ∈ t_59_66, r.sound := appendSound s_59_62 s_63_66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_51_66 := t_51_58 ++ t_59_66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_51_66 : ∀ r ∈ t_51_66, r.sound := appendSound s_51_58 s_59_66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_34_66 := t_34_50 ++ t_51_66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_34_66 : ∀ r ∈ t_34_66, r.sound := appendSound s_34_50 s_51_66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_0_66 := t_0_33 ++ t_34_66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_0_66 : ∀ r ∈ t_0_66, r.sound := appendSound s_0_33 s_34_66
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_67_68 := t67 ++ t68
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_67_68 : ∀ r ∈ t_67_68, r.sound := appendSound sound67 sound68
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_67_69 := t_67_68 ++ t69
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_67_69 : ∀ r ∈ t_67_69, r.sound := appendSound s_67_68 sound69
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_70_71 := t70 ++ t71
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_70_71 : ∀ r ∈ t_70_71, r.sound := appendSound sound70 sound71
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_67_71 := t_67_69 ++ t_70_71
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_67_71 : ∀ r ∈ t_67_71, r.sound := appendSound s_67_69 s_70_71
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_72_73 := t72 ++ t73
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_72_73 : ∀ r ∈ t_72_73, r.sound := appendSound sound72 sound73
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_74_75 := t74 ++ t75
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_74_75 : ∀ r ∈ t_74_75, r.sound := appendSound sound74 sound75
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_72_75 := t_72_73 ++ t_74_75
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_72_75 : ∀ r ∈ t_72_75, r.sound := appendSound s_72_73 s_74_75
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_67_75 := t_67_71 ++ t_72_75
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_67_75 : ∀ r ∈ t_67_75, r.sound := appendSound s_67_71 s_72_75
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_76_77 := t76 ++ t77
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_76_77 : ∀ r ∈ t_76_77, r.sound := appendSound sound76 sound77
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_78_79 := t78 ++ t79
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_78_79 : ∀ r ∈ t_78_79, r.sound := appendSound sound78 sound79
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_76_79 := t_76_77 ++ t_78_79
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_76_79 : ∀ r ∈ t_76_79, r.sound := appendSound s_76_77 s_78_79
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_80_81 := t80 ++ t81
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_80_81 : ∀ r ∈ t_80_81, r.sound := appendSound sound80 sound81
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_82_83 := t82 ++ t83
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_82_83 : ∀ r ∈ t_82_83, r.sound := appendSound sound82 sound83
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_80_83 := t_80_81 ++ t_82_83
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_80_83 : ∀ r ∈ t_80_83, r.sound := appendSound s_80_81 s_82_83
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_76_83 := t_76_79 ++ t_80_83
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_76_83 : ∀ r ∈ t_76_83, r.sound := appendSound s_76_79 s_80_83
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_67_83 := t_67_75 ++ t_76_83
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_67_83 : ∀ r ∈ t_67_83, r.sound := appendSound s_67_75 s_76_83
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_84_85 := t84 ++ t85
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_84_85 : ∀ r ∈ t_84_85, r.sound := appendSound sound84 sound85
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_86_87 := t86 ++ t87
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_86_87 : ∀ r ∈ t_86_87, r.sound := appendSound sound86 sound87
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_84_87 := t_84_85 ++ t_86_87
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_84_87 : ∀ r ∈ t_84_87, r.sound := appendSound s_84_85 s_86_87
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_88_89 := t88 ++ t89
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_88_89 : ∀ r ∈ t_88_89, r.sound := appendSound sound88 sound89
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_90_91 := t90 ++ t91
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_90_91 : ∀ r ∈ t_90_91, r.sound := appendSound sound90 sound91
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_88_91 := t_88_89 ++ t_90_91
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_88_91 : ∀ r ∈ t_88_91, r.sound := appendSound s_88_89 s_90_91
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_84_91 := t_84_87 ++ t_88_91
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_84_91 : ∀ r ∈ t_84_91, r.sound := appendSound s_84_87 s_88_91
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_92_93 := t92 ++ t93
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_92_93 : ∀ r ∈ t_92_93, r.sound := appendSound sound92 sound93
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_94_95 := t94 ++ t95
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_94_95 : ∀ r ∈ t_94_95, r.sound := appendSound sound94 sound95
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_92_95 := t_92_93 ++ t_94_95
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_92_95 : ∀ r ∈ t_92_95, r.sound := appendSound s_92_93 s_94_95
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_96_97 := t96 ++ t97
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_96_97 : ∀ r ∈ t_96_97, r.sound := appendSound sound96 sound97
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_98_99 := t98 ++ t99
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_98_99 : ∀ r ∈ t_98_99, r.sound := appendSound sound98 sound99
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_96_99 := t_96_97 ++ t_98_99
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_96_99 : ∀ r ∈ t_96_99, r.sound := appendSound s_96_97 s_98_99
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_92_99 := t_92_95 ++ t_96_99
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_92_99 : ∀ r ∈ t_92_99, r.sound := appendSound s_92_95 s_96_99
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_84_99 := t_84_91 ++ t_92_99
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_84_99 : ∀ r ∈ t_84_99, r.sound := appendSound s_84_91 s_92_99
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_67_99 := t_67_83 ++ t_84_99
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_67_99 : ∀ r ∈ t_67_99, r.sound := appendSound s_67_83 s_84_99
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_100_101 := t100 ++ t101
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_100_101 : ∀ r ∈ t_100_101, r.sound := appendSound sound100 sound101
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_100_102 := t_100_101 ++ t102
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_100_102 : ∀ r ∈ t_100_102, r.sound := appendSound s_100_101 sound102
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_103_104 := t103 ++ t104
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_103_104 : ∀ r ∈ t_103_104, r.sound := appendSound sound103 sound104
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_100_104 := t_100_102 ++ t_103_104
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_100_104 : ∀ r ∈ t_100_104, r.sound := appendSound s_100_102 s_103_104
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_105_106 := t105 ++ t106
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_105_106 : ∀ r ∈ t_105_106, r.sound := appendSound sound105 sound106
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_107_108 := t107 ++ t108
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_107_108 : ∀ r ∈ t_107_108, r.sound := appendSound sound107 sound108
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_105_108 := t_105_106 ++ t_107_108
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_105_108 : ∀ r ∈ t_105_108, r.sound := appendSound s_105_106 s_107_108
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_100_108 := t_100_104 ++ t_105_108
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_100_108 : ∀ r ∈ t_100_108, r.sound := appendSound s_100_104 s_105_108
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_109_110 := t109 ++ t110
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_109_110 : ∀ r ∈ t_109_110, r.sound := appendSound sound109 sound110
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_111_112 := t111 ++ t112
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_111_112 : ∀ r ∈ t_111_112, r.sound := appendSound sound111 sound112
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_109_112 := t_109_110 ++ t_111_112
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_109_112 : ∀ r ∈ t_109_112, r.sound := appendSound s_109_110 s_111_112
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_113_114 := t113 ++ t114
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_113_114 : ∀ r ∈ t_113_114, r.sound := appendSound sound113 sound114
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_115_116 := t115 ++ t116
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_115_116 : ∀ r ∈ t_115_116, r.sound := appendSound sound115 sound116
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_113_116 := t_113_114 ++ t_115_116
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_113_116 : ∀ r ∈ t_113_116, r.sound := appendSound s_113_114 s_115_116
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_109_116 := t_109_112 ++ t_113_116
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_109_116 : ∀ r ∈ t_109_116, r.sound := appendSound s_109_112 s_113_116
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_100_116 := t_100_108 ++ t_109_116
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_100_116 : ∀ r ∈ t_100_116, r.sound := appendSound s_100_108 s_109_116
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_117_118 := t117 ++ t118
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_117_118 : ∀ r ∈ t_117_118, r.sound := appendSound sound117 sound118
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_119_120 := t119 ++ t120
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_119_120 : ∀ r ∈ t_119_120, r.sound := appendSound sound119 sound120
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_117_120 := t_117_118 ++ t_119_120
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_117_120 : ∀ r ∈ t_117_120, r.sound := appendSound s_117_118 s_119_120
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_121_122 := t121 ++ t122
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_121_122 : ∀ r ∈ t_121_122, r.sound := appendSound sound121 sound122
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_123_124 := t123 ++ t124
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_123_124 : ∀ r ∈ t_123_124, r.sound := appendSound sound123 sound124
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_121_124 := t_121_122 ++ t_123_124
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_121_124 : ∀ r ∈ t_121_124, r.sound := appendSound s_121_122 s_123_124
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_117_124 := t_117_120 ++ t_121_124
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_117_124 : ∀ r ∈ t_117_124, r.sound := appendSound s_117_120 s_121_124
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_125_126 := t125 ++ t126
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_125_126 : ∀ r ∈ t_125_126, r.sound := appendSound sound125 sound126
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_127_128 := t127 ++ t128
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_127_128 : ∀ r ∈ t_127_128, r.sound := appendSound sound127 sound128
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_125_128 := t_125_126 ++ t_127_128
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_125_128 : ∀ r ∈ t_125_128, r.sound := appendSound s_125_126 s_127_128
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_129_130 := t129 ++ t130
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_129_130 : ∀ r ∈ t_129_130, r.sound := appendSound sound129 sound130
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_131_132 := t131 ++ t132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_131_132 : ∀ r ∈ t_131_132, r.sound := appendSound sound131 sound132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_129_132 := t_129_130 ++ t_131_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_129_132 : ∀ r ∈ t_129_132, r.sound := appendSound s_129_130 s_131_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_125_132 := t_125_128 ++ t_129_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_125_132 : ∀ r ∈ t_125_132, r.sound := appendSound s_125_128 s_129_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_117_132 := t_117_124 ++ t_125_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_117_132 : ∀ r ∈ t_117_132, r.sound := appendSound s_117_124 s_125_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_100_132 := t_100_116 ++ t_117_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_100_132 : ∀ r ∈ t_100_132, r.sound := appendSound s_100_116 s_117_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_67_132 := t_67_99 ++ t_100_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_67_132 : ∀ r ∈ t_67_132, r.sound := appendSound s_67_99 s_100_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_0_132 := t_0_66 ++ t_67_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_0_132 : ∀ r ∈ t_0_132, r.sound := appendSound s_0_66 s_67_132
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_133_134 := t133 ++ t134
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_133_134 : ∀ r ∈ t_133_134, r.sound := appendSound sound133 sound134
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_133_135 := t_133_134 ++ t135
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_133_135 : ∀ r ∈ t_133_135, r.sound := appendSound s_133_134 sound135
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_136_137 := t136 ++ t137
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_136_137 : ∀ r ∈ t_136_137, r.sound := appendSound sound136 sound137
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_133_137 := t_133_135 ++ t_136_137
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_133_137 : ∀ r ∈ t_133_137, r.sound := appendSound s_133_135 s_136_137
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_138_139 := t138 ++ t139
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_138_139 : ∀ r ∈ t_138_139, r.sound := appendSound sound138 sound139
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_140_141 := t140 ++ t141
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_140_141 : ∀ r ∈ t_140_141, r.sound := appendSound sound140 sound141
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_138_141 := t_138_139 ++ t_140_141
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_138_141 : ∀ r ∈ t_138_141, r.sound := appendSound s_138_139 s_140_141
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_133_141 := t_133_137 ++ t_138_141
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_133_141 : ∀ r ∈ t_133_141, r.sound := appendSound s_133_137 s_138_141
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_142_143 := t142 ++ t143
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_142_143 : ∀ r ∈ t_142_143, r.sound := appendSound sound142 sound143
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_144_145 := t144 ++ t145
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_144_145 : ∀ r ∈ t_144_145, r.sound := appendSound sound144 sound145
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_142_145 := t_142_143 ++ t_144_145
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_142_145 : ∀ r ∈ t_142_145, r.sound := appendSound s_142_143 s_144_145
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_146_147 := t146 ++ t147
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_146_147 : ∀ r ∈ t_146_147, r.sound := appendSound sound146 sound147
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_148_149 := t148 ++ t149
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_148_149 : ∀ r ∈ t_148_149, r.sound := appendSound sound148 sound149
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_146_149 := t_146_147 ++ t_148_149
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_146_149 : ∀ r ∈ t_146_149, r.sound := appendSound s_146_147 s_148_149
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_142_149 := t_142_145 ++ t_146_149
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_142_149 : ∀ r ∈ t_142_149, r.sound := appendSound s_142_145 s_146_149
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_133_149 := t_133_141 ++ t_142_149
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_133_149 : ∀ r ∈ t_133_149, r.sound := appendSound s_133_141 s_142_149
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_150_151 := t150 ++ t151
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_150_151 : ∀ r ∈ t_150_151, r.sound := appendSound sound150 sound151
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_152_153 := t152 ++ t153
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_152_153 : ∀ r ∈ t_152_153, r.sound := appendSound sound152 sound153
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_150_153 := t_150_151 ++ t_152_153
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_150_153 : ∀ r ∈ t_150_153, r.sound := appendSound s_150_151 s_152_153
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_154_155 := t154 ++ t155
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_154_155 : ∀ r ∈ t_154_155, r.sound := appendSound sound154 sound155
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_156_157 := t156 ++ t157
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_156_157 : ∀ r ∈ t_156_157, r.sound := appendSound sound156 sound157
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_154_157 := t_154_155 ++ t_156_157
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_154_157 : ∀ r ∈ t_154_157, r.sound := appendSound s_154_155 s_156_157
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_150_157 := t_150_153 ++ t_154_157
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_150_157 : ∀ r ∈ t_150_157, r.sound := appendSound s_150_153 s_154_157
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_158_159 := t158 ++ t159
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_158_159 : ∀ r ∈ t_158_159, r.sound := appendSound sound158 sound159
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_160_161 := t160 ++ t161
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_160_161 : ∀ r ∈ t_160_161, r.sound := appendSound sound160 sound161
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_158_161 := t_158_159 ++ t_160_161
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_158_161 : ∀ r ∈ t_158_161, r.sound := appendSound s_158_159 s_160_161
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_162_163 := t162 ++ t163
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_162_163 : ∀ r ∈ t_162_163, r.sound := appendSound sound162 sound163
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_164_165 := t164 ++ t165
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_164_165 : ∀ r ∈ t_164_165, r.sound := appendSound sound164 sound165
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_162_165 := t_162_163 ++ t_164_165
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_162_165 : ∀ r ∈ t_162_165, r.sound := appendSound s_162_163 s_164_165
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_158_165 := t_158_161 ++ t_162_165
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_158_165 : ∀ r ∈ t_158_165, r.sound := appendSound s_158_161 s_162_165
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_150_165 := t_150_157 ++ t_158_165
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_150_165 : ∀ r ∈ t_150_165, r.sound := appendSound s_150_157 s_158_165
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_133_165 := t_133_149 ++ t_150_165
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_133_165 : ∀ r ∈ t_133_165, r.sound := appendSound s_133_149 s_150_165
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_166_167 := t166 ++ t167
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_166_167 : ∀ r ∈ t_166_167, r.sound := appendSound sound166 sound167
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_166_168 := t_166_167 ++ t168
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_166_168 : ∀ r ∈ t_166_168, r.sound := appendSound s_166_167 sound168
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_169_170 := t169 ++ t170
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_169_170 : ∀ r ∈ t_169_170, r.sound := appendSound sound169 sound170
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_166_170 := t_166_168 ++ t_169_170
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_166_170 : ∀ r ∈ t_166_170, r.sound := appendSound s_166_168 s_169_170
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_171_172 := t171 ++ t172
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_171_172 : ∀ r ∈ t_171_172, r.sound := appendSound sound171 sound172
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_173_174 := t173 ++ t174
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_173_174 : ∀ r ∈ t_173_174, r.sound := appendSound sound173 sound174
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_171_174 := t_171_172 ++ t_173_174
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_171_174 : ∀ r ∈ t_171_174, r.sound := appendSound s_171_172 s_173_174
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_166_174 := t_166_170 ++ t_171_174
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_166_174 : ∀ r ∈ t_166_174, r.sound := appendSound s_166_170 s_171_174
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_175_176 := t175 ++ t176
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_175_176 : ∀ r ∈ t_175_176, r.sound := appendSound sound175 sound176
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_177_178 := t177 ++ t178
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_177_178 : ∀ r ∈ t_177_178, r.sound := appendSound sound177 sound178
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_175_178 := t_175_176 ++ t_177_178
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_175_178 : ∀ r ∈ t_175_178, r.sound := appendSound s_175_176 s_177_178
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_179_180 := t179 ++ t180
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_179_180 : ∀ r ∈ t_179_180, r.sound := appendSound sound179 sound180
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_181_182 := t181 ++ t182
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_181_182 : ∀ r ∈ t_181_182, r.sound := appendSound sound181 sound182
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_179_182 := t_179_180 ++ t_181_182
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_179_182 : ∀ r ∈ t_179_182, r.sound := appendSound s_179_180 s_181_182
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_175_182 := t_175_178 ++ t_179_182
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_175_182 : ∀ r ∈ t_175_182, r.sound := appendSound s_175_178 s_179_182
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_166_182 := t_166_174 ++ t_175_182
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_166_182 : ∀ r ∈ t_166_182, r.sound := appendSound s_166_174 s_175_182
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_183_184 := t183 ++ t184
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_183_184 : ∀ r ∈ t_183_184, r.sound := appendSound sound183 sound184
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_185_186 := t185 ++ t186
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_185_186 : ∀ r ∈ t_185_186, r.sound := appendSound sound185 sound186
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_183_186 := t_183_184 ++ t_185_186
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_183_186 : ∀ r ∈ t_183_186, r.sound := appendSound s_183_184 s_185_186
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_187_188 := t187 ++ t188
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_187_188 : ∀ r ∈ t_187_188, r.sound := appendSound sound187 sound188
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_189_190 := t189 ++ t190
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_189_190 : ∀ r ∈ t_189_190, r.sound := appendSound sound189 sound190
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_187_190 := t_187_188 ++ t_189_190
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_187_190 : ∀ r ∈ t_187_190, r.sound := appendSound s_187_188 s_189_190
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_183_190 := t_183_186 ++ t_187_190
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_183_190 : ∀ r ∈ t_183_190, r.sound := appendSound s_183_186 s_187_190
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_191_192 := t191 ++ t192
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_191_192 : ∀ r ∈ t_191_192, r.sound := appendSound sound191 sound192
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_193_194 := t193 ++ t194
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_193_194 : ∀ r ∈ t_193_194, r.sound := appendSound sound193 sound194
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_191_194 := t_191_192 ++ t_193_194
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_191_194 : ∀ r ∈ t_191_194, r.sound := appendSound s_191_192 s_193_194
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_195_196 := t195 ++ t196
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_195_196 : ∀ r ∈ t_195_196, r.sound := appendSound sound195 sound196
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_197_198 := t197 ++ t198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_197_198 : ∀ r ∈ t_197_198, r.sound := appendSound sound197 sound198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_195_198 := t_195_196 ++ t_197_198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_195_198 : ∀ r ∈ t_195_198, r.sound := appendSound s_195_196 s_197_198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_191_198 := t_191_194 ++ t_195_198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_191_198 : ∀ r ∈ t_191_198, r.sound := appendSound s_191_194 s_195_198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_183_198 := t_183_190 ++ t_191_198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_183_198 : ∀ r ∈ t_183_198, r.sound := appendSound s_183_190 s_191_198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_166_198 := t_166_182 ++ t_183_198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_166_198 : ∀ r ∈ t_166_198, r.sound := appendSound s_166_182 s_183_198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_133_198 := t_133_165 ++ t_166_198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_133_198 : ∀ r ∈ t_133_198, r.sound := appendSound s_133_165 s_166_198
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_199_200 := t199 ++ t200
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_199_200 : ∀ r ∈ t_199_200, r.sound := appendSound sound199 sound200
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_199_201 := t_199_200 ++ t201
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_199_201 : ∀ r ∈ t_199_201, r.sound := appendSound s_199_200 sound201
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_202_203 := t202 ++ t203
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_202_203 : ∀ r ∈ t_202_203, r.sound := appendSound sound202 sound203
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_199_203 := t_199_201 ++ t_202_203
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_199_203 : ∀ r ∈ t_199_203, r.sound := appendSound s_199_201 s_202_203
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_204_205 := t204 ++ t205
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_204_205 : ∀ r ∈ t_204_205, r.sound := appendSound sound204 sound205
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_206_207 := t206 ++ t207
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_206_207 : ∀ r ∈ t_206_207, r.sound := appendSound sound206 sound207
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_204_207 := t_204_205 ++ t_206_207
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_204_207 : ∀ r ∈ t_204_207, r.sound := appendSound s_204_205 s_206_207
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_199_207 := t_199_203 ++ t_204_207
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_199_207 : ∀ r ∈ t_199_207, r.sound := appendSound s_199_203 s_204_207
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_208_209 := t208 ++ t209
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_208_209 : ∀ r ∈ t_208_209, r.sound := appendSound sound208 sound209
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_210_211 := t210 ++ t211
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_210_211 : ∀ r ∈ t_210_211, r.sound := appendSound sound210 sound211
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_208_211 := t_208_209 ++ t_210_211
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_208_211 : ∀ r ∈ t_208_211, r.sound := appendSound s_208_209 s_210_211
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_212_213 := t212 ++ t213
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_212_213 : ∀ r ∈ t_212_213, r.sound := appendSound sound212 sound213
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_214_215 := t214 ++ t215
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_214_215 : ∀ r ∈ t_214_215, r.sound := appendSound sound214 sound215
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_212_215 := t_212_213 ++ t_214_215
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_212_215 : ∀ r ∈ t_212_215, r.sound := appendSound s_212_213 s_214_215
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_208_215 := t_208_211 ++ t_212_215
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_208_215 : ∀ r ∈ t_208_215, r.sound := appendSound s_208_211 s_212_215
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_199_215 := t_199_207 ++ t_208_215
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_199_215 : ∀ r ∈ t_199_215, r.sound := appendSound s_199_207 s_208_215
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_216_217 := t216 ++ t217
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_216_217 : ∀ r ∈ t_216_217, r.sound := appendSound sound216 sound217
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_218_219 := t218 ++ t219
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_218_219 : ∀ r ∈ t_218_219, r.sound := appendSound sound218 sound219
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_216_219 := t_216_217 ++ t_218_219
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_216_219 : ∀ r ∈ t_216_219, r.sound := appendSound s_216_217 s_218_219
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_220_221 := t220 ++ t221
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_220_221 : ∀ r ∈ t_220_221, r.sound := appendSound sound220 sound221
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_222_223 := t222 ++ t223
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_222_223 : ∀ r ∈ t_222_223, r.sound := appendSound sound222 sound223
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_220_223 := t_220_221 ++ t_222_223
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_220_223 : ∀ r ∈ t_220_223, r.sound := appendSound s_220_221 s_222_223
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_216_223 := t_216_219 ++ t_220_223
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_216_223 : ∀ r ∈ t_216_223, r.sound := appendSound s_216_219 s_220_223
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_224_225 := t224 ++ t225
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_224_225 : ∀ r ∈ t_224_225, r.sound := appendSound sound224 sound225
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_226_227 := t226 ++ t227
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_226_227 : ∀ r ∈ t_226_227, r.sound := appendSound sound226 sound227
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_224_227 := t_224_225 ++ t_226_227
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_224_227 : ∀ r ∈ t_224_227, r.sound := appendSound s_224_225 s_226_227
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_228_229 := t228 ++ t229
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_228_229 : ∀ r ∈ t_228_229, r.sound := appendSound sound228 sound229
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_230_231 := t230 ++ t231
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_230_231 : ∀ r ∈ t_230_231, r.sound := appendSound sound230 sound231
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_228_231 := t_228_229 ++ t_230_231
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_228_231 : ∀ r ∈ t_228_231, r.sound := appendSound s_228_229 s_230_231
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_224_231 := t_224_227 ++ t_228_231
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_224_231 : ∀ r ∈ t_224_231, r.sound := appendSound s_224_227 s_228_231
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_216_231 := t_216_223 ++ t_224_231
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_216_231 : ∀ r ∈ t_216_231, r.sound := appendSound s_216_223 s_224_231
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_199_231 := t_199_215 ++ t_216_231
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_199_231 : ∀ r ∈ t_199_231, r.sound := appendSound s_199_215 s_216_231
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_232_233 := t232 ++ t233
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_232_233 : ∀ r ∈ t_232_233, r.sound := appendSound sound232 sound233
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_232_234 := t_232_233 ++ t234
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_232_234 : ∀ r ∈ t_232_234, r.sound := appendSound s_232_233 sound234
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_235_236 := t235 ++ t236
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_235_236 : ∀ r ∈ t_235_236, r.sound := appendSound sound235 sound236
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_232_236 := t_232_234 ++ t_235_236
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_232_236 : ∀ r ∈ t_232_236, r.sound := appendSound s_232_234 s_235_236
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_237_238 := t237 ++ t238
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_237_238 : ∀ r ∈ t_237_238, r.sound := appendSound sound237 sound238
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_239_240 := t239 ++ t240
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_239_240 : ∀ r ∈ t_239_240, r.sound := appendSound sound239 sound240
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_237_240 := t_237_238 ++ t_239_240
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_237_240 : ∀ r ∈ t_237_240, r.sound := appendSound s_237_238 s_239_240
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_232_240 := t_232_236 ++ t_237_240
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_232_240 : ∀ r ∈ t_232_240, r.sound := appendSound s_232_236 s_237_240
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_241_242 := t241 ++ t242
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_241_242 : ∀ r ∈ t_241_242, r.sound := appendSound sound241 sound242
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_243_244 := t243 ++ t244
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_243_244 : ∀ r ∈ t_243_244, r.sound := appendSound sound243 sound244
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_241_244 := t_241_242 ++ t_243_244
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_241_244 : ∀ r ∈ t_241_244, r.sound := appendSound s_241_242 s_243_244
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_245_246 := t245 ++ t246
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_245_246 : ∀ r ∈ t_245_246, r.sound := appendSound sound245 sound246
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_247_248 := t247 ++ t248
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_247_248 : ∀ r ∈ t_247_248, r.sound := appendSound sound247 sound248
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_245_248 := t_245_246 ++ t_247_248
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_245_248 : ∀ r ∈ t_245_248, r.sound := appendSound s_245_246 s_247_248
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_241_248 := t_241_244 ++ t_245_248
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_241_248 : ∀ r ∈ t_241_248, r.sound := appendSound s_241_244 s_245_248
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_232_248 := t_232_240 ++ t_241_248
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_232_248 : ∀ r ∈ t_232_248, r.sound := appendSound s_232_240 s_241_248
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_249_250 := t249 ++ t250
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_249_250 : ∀ r ∈ t_249_250, r.sound := appendSound sound249 sound250
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_251_252 := t251 ++ t252
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_251_252 : ∀ r ∈ t_251_252, r.sound := appendSound sound251 sound252
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_249_252 := t_249_250 ++ t_251_252
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_249_252 : ∀ r ∈ t_249_252, r.sound := appendSound s_249_250 s_251_252
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_253_254 := t253 ++ t254
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_253_254 : ∀ r ∈ t_253_254, r.sound := appendSound sound253 sound254
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_255_256 := t255 ++ t256
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_255_256 : ∀ r ∈ t_255_256, r.sound := appendSound sound255 sound256
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_253_256 := t_253_254 ++ t_255_256
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_253_256 : ∀ r ∈ t_253_256, r.sound := appendSound s_253_254 s_255_256
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_249_256 := t_249_252 ++ t_253_256
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_249_256 : ∀ r ∈ t_249_256, r.sound := appendSound s_249_252 s_253_256
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_257_258 := t257 ++ t258
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_257_258 : ∀ r ∈ t_257_258, r.sound := appendSound sound257 sound258
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_259_260 := t259 ++ t260
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_259_260 : ∀ r ∈ t_259_260, r.sound := appendSound sound259 sound260
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_257_260 := t_257_258 ++ t_259_260
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_257_260 : ∀ r ∈ t_257_260, r.sound := appendSound s_257_258 s_259_260
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_261_262 := t261 ++ t262
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_261_262 : ∀ r ∈ t_261_262, r.sound := appendSound sound261 sound262
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_263_264 := t263 ++ t264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_263_264 : ∀ r ∈ t_263_264, r.sound := appendSound sound263 sound264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_261_264 := t_261_262 ++ t_263_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_261_264 : ∀ r ∈ t_261_264, r.sound := appendSound s_261_262 s_263_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_257_264 := t_257_260 ++ t_261_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_257_264 : ∀ r ∈ t_257_264, r.sound := appendSound s_257_260 s_261_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_249_264 := t_249_256 ++ t_257_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_249_264 : ∀ r ∈ t_249_264, r.sound := appendSound s_249_256 s_257_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_232_264 := t_232_248 ++ t_249_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_232_264 : ∀ r ∈ t_232_264, r.sound := appendSound s_232_248 s_249_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_199_264 := t_199_231 ++ t_232_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_199_264 : ∀ r ∈ t_199_264, r.sound := appendSound s_199_231 s_232_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_133_264 := t_133_198 ++ t_199_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_133_264 : ∀ r ∈ t_133_264, r.sound := appendSound s_133_198 s_199_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_0_264 := t_0_132 ++ t_133_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_0_264 : ∀ r ∈ t_0_264, r.sound := appendSound s_0_132 s_133_264
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_265_266 := t265 ++ t266
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_265_266 : ∀ r ∈ t_265_266, r.sound := appendSound sound265 sound266
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_265_267 := t_265_266 ++ t267
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_265_267 : ∀ r ∈ t_265_267, r.sound := appendSound s_265_266 sound267
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_268_269 := t268 ++ t269
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_268_269 : ∀ r ∈ t_268_269, r.sound := appendSound sound268 sound269
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_265_269 := t_265_267 ++ t_268_269
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_265_269 : ∀ r ∈ t_265_269, r.sound := appendSound s_265_267 s_268_269
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_270_271 := t270 ++ t271
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_270_271 : ∀ r ∈ t_270_271, r.sound := appendSound sound270 sound271
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_272_273 := t272 ++ t273
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_272_273 : ∀ r ∈ t_272_273, r.sound := appendSound sound272 sound273
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_270_273 := t_270_271 ++ t_272_273
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_270_273 : ∀ r ∈ t_270_273, r.sound := appendSound s_270_271 s_272_273
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_265_273 := t_265_269 ++ t_270_273
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_265_273 : ∀ r ∈ t_265_273, r.sound := appendSound s_265_269 s_270_273
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_274_275 := t274 ++ t275
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_274_275 : ∀ r ∈ t_274_275, r.sound := appendSound sound274 sound275
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_276_277 := t276 ++ t277
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_276_277 : ∀ r ∈ t_276_277, r.sound := appendSound sound276 sound277
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_274_277 := t_274_275 ++ t_276_277
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_274_277 : ∀ r ∈ t_274_277, r.sound := appendSound s_274_275 s_276_277
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_278_279 := t278 ++ t279
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_278_279 : ∀ r ∈ t_278_279, r.sound := appendSound sound278 sound279
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_280_281 := t280 ++ t281
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_280_281 : ∀ r ∈ t_280_281, r.sound := appendSound sound280 sound281
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_278_281 := t_278_279 ++ t_280_281
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_278_281 : ∀ r ∈ t_278_281, r.sound := appendSound s_278_279 s_280_281
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_274_281 := t_274_277 ++ t_278_281
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_274_281 : ∀ r ∈ t_274_281, r.sound := appendSound s_274_277 s_278_281
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_265_281 := t_265_273 ++ t_274_281
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_265_281 : ∀ r ∈ t_265_281, r.sound := appendSound s_265_273 s_274_281
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_282_283 := t282 ++ t283
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_282_283 : ∀ r ∈ t_282_283, r.sound := appendSound sound282 sound283
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_282_284 := t_282_283 ++ t284
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_282_284 : ∀ r ∈ t_282_284, r.sound := appendSound s_282_283 sound284
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_285_286 := t285 ++ t286
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_285_286 : ∀ r ∈ t_285_286, r.sound := appendSound sound285 sound286
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_282_286 := t_282_284 ++ t_285_286
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_282_286 : ∀ r ∈ t_282_286, r.sound := appendSound s_282_284 s_285_286
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_287_288 := t287 ++ t288
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_287_288 : ∀ r ∈ t_287_288, r.sound := appendSound sound287 sound288
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_289_290 := t289 ++ t290
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_289_290 : ∀ r ∈ t_289_290, r.sound := appendSound sound289 sound290
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_287_290 := t_287_288 ++ t_289_290
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_287_290 : ∀ r ∈ t_287_290, r.sound := appendSound s_287_288 s_289_290
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_282_290 := t_282_286 ++ t_287_290
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_282_290 : ∀ r ∈ t_282_290, r.sound := appendSound s_282_286 s_287_290
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_291_292 := t291 ++ t292
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_291_292 : ∀ r ∈ t_291_292, r.sound := appendSound sound291 sound292
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_293_294 := t293 ++ t294
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_293_294 : ∀ r ∈ t_293_294, r.sound := appendSound sound293 sound294
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_291_294 := t_291_292 ++ t_293_294
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_291_294 : ∀ r ∈ t_291_294, r.sound := appendSound s_291_292 s_293_294
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_295_296 := t295 ++ t296
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_295_296 : ∀ r ∈ t_295_296, r.sound := appendSound sound295 sound296
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_297_298 := t297 ++ t298
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_297_298 : ∀ r ∈ t_297_298, r.sound := appendSound sound297 sound298
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_295_298 := t_295_296 ++ t_297_298
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_295_298 : ∀ r ∈ t_295_298, r.sound := appendSound s_295_296 s_297_298
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_291_298 := t_291_294 ++ t_295_298
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_291_298 : ∀ r ∈ t_291_298, r.sound := appendSound s_291_294 s_295_298
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_282_298 := t_282_290 ++ t_291_298
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_282_298 : ∀ r ∈ t_282_298, r.sound := appendSound s_282_290 s_291_298
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_265_298 := t_265_281 ++ t_282_298
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_265_298 : ∀ r ∈ t_265_298, r.sound := appendSound s_265_281 s_282_298
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_299_300 := t299 ++ t300
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_299_300 : ∀ r ∈ t_299_300, r.sound := appendSound sound299 sound300
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_299_301 := t_299_300 ++ t301
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_299_301 : ∀ r ∈ t_299_301, r.sound := appendSound s_299_300 sound301
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_302_303 := t302 ++ t303
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_302_303 : ∀ r ∈ t_302_303, r.sound := appendSound sound302 sound303
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_299_303 := t_299_301 ++ t_302_303
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_299_303 : ∀ r ∈ t_299_303, r.sound := appendSound s_299_301 s_302_303
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_304_305 := t304 ++ t305
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_304_305 : ∀ r ∈ t_304_305, r.sound := appendSound sound304 sound305
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_306_307 := t306 ++ t307
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_306_307 : ∀ r ∈ t_306_307, r.sound := appendSound sound306 sound307
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_304_307 := t_304_305 ++ t_306_307
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_304_307 : ∀ r ∈ t_304_307, r.sound := appendSound s_304_305 s_306_307
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_299_307 := t_299_303 ++ t_304_307
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_299_307 : ∀ r ∈ t_299_307, r.sound := appendSound s_299_303 s_304_307
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_308_309 := t308 ++ t309
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_308_309 : ∀ r ∈ t_308_309, r.sound := appendSound sound308 sound309
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_310_311 := t310 ++ t311
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_310_311 : ∀ r ∈ t_310_311, r.sound := appendSound sound310 sound311
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_308_311 := t_308_309 ++ t_310_311
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_308_311 : ∀ r ∈ t_308_311, r.sound := appendSound s_308_309 s_310_311
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_312_313 := t312 ++ t313
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_312_313 : ∀ r ∈ t_312_313, r.sound := appendSound sound312 sound313
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_314_315 := t314 ++ t315
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_314_315 : ∀ r ∈ t_314_315, r.sound := appendSound sound314 sound315
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_312_315 := t_312_313 ++ t_314_315
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_312_315 : ∀ r ∈ t_312_315, r.sound := appendSound s_312_313 s_314_315
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_308_315 := t_308_311 ++ t_312_315
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_308_315 : ∀ r ∈ t_308_315, r.sound := appendSound s_308_311 s_312_315
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_299_315 := t_299_307 ++ t_308_315
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_299_315 : ∀ r ∈ t_299_315, r.sound := appendSound s_299_307 s_308_315
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_316_317 := t316 ++ t317
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_316_317 : ∀ r ∈ t_316_317, r.sound := appendSound sound316 sound317
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_318_319 := t318 ++ t319
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_318_319 : ∀ r ∈ t_318_319, r.sound := appendSound sound318 sound319
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_316_319 := t_316_317 ++ t_318_319
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_316_319 : ∀ r ∈ t_316_319, r.sound := appendSound s_316_317 s_318_319
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_320_321 := t320 ++ t321
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_320_321 : ∀ r ∈ t_320_321, r.sound := appendSound sound320 sound321
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_322_323 := t322 ++ t323
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_322_323 : ∀ r ∈ t_322_323, r.sound := appendSound sound322 sound323
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_320_323 := t_320_321 ++ t_322_323
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_320_323 : ∀ r ∈ t_320_323, r.sound := appendSound s_320_321 s_322_323
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_316_323 := t_316_319 ++ t_320_323
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_316_323 : ∀ r ∈ t_316_323, r.sound := appendSound s_316_319 s_320_323
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_324_325 := t324 ++ t325
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_324_325 : ∀ r ∈ t_324_325, r.sound := appendSound sound324 sound325
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_326_327 := t326 ++ t327
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_326_327 : ∀ r ∈ t_326_327, r.sound := appendSound sound326 sound327
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_324_327 := t_324_325 ++ t_326_327
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_324_327 : ∀ r ∈ t_324_327, r.sound := appendSound s_324_325 s_326_327
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_328_329 := t328 ++ t329
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_328_329 : ∀ r ∈ t_328_329, r.sound := appendSound sound328 sound329
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_330_331 := t330 ++ t331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_330_331 : ∀ r ∈ t_330_331, r.sound := appendSound sound330 sound331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_328_331 := t_328_329 ++ t_330_331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_328_331 : ∀ r ∈ t_328_331, r.sound := appendSound s_328_329 s_330_331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_324_331 := t_324_327 ++ t_328_331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_324_331 : ∀ r ∈ t_324_331, r.sound := appendSound s_324_327 s_328_331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_316_331 := t_316_323 ++ t_324_331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_316_331 : ∀ r ∈ t_316_331, r.sound := appendSound s_316_323 s_324_331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_299_331 := t_299_315 ++ t_316_331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_299_331 : ∀ r ∈ t_299_331, r.sound := appendSound s_299_315 s_316_331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_265_331 := t_265_298 ++ t_299_331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_265_331 : ∀ r ∈ t_265_331, r.sound := appendSound s_265_298 s_299_331
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_332_333 := t332 ++ t333
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_332_333 : ∀ r ∈ t_332_333, r.sound := appendSound sound332 sound333
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_332_334 := t_332_333 ++ t334
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_332_334 : ∀ r ∈ t_332_334, r.sound := appendSound s_332_333 sound334
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_335_336 := t335 ++ t336
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_335_336 : ∀ r ∈ t_335_336, r.sound := appendSound sound335 sound336
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_332_336 := t_332_334 ++ t_335_336
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_332_336 : ∀ r ∈ t_332_336, r.sound := appendSound s_332_334 s_335_336
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_337_338 := t337 ++ t338
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_337_338 : ∀ r ∈ t_337_338, r.sound := appendSound sound337 sound338
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_339_340 := t339 ++ t340
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_339_340 : ∀ r ∈ t_339_340, r.sound := appendSound sound339 sound340
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_337_340 := t_337_338 ++ t_339_340
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_337_340 : ∀ r ∈ t_337_340, r.sound := appendSound s_337_338 s_339_340
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_332_340 := t_332_336 ++ t_337_340
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_332_340 : ∀ r ∈ t_332_340, r.sound := appendSound s_332_336 s_337_340
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_341_342 := t341 ++ t342
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_341_342 : ∀ r ∈ t_341_342, r.sound := appendSound sound341 sound342
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_343_344 := t343 ++ t344
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_343_344 : ∀ r ∈ t_343_344, r.sound := appendSound sound343 sound344
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_341_344 := t_341_342 ++ t_343_344
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_341_344 : ∀ r ∈ t_341_344, r.sound := appendSound s_341_342 s_343_344
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_345_346 := t345 ++ t346
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_345_346 : ∀ r ∈ t_345_346, r.sound := appendSound sound345 sound346
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_347_348 := t347 ++ t348
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_347_348 : ∀ r ∈ t_347_348, r.sound := appendSound sound347 sound348
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_345_348 := t_345_346 ++ t_347_348
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_345_348 : ∀ r ∈ t_345_348, r.sound := appendSound s_345_346 s_347_348
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_341_348 := t_341_344 ++ t_345_348
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_341_348 : ∀ r ∈ t_341_348, r.sound := appendSound s_341_344 s_345_348
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_332_348 := t_332_340 ++ t_341_348
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_332_348 : ∀ r ∈ t_332_348, r.sound := appendSound s_332_340 s_341_348
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_349_350 := t349 ++ t350
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_349_350 : ∀ r ∈ t_349_350, r.sound := appendSound sound349 sound350
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_351_352 := t351 ++ t352
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_351_352 : ∀ r ∈ t_351_352, r.sound := appendSound sound351 sound352
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_349_352 := t_349_350 ++ t_351_352
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_349_352 : ∀ r ∈ t_349_352, r.sound := appendSound s_349_350 s_351_352
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_353_354 := t353 ++ t354
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_353_354 : ∀ r ∈ t_353_354, r.sound := appendSound sound353 sound354
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_355_356 := t355 ++ t356
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_355_356 : ∀ r ∈ t_355_356, r.sound := appendSound sound355 sound356
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_353_356 := t_353_354 ++ t_355_356
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_353_356 : ∀ r ∈ t_353_356, r.sound := appendSound s_353_354 s_355_356
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_349_356 := t_349_352 ++ t_353_356
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_349_356 : ∀ r ∈ t_349_356, r.sound := appendSound s_349_352 s_353_356
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_357_358 := t357 ++ t358
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_357_358 : ∀ r ∈ t_357_358, r.sound := appendSound sound357 sound358
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_359_360 := t359 ++ t360
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_359_360 : ∀ r ∈ t_359_360, r.sound := appendSound sound359 sound360
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_357_360 := t_357_358 ++ t_359_360
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_357_360 : ∀ r ∈ t_357_360, r.sound := appendSound s_357_358 s_359_360
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_361_362 := t361 ++ t362
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_361_362 : ∀ r ∈ t_361_362, r.sound := appendSound sound361 sound362
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_363_364 := t363 ++ t364
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_363_364 : ∀ r ∈ t_363_364, r.sound := appendSound sound363 sound364
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_361_364 := t_361_362 ++ t_363_364
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_361_364 : ∀ r ∈ t_361_364, r.sound := appendSound s_361_362 s_363_364
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_357_364 := t_357_360 ++ t_361_364
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_357_364 : ∀ r ∈ t_357_364, r.sound := appendSound s_357_360 s_361_364
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_349_364 := t_349_356 ++ t_357_364
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_349_364 : ∀ r ∈ t_349_364, r.sound := appendSound s_349_356 s_357_364
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_332_364 := t_332_348 ++ t_349_364
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_332_364 : ∀ r ∈ t_332_364, r.sound := appendSound s_332_348 s_349_364
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_365_366 := t365 ++ t366
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_365_366 : ∀ r ∈ t_365_366, r.sound := appendSound sound365 sound366
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_365_367 := t_365_366 ++ t367
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_365_367 : ∀ r ∈ t_365_367, r.sound := appendSound s_365_366 sound367
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_368_369 := t368 ++ t369
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_368_369 : ∀ r ∈ t_368_369, r.sound := appendSound sound368 sound369
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_365_369 := t_365_367 ++ t_368_369
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_365_369 : ∀ r ∈ t_365_369, r.sound := appendSound s_365_367 s_368_369
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_370_371 := t370 ++ t371
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_370_371 : ∀ r ∈ t_370_371, r.sound := appendSound sound370 sound371
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_372_373 := t372 ++ t373
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_372_373 : ∀ r ∈ t_372_373, r.sound := appendSound sound372 sound373
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_370_373 := t_370_371 ++ t_372_373
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_370_373 : ∀ r ∈ t_370_373, r.sound := appendSound s_370_371 s_372_373
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_365_373 := t_365_369 ++ t_370_373
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_365_373 : ∀ r ∈ t_365_373, r.sound := appendSound s_365_369 s_370_373
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_374_375 := t374 ++ t375
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_374_375 : ∀ r ∈ t_374_375, r.sound := appendSound sound374 sound375
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_376_377 := t376 ++ t377
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_376_377 : ∀ r ∈ t_376_377, r.sound := appendSound sound376 sound377
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_374_377 := t_374_375 ++ t_376_377
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_374_377 : ∀ r ∈ t_374_377, r.sound := appendSound s_374_375 s_376_377
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_378_379 := t378 ++ t379
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_378_379 : ∀ r ∈ t_378_379, r.sound := appendSound sound378 sound379
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_380_381 := t380 ++ t381
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_380_381 : ∀ r ∈ t_380_381, r.sound := appendSound sound380 sound381
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_378_381 := t_378_379 ++ t_380_381
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_378_381 : ∀ r ∈ t_378_381, r.sound := appendSound s_378_379 s_380_381
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_374_381 := t_374_377 ++ t_378_381
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_374_381 : ∀ r ∈ t_374_381, r.sound := appendSound s_374_377 s_378_381
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_365_381 := t_365_373 ++ t_374_381
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_365_381 : ∀ r ∈ t_365_381, r.sound := appendSound s_365_373 s_374_381
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_382_383 := t382 ++ t383
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_382_383 : ∀ r ∈ t_382_383, r.sound := appendSound sound382 sound383
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_384_385 := t384 ++ t385
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_384_385 : ∀ r ∈ t_384_385, r.sound := appendSound sound384 sound385
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_382_385 := t_382_383 ++ t_384_385
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_382_385 : ∀ r ∈ t_382_385, r.sound := appendSound s_382_383 s_384_385
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_386_387 := t386 ++ t387
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_386_387 : ∀ r ∈ t_386_387, r.sound := appendSound sound386 sound387
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_388_389 := t388 ++ t389
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_388_389 : ∀ r ∈ t_388_389, r.sound := appendSound sound388 sound389
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_386_389 := t_386_387 ++ t_388_389
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_386_389 : ∀ r ∈ t_386_389, r.sound := appendSound s_386_387 s_388_389
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_382_389 := t_382_385 ++ t_386_389
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_382_389 : ∀ r ∈ t_382_389, r.sound := appendSound s_382_385 s_386_389
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_390_391 := t390 ++ t391
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_390_391 : ∀ r ∈ t_390_391, r.sound := appendSound sound390 sound391
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_392_393 := t392 ++ t393
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_392_393 : ∀ r ∈ t_392_393, r.sound := appendSound sound392 sound393
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_390_393 := t_390_391 ++ t_392_393
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_390_393 : ∀ r ∈ t_390_393, r.sound := appendSound s_390_391 s_392_393
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_394_395 := t394 ++ t395
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_394_395 : ∀ r ∈ t_394_395, r.sound := appendSound sound394 sound395
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_396_397 := t396 ++ t397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_396_397 : ∀ r ∈ t_396_397, r.sound := appendSound sound396 sound397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_394_397 := t_394_395 ++ t_396_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_394_397 : ∀ r ∈ t_394_397, r.sound := appendSound s_394_395 s_396_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_390_397 := t_390_393 ++ t_394_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_390_397 : ∀ r ∈ t_390_397, r.sound := appendSound s_390_393 s_394_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_382_397 := t_382_389 ++ t_390_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_382_397 : ∀ r ∈ t_382_397, r.sound := appendSound s_382_389 s_390_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_365_397 := t_365_381 ++ t_382_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_365_397 : ∀ r ∈ t_365_397, r.sound := appendSound s_365_381 s_382_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_332_397 := t_332_364 ++ t_365_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_332_397 : ∀ r ∈ t_332_397, r.sound := appendSound s_332_364 s_365_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_265_397 := t_265_331 ++ t_332_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_265_397 : ∀ r ∈ t_265_397, r.sound := appendSound s_265_331 s_332_397
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_398_399 := t398 ++ t399
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_398_399 : ∀ r ∈ t_398_399, r.sound := appendSound sound398 sound399
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_398_400 := t_398_399 ++ t400
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_398_400 : ∀ r ∈ t_398_400, r.sound := appendSound s_398_399 sound400
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_401_402 := t401 ++ t402
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_401_402 : ∀ r ∈ t_401_402, r.sound := appendSound sound401 sound402
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_398_402 := t_398_400 ++ t_401_402
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_398_402 : ∀ r ∈ t_398_402, r.sound := appendSound s_398_400 s_401_402
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_403_404 := t403 ++ t404
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_403_404 : ∀ r ∈ t_403_404, r.sound := appendSound sound403 sound404
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_405_406 := t405 ++ t406
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_405_406 : ∀ r ∈ t_405_406, r.sound := appendSound sound405 sound406
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_403_406 := t_403_404 ++ t_405_406
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_403_406 : ∀ r ∈ t_403_406, r.sound := appendSound s_403_404 s_405_406
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_398_406 := t_398_402 ++ t_403_406
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_398_406 : ∀ r ∈ t_398_406, r.sound := appendSound s_398_402 s_403_406
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_407_408 := t407 ++ t408
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_407_408 : ∀ r ∈ t_407_408, r.sound := appendSound sound407 sound408
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_409_410 := t409 ++ t410
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_409_410 : ∀ r ∈ t_409_410, r.sound := appendSound sound409 sound410
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_407_410 := t_407_408 ++ t_409_410
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_407_410 : ∀ r ∈ t_407_410, r.sound := appendSound s_407_408 s_409_410
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_411_412 := t411 ++ t412
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_411_412 : ∀ r ∈ t_411_412, r.sound := appendSound sound411 sound412
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_413_414 := t413 ++ t414
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_413_414 : ∀ r ∈ t_413_414, r.sound := appendSound sound413 sound414
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_411_414 := t_411_412 ++ t_413_414
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_411_414 : ∀ r ∈ t_411_414, r.sound := appendSound s_411_412 s_413_414
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_407_414 := t_407_410 ++ t_411_414
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_407_414 : ∀ r ∈ t_407_414, r.sound := appendSound s_407_410 s_411_414
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_398_414 := t_398_406 ++ t_407_414
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_398_414 : ∀ r ∈ t_398_414, r.sound := appendSound s_398_406 s_407_414
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_415_416 := t415 ++ t416
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_415_416 : ∀ r ∈ t_415_416, r.sound := appendSound sound415 sound416
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_417_418 := t417 ++ t418
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_417_418 : ∀ r ∈ t_417_418, r.sound := appendSound sound417 sound418
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_415_418 := t_415_416 ++ t_417_418
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_415_418 : ∀ r ∈ t_415_418, r.sound := appendSound s_415_416 s_417_418
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_419_420 := t419 ++ t420
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_419_420 : ∀ r ∈ t_419_420, r.sound := appendSound sound419 sound420
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_421_422 := t421 ++ t422
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_421_422 : ∀ r ∈ t_421_422, r.sound := appendSound sound421 sound422
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_419_422 := t_419_420 ++ t_421_422
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_419_422 : ∀ r ∈ t_419_422, r.sound := appendSound s_419_420 s_421_422
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_415_422 := t_415_418 ++ t_419_422
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_415_422 : ∀ r ∈ t_415_422, r.sound := appendSound s_415_418 s_419_422
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_423_424 := t423 ++ t424
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_423_424 : ∀ r ∈ t_423_424, r.sound := appendSound sound423 sound424
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_425_426 := t425 ++ t426
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_425_426 : ∀ r ∈ t_425_426, r.sound := appendSound sound425 sound426
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_423_426 := t_423_424 ++ t_425_426
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_423_426 : ∀ r ∈ t_423_426, r.sound := appendSound s_423_424 s_425_426
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_427_428 := t427 ++ t428
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_427_428 : ∀ r ∈ t_427_428, r.sound := appendSound sound427 sound428
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_429_430 := t429 ++ t430
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_429_430 : ∀ r ∈ t_429_430, r.sound := appendSound sound429 sound430
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_427_430 := t_427_428 ++ t_429_430
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_427_430 : ∀ r ∈ t_427_430, r.sound := appendSound s_427_428 s_429_430
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_423_430 := t_423_426 ++ t_427_430
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_423_430 : ∀ r ∈ t_423_430, r.sound := appendSound s_423_426 s_427_430
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_415_430 := t_415_422 ++ t_423_430
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_415_430 : ∀ r ∈ t_415_430, r.sound := appendSound s_415_422 s_423_430
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_398_430 := t_398_414 ++ t_415_430
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_398_430 : ∀ r ∈ t_398_430, r.sound := appendSound s_398_414 s_415_430
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_431_432 := t431 ++ t432
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_431_432 : ∀ r ∈ t_431_432, r.sound := appendSound sound431 sound432
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_431_433 := t_431_432 ++ t433
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_431_433 : ∀ r ∈ t_431_433, r.sound := appendSound s_431_432 sound433
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_434_435 := t434 ++ t435
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_434_435 : ∀ r ∈ t_434_435, r.sound := appendSound sound434 sound435
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_431_435 := t_431_433 ++ t_434_435
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_431_435 : ∀ r ∈ t_431_435, r.sound := appendSound s_431_433 s_434_435
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_436_437 := t436 ++ t437
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_436_437 : ∀ r ∈ t_436_437, r.sound := appendSound sound436 sound437
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_438_439 := t438 ++ t439
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_438_439 : ∀ r ∈ t_438_439, r.sound := appendSound sound438 sound439
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_436_439 := t_436_437 ++ t_438_439
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_436_439 : ∀ r ∈ t_436_439, r.sound := appendSound s_436_437 s_438_439
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_431_439 := t_431_435 ++ t_436_439
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_431_439 : ∀ r ∈ t_431_439, r.sound := appendSound s_431_435 s_436_439
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_440_441 := t440 ++ t441
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_440_441 : ∀ r ∈ t_440_441, r.sound := appendSound sound440 sound441
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_442_443 := t442 ++ t443
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_442_443 : ∀ r ∈ t_442_443, r.sound := appendSound sound442 sound443
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_440_443 := t_440_441 ++ t_442_443
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_440_443 : ∀ r ∈ t_440_443, r.sound := appendSound s_440_441 s_442_443
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_444_445 := t444 ++ t445
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_444_445 : ∀ r ∈ t_444_445, r.sound := appendSound sound444 sound445
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_446_447 := t446 ++ t447
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_446_447 : ∀ r ∈ t_446_447, r.sound := appendSound sound446 sound447
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_444_447 := t_444_445 ++ t_446_447
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_444_447 : ∀ r ∈ t_444_447, r.sound := appendSound s_444_445 s_446_447
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_440_447 := t_440_443 ++ t_444_447
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_440_447 : ∀ r ∈ t_440_447, r.sound := appendSound s_440_443 s_444_447
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_431_447 := t_431_439 ++ t_440_447
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_431_447 : ∀ r ∈ t_431_447, r.sound := appendSound s_431_439 s_440_447
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_448_449 := t448 ++ t449
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_448_449 : ∀ r ∈ t_448_449, r.sound := appendSound sound448 sound449
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_450_451 := t450 ++ t451
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_450_451 : ∀ r ∈ t_450_451, r.sound := appendSound sound450 sound451
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_448_451 := t_448_449 ++ t_450_451
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_448_451 : ∀ r ∈ t_448_451, r.sound := appendSound s_448_449 s_450_451
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_452_453 := t452 ++ t453
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_452_453 : ∀ r ∈ t_452_453, r.sound := appendSound sound452 sound453
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_454_455 := t454 ++ t455
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_454_455 : ∀ r ∈ t_454_455, r.sound := appendSound sound454 sound455
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_452_455 := t_452_453 ++ t_454_455
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_452_455 : ∀ r ∈ t_452_455, r.sound := appendSound s_452_453 s_454_455
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_448_455 := t_448_451 ++ t_452_455
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_448_455 : ∀ r ∈ t_448_455, r.sound := appendSound s_448_451 s_452_455
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_456_457 := t456 ++ t457
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_456_457 : ∀ r ∈ t_456_457, r.sound := appendSound sound456 sound457
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_458_459 := t458 ++ t459
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_458_459 : ∀ r ∈ t_458_459, r.sound := appendSound sound458 sound459
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_456_459 := t_456_457 ++ t_458_459
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_456_459 : ∀ r ∈ t_456_459, r.sound := appendSound s_456_457 s_458_459
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_460_461 := t460 ++ t461
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_460_461 : ∀ r ∈ t_460_461, r.sound := appendSound sound460 sound461
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_462_463 := t462 ++ t463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_462_463 : ∀ r ∈ t_462_463, r.sound := appendSound sound462 sound463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_460_463 := t_460_461 ++ t_462_463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_460_463 : ∀ r ∈ t_460_463, r.sound := appendSound s_460_461 s_462_463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_456_463 := t_456_459 ++ t_460_463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_456_463 : ∀ r ∈ t_456_463, r.sound := appendSound s_456_459 s_460_463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_448_463 := t_448_455 ++ t_456_463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_448_463 : ∀ r ∈ t_448_463, r.sound := appendSound s_448_455 s_456_463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_431_463 := t_431_447 ++ t_448_463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_431_463 : ∀ r ∈ t_431_463, r.sound := appendSound s_431_447 s_448_463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_398_463 := t_398_430 ++ t_431_463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_398_463 : ∀ r ∈ t_398_463, r.sound := appendSound s_398_430 s_431_463
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_464_465 := t464 ++ t465
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_464_465 : ∀ r ∈ t_464_465, r.sound := appendSound sound464 sound465
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_464_466 := t_464_465 ++ t466
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_464_466 : ∀ r ∈ t_464_466, r.sound := appendSound s_464_465 sound466
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_467_468 := t467 ++ t468
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_467_468 : ∀ r ∈ t_467_468, r.sound := appendSound sound467 sound468
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_464_468 := t_464_466 ++ t_467_468
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_464_468 : ∀ r ∈ t_464_468, r.sound := appendSound s_464_466 s_467_468
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_469_470 := t469 ++ t470
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_469_470 : ∀ r ∈ t_469_470, r.sound := appendSound sound469 sound470
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_471_472 := t471 ++ t472
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_471_472 : ∀ r ∈ t_471_472, r.sound := appendSound sound471 sound472
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_469_472 := t_469_470 ++ t_471_472
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_469_472 : ∀ r ∈ t_469_472, r.sound := appendSound s_469_470 s_471_472
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_464_472 := t_464_468 ++ t_469_472
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_464_472 : ∀ r ∈ t_464_472, r.sound := appendSound s_464_468 s_469_472
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_473_474 := t473 ++ t474
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_473_474 : ∀ r ∈ t_473_474, r.sound := appendSound sound473 sound474
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_475_476 := t475 ++ t476
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_475_476 : ∀ r ∈ t_475_476, r.sound := appendSound sound475 sound476
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_473_476 := t_473_474 ++ t_475_476
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_473_476 : ∀ r ∈ t_473_476, r.sound := appendSound s_473_474 s_475_476
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_477_478 := t477 ++ t478
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_477_478 : ∀ r ∈ t_477_478, r.sound := appendSound sound477 sound478
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_479_480 := t479 ++ t480
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_479_480 : ∀ r ∈ t_479_480, r.sound := appendSound sound479 sound480
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_477_480 := t_477_478 ++ t_479_480
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_477_480 : ∀ r ∈ t_477_480, r.sound := appendSound s_477_478 s_479_480
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_473_480 := t_473_476 ++ t_477_480
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_473_480 : ∀ r ∈ t_473_480, r.sound := appendSound s_473_476 s_477_480
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_464_480 := t_464_472 ++ t_473_480
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_464_480 : ∀ r ∈ t_464_480, r.sound := appendSound s_464_472 s_473_480
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_481_482 := t481 ++ t482
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_481_482 : ∀ r ∈ t_481_482, r.sound := appendSound sound481 sound482
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_483_484 := t483 ++ t484
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_483_484 : ∀ r ∈ t_483_484, r.sound := appendSound sound483 sound484
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_481_484 := t_481_482 ++ t_483_484
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_481_484 : ∀ r ∈ t_481_484, r.sound := appendSound s_481_482 s_483_484
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_485_486 := t485 ++ t486
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_485_486 : ∀ r ∈ t_485_486, r.sound := appendSound sound485 sound486
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_487_488 := t487 ++ t488
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_487_488 : ∀ r ∈ t_487_488, r.sound := appendSound sound487 sound488
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_485_488 := t_485_486 ++ t_487_488
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_485_488 : ∀ r ∈ t_485_488, r.sound := appendSound s_485_486 s_487_488
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_481_488 := t_481_484 ++ t_485_488
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_481_488 : ∀ r ∈ t_481_488, r.sound := appendSound s_481_484 s_485_488
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_489_490 := t489 ++ t490
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_489_490 : ∀ r ∈ t_489_490, r.sound := appendSound sound489 sound490
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_491_492 := t491 ++ t492
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_491_492 : ∀ r ∈ t_491_492, r.sound := appendSound sound491 sound492
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_489_492 := t_489_490 ++ t_491_492
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_489_492 : ∀ r ∈ t_489_492, r.sound := appendSound s_489_490 s_491_492
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_493_494 := t493 ++ t494
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_493_494 : ∀ r ∈ t_493_494, r.sound := appendSound sound493 sound494
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_495_496 := t495 ++ t496
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_495_496 : ∀ r ∈ t_495_496, r.sound := appendSound sound495 sound496
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_493_496 := t_493_494 ++ t_495_496
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_493_496 : ∀ r ∈ t_493_496, r.sound := appendSound s_493_494 s_495_496
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_489_496 := t_489_492 ++ t_493_496
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_489_496 : ∀ r ∈ t_489_496, r.sound := appendSound s_489_492 s_493_496
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_481_496 := t_481_488 ++ t_489_496
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_481_496 : ∀ r ∈ t_481_496, r.sound := appendSound s_481_488 s_489_496
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_464_496 := t_464_480 ++ t_481_496
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_464_496 : ∀ r ∈ t_464_496, r.sound := appendSound s_464_480 s_481_496
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_497_498 := t497 ++ t498
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_497_498 : ∀ r ∈ t_497_498, r.sound := appendSound sound497 sound498
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_497_499 := t_497_498 ++ t499
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_497_499 : ∀ r ∈ t_497_499, r.sound := appendSound s_497_498 sound499
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_500_501 := t500 ++ t501
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_500_501 : ∀ r ∈ t_500_501, r.sound := appendSound sound500 sound501
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_497_501 := t_497_499 ++ t_500_501
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_497_501 : ∀ r ∈ t_497_501, r.sound := appendSound s_497_499 s_500_501
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_502_503 := t502 ++ t503
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_502_503 : ∀ r ∈ t_502_503, r.sound := appendSound sound502 sound503
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_504_505 := t504 ++ t505
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_504_505 : ∀ r ∈ t_504_505, r.sound := appendSound sound504 sound505
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_502_505 := t_502_503 ++ t_504_505
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_502_505 : ∀ r ∈ t_502_505, r.sound := appendSound s_502_503 s_504_505
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_497_505 := t_497_501 ++ t_502_505
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_497_505 : ∀ r ∈ t_497_505, r.sound := appendSound s_497_501 s_502_505
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_506_507 := t506 ++ t507
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_506_507 : ∀ r ∈ t_506_507, r.sound := appendSound sound506 sound507
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_508_509 := t508 ++ t509
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_508_509 : ∀ r ∈ t_508_509, r.sound := appendSound sound508 sound509
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_506_509 := t_506_507 ++ t_508_509
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_506_509 : ∀ r ∈ t_506_509, r.sound := appendSound s_506_507 s_508_509
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_510_511 := t510 ++ t511
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_510_511 : ∀ r ∈ t_510_511, r.sound := appendSound sound510 sound511
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_512_513 := t512 ++ t513
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_512_513 : ∀ r ∈ t_512_513, r.sound := appendSound sound512 sound513
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_510_513 := t_510_511 ++ t_512_513
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_510_513 : ∀ r ∈ t_510_513, r.sound := appendSound s_510_511 s_512_513
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_506_513 := t_506_509 ++ t_510_513
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_506_513 : ∀ r ∈ t_506_513, r.sound := appendSound s_506_509 s_510_513
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_497_513 := t_497_505 ++ t_506_513
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_497_513 : ∀ r ∈ t_497_513, r.sound := appendSound s_497_505 s_506_513
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_514_515 := t514 ++ t515
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_514_515 : ∀ r ∈ t_514_515, r.sound := appendSound sound514 sound515
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_516_517 := t516 ++ t517
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_516_517 : ∀ r ∈ t_516_517, r.sound := appendSound sound516 sound517
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_514_517 := t_514_515 ++ t_516_517
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_514_517 : ∀ r ∈ t_514_517, r.sound := appendSound s_514_515 s_516_517
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_518_519 := t518 ++ t519
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_518_519 : ∀ r ∈ t_518_519, r.sound := appendSound sound518 sound519
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_520_521 := t520 ++ t521
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_520_521 : ∀ r ∈ t_520_521, r.sound := appendSound sound520 sound521
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_518_521 := t_518_519 ++ t_520_521
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_518_521 : ∀ r ∈ t_518_521, r.sound := appendSound s_518_519 s_520_521
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_514_521 := t_514_517 ++ t_518_521
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_514_521 : ∀ r ∈ t_514_521, r.sound := appendSound s_514_517 s_518_521
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_522_523 := t522 ++ t523
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_522_523 : ∀ r ∈ t_522_523, r.sound := appendSound sound522 sound523
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_524_525 := t524 ++ t525
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_524_525 : ∀ r ∈ t_524_525, r.sound := appendSound sound524 sound525
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_522_525 := t_522_523 ++ t_524_525
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_522_525 : ∀ r ∈ t_522_525, r.sound := appendSound s_522_523 s_524_525
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_526_527 := t526 ++ t527
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_526_527 : ∀ r ∈ t_526_527, r.sound := appendSound sound526 sound527
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_528_529 := t528 ++ t529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_528_529 : ∀ r ∈ t_528_529, r.sound := appendSound sound528 sound529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_526_529 := t_526_527 ++ t_528_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_526_529 : ∀ r ∈ t_526_529, r.sound := appendSound s_526_527 s_528_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_522_529 := t_522_525 ++ t_526_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_522_529 : ∀ r ∈ t_522_529, r.sound := appendSound s_522_525 s_526_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_514_529 := t_514_521 ++ t_522_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_514_529 : ∀ r ∈ t_514_529, r.sound := appendSound s_514_521 s_522_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_497_529 := t_497_513 ++ t_514_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_497_529 : ∀ r ∈ t_497_529, r.sound := appendSound s_497_513 s_514_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_464_529 := t_464_496 ++ t_497_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_464_529 : ∀ r ∈ t_464_529, r.sound := appendSound s_464_496 s_497_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_398_529 := t_398_463 ++ t_464_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_398_529 : ∀ r ∈ t_398_529, r.sound := appendSound s_398_463 s_464_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_265_529 := t_265_397 ++ t_398_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_265_529 : ∀ r ∈ t_265_529, r.sound := appendSound s_265_397 s_398_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private def t_0_529 := t_0_264 ++ t_265_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
private theorem s_0_529 : ∀ r ∈ t_0_529, r.sound := appendSound s_0_264 s_265_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
def tab := t_0_529
set_option maxHeartbeats 5000000 in
set_option maxRecDepth 8192 in
theorem table_sound : ∀ r ∈ tab, r.sound := s_0_529
end NoeDyadic.FiniteCheck

open OMA.S_oeis_a192820
namespace NoeDyadic.FiniteCheck
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 8192 in
private def spans : List Span := [
  ⟨⟨0,0⟩,⟨0,0⟩,⟨0,0⟩,⟨0,0⟩,⟨0,0⟩,0⟩,
  ⟨⟨1,0⟩,⟨1,0⟩,⟨0,0⟩,⟨0,0⟩,⟨0,0⟩,0⟩,
  ⟨⟨2,1⟩,⟨2,1⟩,⟨1,0⟩,⟨1,0⟩,⟨0,0⟩,0⟩,
  ⟨⟨3,2⟩,⟨3,2⟩,⟨1,0⟩,⟨1,0⟩,⟨0,0⟩,0⟩,
  ⟨⟨4,2⟩,⟨4,2⟩,⟨2,1⟩,⟨2,1⟩,⟨1,0⟩,1⟩,
  ⟨⟨5,3⟩,⟨5,3⟩,⟨2,1⟩,⟨2,1⟩,⟨1,0⟩,1⟩,
  ⟨⟨6,3⟩,⟨6,3⟩,⟨3,2⟩,⟨4,2⟩,⟨2,1⟩,1⟩,
  ⟨⟨7,4⟩,⟨7,4⟩,⟨3,2⟩,⟨4,2⟩,⟨2,1⟩,1⟩,
  ⟨⟨8,4⟩,⟨8,4⟩,⟨4,2⟩,⟨4,2⟩,⟨2,1⟩,1⟩,
  ⟨⟨9,4⟩,⟨9,4⟩,⟨4,2⟩,⟨4,2⟩,⟨2,1⟩,1⟩,
  ⟨⟨10,4⟩,⟨10,4⟩,⟨5,3⟩,⟨6,3⟩,⟨3,2⟩,1⟩,
  ⟨⟨11,5⟩,⟨11,5⟩,⟨5,3⟩,⟨6,3⟩,⟨3,2⟩,1⟩,
  ⟨⟨12,5⟩,⟨12,5⟩,⟨6,3⟩,⟨6,3⟩,⟨3,2⟩,1⟩,
  ⟨⟨13,6⟩,⟨13,6⟩,⟨6,3⟩,⟨6,3⟩,⟨3,2⟩,1⟩,
  ⟨⟨14,6⟩,⟨14,6⟩,⟨7,4⟩,⟨10,4⟩,⟨5,3⟩,1⟩,
  ⟨⟨15,6⟩,⟨15,6⟩,⟨7,4⟩,⟨10,4⟩,⟨5,3⟩,1⟩,
  ⟨⟨16,6⟩,⟨16,6⟩,⟨8,4⟩,⟨10,4⟩,⟨5,3⟩,1⟩,
  ⟨⟨17,7⟩,⟨17,7⟩,⟨8,4⟩,⟨10,4⟩,⟨5,3⟩,2⟩,
  ⟨⟨18,7⟩,⟨18,7⟩,⟨9,4⟩,⟨10,4⟩,⟨5,3⟩,2⟩,
  ⟨⟨19,8⟩,⟨19,8⟩,⟨9,4⟩,⟨10,4⟩,⟨5,3⟩,2⟩,
  ⟨⟨20,8⟩,⟨20,8⟩,⟨10,4⟩,⟨10,4⟩,⟨5,3⟩,2⟩,
  ⟨⟨21,8⟩,⟨21,8⟩,⟨10,4⟩,⟨10,4⟩,⟨5,3⟩,2⟩,
  ⟨⟨22,8⟩,⟨22,8⟩,⟨11,5⟩,⟨11,5⟩,⟨5,3⟩,3⟩,
  ⟨⟨23,9⟩,⟨23,9⟩,⟨11,5⟩,⟨11,5⟩,⟨5,3⟩,3⟩,
  ⟨⟨24,9⟩,⟨24,9⟩,⟨12,5⟩,⟨12,5⟩,⟨6,3⟩,3⟩,
  ⟨⟨25,9⟩,⟨25,9⟩,⟨12,5⟩,⟨12,5⟩,⟨6,3⟩,3⟩,
  ⟨⟨26,9⟩,⟨26,9⟩,⟨13,6⟩,⟨14,6⟩,⟨7,4⟩,3⟩,
  ⟨⟨27,9⟩,⟨27,9⟩,⟨13,6⟩,⟨14,6⟩,⟨7,4⟩,3⟩,
  ⟨⟨28,9⟩,⟨28,9⟩,⟨14,6⟩,⟨14,6⟩,⟨7,4⟩,3⟩,
  ⟨⟨29,10⟩,⟨29,10⟩,⟨14,6⟩,⟨14,6⟩,⟨7,4⟩,3⟩,
  ⟨⟨30,10⟩,⟨30,10⟩,⟨15,6⟩,⟨15,6⟩,⟨7,4⟩,3⟩,
  ⟨⟨31,11⟩,⟨31,11⟩,⟨15,6⟩,⟨15,6⟩,⟨7,4⟩,3⟩,
  ⟨⟨32,11⟩,⟨32,11⟩,⟨16,6⟩,⟨16,6⟩,⟨8,4⟩,3⟩,
  ⟨⟨33,11⟩,⟨33,11⟩,⟨16,6⟩,⟨16,6⟩,⟨8,4⟩,3⟩,
  ⟨⟨34,11⟩,⟨34,11⟩,⟨17,7⟩,⟨17,7⟩,⟨8,4⟩,4⟩,
  ⟨⟨35,11⟩,⟨35,11⟩,⟨17,7⟩,⟨17,7⟩,⟨8,4⟩,4⟩,
  ⟨⟨36,11⟩,⟨36,11⟩,⟨18,7⟩,⟨18,7⟩,⟨9,4⟩,4⟩,
  ⟨⟨37,12⟩,⟨37,12⟩,⟨18,7⟩,⟨18,7⟩,⟨9,4⟩,4⟩,
  ⟨⟨38,12⟩,⟨38,12⟩,⟨19,8⟩,⟨22,8⟩,⟨11,5⟩,4⟩,
  ⟨⟨39,12⟩,⟨39,12⟩,⟨19,8⟩,⟨22,8⟩,⟨11,5⟩,4⟩,
  ⟨⟨40,12⟩,⟨40,12⟩,⟨20,8⟩,⟨22,8⟩,⟨11,5⟩,4⟩,
  ⟨⟨41,13⟩,⟨41,13⟩,⟨20,8⟩,⟨22,8⟩,⟨11,5⟩,4⟩,
  ⟨⟨42,13⟩,⟨42,13⟩,⟨21,8⟩,⟨22,8⟩,⟨11,5⟩,4⟩,
  ⟨⟨43,14⟩,⟨43,14⟩,⟨21,8⟩,⟨22,8⟩,⟨11,5⟩,5⟩,
  ⟨⟨44,14⟩,⟨44,14⟩,⟨22,8⟩,⟨22,8⟩,⟨11,5⟩,5⟩,
  ⟨⟨45,14⟩,⟨45,14⟩,⟨22,8⟩,⟨22,8⟩,⟨11,5⟩,5⟩,
  ⟨⟨46,14⟩,⟨46,14⟩,⟨23,9⟩,⟨26,9⟩,⟨13,6⟩,5⟩,
  ⟨⟨47,15⟩,⟨47,15⟩,⟨23,9⟩,⟨26,9⟩,⟨13,6⟩,5⟩,
  ⟨⟨48,15⟩,⟨48,15⟩,⟨24,9⟩,⟨26,9⟩,⟨13,6⟩,5⟩,
  ⟨⟨49,15⟩,⟨49,15⟩,⟨24,9⟩,⟨26,9⟩,⟨13,6⟩,5⟩,
  ⟨⟨50,15⟩,⟨50,15⟩,⟨25,9⟩,⟨26,9⟩,⟨13,6⟩,5⟩,
  ⟨⟨51,15⟩,⟨51,15⟩,⟨25,9⟩,⟨26,9⟩,⟨13,6⟩,5⟩,
  ⟨⟨52,15⟩,⟨52,15⟩,⟨26,9⟩,⟨26,9⟩,⟨13,6⟩,5⟩,
  ⟨⟨53,16⟩,⟨53,16⟩,⟨26,9⟩,⟨26,9⟩,⟨13,6⟩,5⟩,
  ⟨⟨54,16⟩,⟨54,16⟩,⟨27,9⟩,⟨27,9⟩,⟨13,6⟩,5⟩,
  ⟨⟨55,16⟩,⟨55,16⟩,⟨27,9⟩,⟨27,9⟩,⟨13,6⟩,5⟩,
  ⟨⟨56,16⟩,⟨56,16⟩,⟨28,9⟩,⟨28,9⟩,⟨14,6⟩,5⟩,
  ⟨⟨57,16⟩,⟨57,16⟩,⟨28,9⟩,⟨28,9⟩,⟨14,6⟩,5⟩,
  ⟨⟨58,16⟩,⟨58,16⟩,⟨29,10⟩,⟨29,10⟩,⟨14,6⟩,6⟩,
  ⟨⟨59,17⟩,⟨59,17⟩,⟨29,10⟩,⟨29,10⟩,⟨14,6⟩,6⟩,
  ⟨⟨60,17⟩,⟨60,17⟩,⟨30,10⟩,⟨30,10⟩,⟨15,6⟩,6⟩,
  ⟨⟨61,18⟩,⟨61,18⟩,⟨30,10⟩,⟨30,10⟩,⟨15,6⟩,6⟩,
  ⟨⟨62,18⟩,⟨62,18⟩,⟨31,11⟩,⟨34,11⟩,⟨17,7⟩,6⟩,
  ⟨⟨63,18⟩,⟨63,18⟩,⟨31,11⟩,⟨34,11⟩,⟨17,7⟩,6⟩,
  ⟨⟨64,18⟩,⟨64,18⟩,⟨32,11⟩,⟨34,11⟩,⟨17,7⟩,6⟩,
  ⟨⟨65,18⟩,⟨65,18⟩,⟨32,11⟩,⟨34,11⟩,⟨17,7⟩,6⟩,
  ⟨⟨66,18⟩,⟨66,18⟩,⟨33,11⟩,⟨34,11⟩,⟨17,7⟩,6⟩,
  ⟨⟨67,19⟩,⟨67,19⟩,⟨33,11⟩,⟨34,11⟩,⟨17,7⟩,6⟩,
  ⟨⟨68,19⟩,⟨68,19⟩,⟨34,11⟩,⟨34,11⟩,⟨17,7⟩,6⟩,
  ⟨⟨69,19⟩,⟨69,19⟩,⟨34,11⟩,⟨34,11⟩,⟨17,7⟩,6⟩,
  ⟨⟨70,19⟩,⟨70,19⟩,⟨35,11⟩,⟨35,11⟩,⟨17,7⟩,6⟩,
  ⟨⟨71,20⟩,⟨71,20⟩,⟨35,11⟩,⟨35,11⟩,⟨17,7⟩,6⟩,
  ⟨⟨72,20⟩,⟨72,20⟩,⟨36,11⟩,⟨36,11⟩,⟨18,7⟩,6⟩,
  ⟨⟨73,21⟩,⟨73,21⟩,⟨36,11⟩,⟨36,11⟩,⟨18,7⟩,7⟩,
  ⟨⟨74,21⟩,⟨74,21⟩,⟨37,12⟩,⟨38,12⟩,⟨19,8⟩,7⟩,
  ⟨⟨75,21⟩,⟨75,21⟩,⟨37,12⟩,⟨38,12⟩,⟨19,8⟩,7⟩,
  ⟨⟨76,21⟩,⟨76,21⟩,⟨38,12⟩,⟨38,12⟩,⟨19,8⟩,7⟩,
  ⟨⟨77,21⟩,⟨77,21⟩,⟨38,12⟩,⟨38,12⟩,⟨19,8⟩,7⟩,
  ⟨⟨78,21⟩,⟨78,21⟩,⟨39,12⟩,⟨39,12⟩,⟨19,8⟩,7⟩,
  ⟨⟨79,22⟩,⟨79,22⟩,⟨39,12⟩,⟨39,12⟩,⟨19,8⟩,7⟩,
  ⟨⟨80,22⟩,⟨81,22⟩,⟨40,12⟩,⟨40,12⟩,⟨20,8⟩,7⟩,
  ⟨⟨82,22⟩,⟨83,23⟩,⟨41,13⟩,⟨41,13⟩,⟨20,8⟩,8⟩,
  ⟨⟨84,23⟩,⟨85,23⟩,⟨42,13⟩,⟨42,13⟩,⟨21,8⟩,8⟩,
  ⟨⟨86,23⟩,⟨87,23⟩,⟨43,14⟩,⟨46,14⟩,⟨23,9⟩,8⟩,
  ⟨⟨88,23⟩,⟨89,24⟩,⟨44,14⟩,⟨46,14⟩,⟨23,9⟩,8⟩,
  ⟨⟨90,24⟩,⟨91,24⟩,⟨45,14⟩,⟨46,14⟩,⟨23,9⟩,8⟩,
  ⟨⟨92,24⟩,⟨93,24⟩,⟨46,14⟩,⟨46,14⟩,⟨23,9⟩,8⟩,
  ⟨⟨94,24⟩,⟨95,24⟩,⟨47,15⟩,⟨47,15⟩,⟨23,9⟩,9⟩,
  ⟨⟨96,24⟩,⟨97,25⟩,⟨48,15⟩,⟨48,15⟩,⟨24,9⟩,9⟩,
  ⟨⟨98,25⟩,⟨99,25⟩,⟨49,15⟩,⟨49,15⟩,⟨24,9⟩,9⟩,
  ⟨⟨100,25⟩,⟨101,26⟩,⟨50,15⟩,⟨50,15⟩,⟨25,9⟩,9⟩,
  ⟨⟨102,26⟩,⟨103,27⟩,⟨51,15⟩,⟨51,15⟩,⟨25,9⟩,9⟩,
  ⟨⟨104,27⟩,⟨105,27⟩,⟨52,15⟩,⟨52,15⟩,⟨26,9⟩,9⟩,
  ⟨⟨106,27⟩,⟨107,28⟩,⟨53,16⟩,⟨58,16⟩,⟨29,10⟩,10⟩,
  ⟨⟨108,28⟩,⟨109,29⟩,⟨54,16⟩,⟨58,16⟩,⟨29,10⟩,10⟩,
  ⟨⟨110,29⟩,⟨111,29⟩,⟨55,16⟩,⟨58,16⟩,⟨29,10⟩,10⟩,
  ⟨⟨112,29⟩,⟨113,30⟩,⟨56,16⟩,⟨58,16⟩,⟨29,10⟩,10⟩,
  ⟨⟨114,30⟩,⟨115,30⟩,⟨57,16⟩,⟨58,16⟩,⟨29,10⟩,10⟩,
  ⟨⟨116,30⟩,⟨117,30⟩,⟨58,16⟩,⟨58,16⟩,⟨29,10⟩,10⟩,
  ⟨⟨118,30⟩,⟨119,30⟩,⟨59,17⟩,⟨59,17⟩,⟨29,10⟩,11⟩,
  ⟨⟨120,30⟩,⟨122,30⟩,⟨61,18⟩,⟨62,18⟩,⟨31,11⟩,11⟩,
  ⟨⟨123,30⟩,⟨125,30⟩,⟨62,18⟩,⟨62,18⟩,⟨31,11⟩,11⟩,
  ⟨⟨126,30⟩,⟨128,31⟩,⟨64,18⟩,⟨64,18⟩,⟨32,11⟩,11⟩,
  ⟨⟨129,31⟩,⟨131,32⟩,⟨65,18⟩,⟨65,18⟩,⟨32,11⟩,11⟩,
  ⟨⟨132,32⟩,⟨134,32⟩,⟨67,19⟩,⟨67,19⟩,⟨33,11⟩,12⟩,
  ⟨⟨135,32⟩,⟨137,33⟩,⟨68,19⟩,⟨68,19⟩,⟨34,11⟩,12⟩,
  ⟨⟨138,33⟩,⟨140,34⟩,⟨70,19⟩,⟨70,19⟩,⟨35,11⟩,12⟩,
  ⟨⟨141,34⟩,⟨143,34⟩,⟨71,20⟩,⟨71,20⟩,⟨35,11⟩,13⟩,
  ⟨⟨144,34⟩,⟨146,34⟩,⟨73,21⟩,⟨74,21⟩,⟨37,12⟩,13⟩,
  ⟨⟨147,34⟩,⟨148,34⟩,⟨74,21⟩,⟨74,21⟩,⟨37,12⟩,13⟩,
  ⟨⟨149,35⟩,⟨151,36⟩,⟨75,21⟩,⟨75,21⟩,⟨37,12⟩,14⟩,
  ⟨⟨152,36⟩,⟨154,36⟩,⟨77,21⟩,⟨77,21⟩,⟨38,12⟩,14⟩,
  ⟨⟨155,36⟩,⟨157,37⟩,⟨78,21⟩,⟨78,21⟩,⟨39,12⟩,14⟩,
  ⟨⟨158,37⟩,⟨160,37⟩,⟨80,22⟩,⟨82,22⟩,⟨41,13⟩,14⟩,
  ⟨⟨161,37⟩,⟨164,38⟩,⟨82,22⟩,⟨82,22⟩,⟨41,13⟩,14⟩,
  ⟨⟨165,38⟩,⟨168,39⟩,⟨84,23⟩,⟨86,23⟩,⟨43,14⟩,14⟩,
  ⟨⟨169,39⟩,⟨172,39⟩,⟨86,23⟩,⟨86,23⟩,⟨43,14⟩,14⟩,
  ⟨⟨173,40⟩,⟨176,40⟩,⟨88,23⟩,⟨88,23⟩,⟨44,14⟩,14⟩,
  ⟨⟨177,40⟩,⟨180,41⟩,⟨90,24⟩,⟨94,24⟩,⟨47,15⟩,14⟩,
  ⟨⟨181,42⟩,⟨184,42⟩,⟨92,24⟩,⟨94,24⟩,⟨47,15⟩,15⟩,
  ⟨⟨185,42⟩,⟨188,42⟩,⟨94,24⟩,⟨94,24⟩,⟨47,15⟩,15⟩,
  ⟨⟨189,42⟩,⟨192,43⟩,⟨96,24⟩,⟨96,24⟩,⟨48,15⟩,15⟩,
  ⟨⟨193,44⟩,⟨196,44⟩,⟨98,25⟩,⟨98,25⟩,⟨49,15⟩,16⟩,
  ⟨⟨197,45⟩,⟨200,46⟩,⟨100,25⟩,⟨100,25⟩,⟨50,15⟩,16⟩,
  ⟨⟨201,46⟩,⟨205,46⟩,⟨102,26⟩,⟨102,26⟩,⟨51,15⟩,17⟩,
  ⟨⟨206,46⟩,⟨210,46⟩,⟨105,27⟩,⟨106,27⟩,⟨53,16⟩,17⟩,
  ⟨⟨211,47⟩,⟨215,47⟩,⟨107,28⟩,⟨107,28⟩,⟨53,16⟩,18⟩,
  ⟨⟨216,47⟩,⟨220,47⟩,⟨110,29⟩,⟨122,30⟩,⟨61,18⟩,18⟩,
  ⟨⟨221,47⟩,⟨225,48⟩,⟨112,29⟩,⟨122,30⟩,⟨61,18⟩,18⟩,
  ⟨⟨226,48⟩,⟨226,48⟩,⟨113,30⟩,⟨122,30⟩,⟨61,18⟩,18⟩,
  ⟨⟨227,49⟩,⟨231,50⟩,⟨115,30⟩,⟨122,30⟩,⟨61,18⟩,19⟩,
  ⟨⟨232,50⟩,⟨236,51⟩,⟨118,30⟩,⟨122,30⟩,⟨61,18⟩,19⟩,
  ⟨⟨237,51⟩,⟨241,53⟩,⟨120,30⟩,⟨122,30⟩,⟨61,18⟩,19⟩,
  ⟨⟨242,53⟩,⟨247,53⟩,⟨123,30⟩,⟨123,30⟩,⟨61,18⟩,19⟩,
  ⟨⟨248,53⟩,⟨253,54⟩,⟨126,30⟩,⟨126,30⟩,⟨63,18⟩,19⟩,
  ⟨⟨254,54⟩,⟨259,55⟩,⟨129,31⟩,⟨129,31⟩,⟨64,18⟩,20⟩,
  ⟨⟨260,55⟩,⟨265,56⟩,⟨132,32⟩,⟨134,32⟩,⟨67,19⟩,21⟩,
  ⟨⟨266,56⟩,⟨271,58⟩,⟨135,32⟩,⟨135,32⟩,⟨67,19⟩,21⟩,
  ⟨⟨272,58⟩,⟨277,59⟩,⟨138,33⟩,⟨146,34⟩,⟨73,21⟩,21⟩,
  ⟨⟨278,59⟩,⟨283,61⟩,⟨141,34⟩,⟨146,34⟩,⟨73,21⟩,21⟩,
  ⟨⟨284,61⟩,⟨290,61⟩,⟨145,34⟩,⟨146,34⟩,⟨73,21⟩,21⟩,
  ⟨⟨291,61⟩,⟨297,62⟩,⟨148,34⟩,⟨148,34⟩,⟨74,21⟩,21⟩,
  ⟨⟨298,62⟩,⟨304,62⟩,⟨152,36⟩,⟨152,36⟩,⟨76,21⟩,23⟩,
  ⟨⟨305,62⟩,⟨311,64⟩,⟨155,36⟩,⟨155,36⟩,⟨77,21⟩,24⟩,
  ⟨⟨312,64⟩,⟨318,66⟩,⟨159,37⟩,⟨159,37⟩,⟨79,22⟩,24⟩,
  ⟨⟨319,66⟩,⟨325,66⟩,⟨162,37⟩,⟨162,37⟩,⟨81,22⟩,24⟩,
  ⟨⟨326,66⟩,⟨333,67⟩,⟨166,38⟩,⟨166,38⟩,⟨83,23⟩,24⟩,
  ⟨⟨334,67⟩,⟨341,68⟩,⟨170,39⟩,⟨170,39⟩,⟨85,23⟩,25⟩,
  ⟨⟨342,68⟩,⟨349,70⟩,⟨174,40⟩,⟨178,40⟩,⟨89,24⟩,26⟩,
  ⟨⟨350,70⟩,⟨357,71⟩,⟨178,40⟩,⟨178,40⟩,⟨89,24⟩,26⟩,
  ⟨⟨358,71⟩,⟨365,72⟩,⟨182,42⟩,⟨182,42⟩,⟨91,24⟩,28⟩,
  ⟨⟨366,72⟩,⟨374,74⟩,⟨187,42⟩,⟨187,42⟩,⟨93,24⟩,28⟩,
  ⟨⟨375,74⟩,⟨383,76⟩,⟨191,43⟩,⟨218,47⟩,⟨109,29⟩,28⟩,
  ⟨⟨384,76⟩,⟨392,77⟩,⟨196,44⟩,⟨218,47⟩,⟨109,29⟩,29⟩,
  ⟨⟨393,77⟩,⟨401,79⟩,⟨200,46⟩,⟨218,47⟩,⟨109,29⟩,29⟩,
  ⟨⟨402,79⟩,⟨411,80⟩,⟨205,46⟩,⟨218,47⟩,⟨109,29⟩,29⟩,
  ⟨⟨412,80⟩,⟨421,82⟩,⟨210,46⟩,⟨218,47⟩,⟨109,29⟩,29⟩,
  ⟨⟨422,82⟩,⟨431,83⟩,⟨215,47⟩,⟨218,47⟩,⟨109,29⟩,29⟩,
  ⟨⟨432,83⟩,⟨441,85⟩,⟨220,47⟩,⟨220,47⟩,⟨110,29⟩,30⟩,
  ⟨⟨442,85⟩,⟨452,87⟩,⟨226,48⟩,⟨226,48⟩,⟨113,30⟩,30⟩,
  ⟨⟨453,87⟩,⟨463,90⟩,⟨231,50⟩,⟨231,50⟩,⟨115,30⟩,32⟩,
  ⟨⟨464,90⟩,⟨474,91⟩,⟨237,51⟩,⟨237,51⟩,⟨118,30⟩,34⟩,
  ⟨⟨475,91⟩,⟨485,92⟩,⟨242,53⟩,⟨242,53⟩,⟨121,30⟩,36⟩,
  ⟨⟨486,92⟩,⟨497,94⟩,⟨248,53⟩,⟨248,53⟩,⟨124,30⟩,36⟩,
  ⟨⟨498,94⟩,⟨509,97⟩,⟨254,54⟩,⟨254,54⟩,⟨127,31⟩,36⟩,
  ⟨⟨510,97⟩,⟨521,98⟩,⟨260,55⟩,⟨262,55⟩,⟨131,32⟩,37⟩,
  ⟨⟨522,98⟩,⟨534,99⟩,⟨267,56⟩,⟨267,56⟩,⟨133,32⟩,38⟩,
  ⟨⟨535,99⟩,⟨547,101⟩,⟨273,58⟩,⟨274,58⟩,⟨137,33⟩,39⟩,
  ⟨⟨548,101⟩,⟨560,102⟩,⟨280,59⟩,⟨280,59⟩,⟨140,34⟩,39⟩,
  ⟨⟨561,102⟩,⟨574,105⟩,⟨287,61⟩,⟨302,62⟩,⟨151,36⟩,41⟩,
  ⟨⟨575,105⟩,⟨588,107⟩,⟨294,62⟩,⟨302,62⟩,⟨151,36⟩,41⟩,
  ⟨⟨589,107⟩,⟨602,110⟩,⟨301,62⟩,⟨302,62⟩,⟨151,36⟩,41⟩,
  ⟨⟨603,110⟩,⟨617,113⟩,⟨308,63⟩,⟨308,63⟩,⟨154,36⟩,43⟩,
  ⟨⟨618,113⟩,⟨632,115⟩,⟨316,65⟩,⟨316,65⟩,⟨158,37⟩,44⟩,
  ⟨⟨633,115⟩,⟨647,118⟩,⟨323,66⟩,⟨326,66⟩,⟨163,38⟩,44⟩,
  ⟨⟨648,118⟩,⟨663,121⟩,⟨331,67⟩,⟨334,67⟩,⟨167,39⟩,45⟩,
  ⟨⟨664,121⟩,⟨679,123⟩,⟨339,68⟩,⟨346,68⟩,⟨173,40⟩,45⟩,
  ⟨⟨680,123⟩,⟨696,125⟩,⟨348,69⟩,⟨348,69⟩,⟨174,40⟩,46⟩,
  ⟨⟨697,125⟩,⟨713,127⟩,⟨356,71⟩,⟨358,71⟩,⟨179,41⟩,48⟩,
  ⟨⟨714,127⟩,⟨730,129⟩,⟨365,72⟩,⟨365,72⟩,⟨182,42⟩,48⟩,
  ⟨⟨731,129⟩,⟨748,132⟩,⟨374,74⟩,⟨374,74⟩,⟨187,42⟩,50⟩,
  ⟨⟨749,132⟩,⟨766,135⟩,⟨383,76⟩,⟨386,76⟩,⟨193,44⟩,51⟩,
  ⟨⟨767,135⟩,⟨785,137⟩,⟨392,77⟩,⟨394,77⟩,⟨197,45⟩,51⟩,
  ⟨⟨786,137⟩,⟨804,139⟩,⟨402,79⟩,⟨402,79⟩,⟨201,46⟩,52⟩,
  ⟨⟨805,139⟩,⟨824,143⟩,⟨412,80⟩,⟨412,80⟩,⟨206,46⟩,54⟩,
  ⟨⟨825,143⟩,⟨844,146⟩,⟨422,82⟩,⟨422,82⟩,⟨211,47⟩,55⟩,
  ⟨⟨845,146⟩,⟨865,150⟩,⟨432,83⟩,⟨432,83⟩,⟨216,47⟩,57⟩,
  ⟨⟨866,150⟩,⟨886,153⟩,⟨443,86⟩,⟨446,86⟩,⟨223,48⟩,59⟩,
  ⟨⟨887,154⟩,⟨908,155⟩,⟨454,87⟩,⟨454,87⟩,⟨227,49⟩,60⟩,
  ⟨⟨909,155⟩,⟨930,158⟩,⟨465,90⟩,⟨466,90⟩,⟨233,51⟩,61⟩,
  ⟨⟨931,158⟩,⟨953,162⟩,⟨476,91⟩,⟨478,91⟩,⟨239,52⟩,62⟩,
  ⟨⟨954,162⟩,⟨976,164⟩,⟨488,93⟩,⟨488,93⟩,⟨244,53⟩,63⟩,
  ⟨⟨977,165⟩,⟨1000,168⟩,⟨500,95⟩,⟨502,95⟩,⟨251,54⟩,65⟩,
  ⟨⟨1001,168⟩,⟨1025,172⟩,⟨512,97⟩,⟨514,97⟩,⟨257,55⟩,66⟩,
  ⟨⟨1026,172⟩,⟨1050,176⟩,⟨525,99⟩,⟨538,99⟩,⟨269,57⟩,67⟩,
  ⟨⟨1051,177⟩,⟨1076,180⟩,⟨538,99⟩,⟨538,99⟩,⟨269,57⟩,67⟩,
  ⟨⟨1077,180⟩,⟨1102,184⟩,⟨551,101⟩,⟨554,101⟩,⟨277,59⟩,68⟩,
  ⟨⟨1103,185⟩,⟨1129,189⟩,⟨564,103⟩,⟨566,103⟩,⟨283,61⟩,69⟩,
  ⟨⟨1130,189⟩,⟨1157,191⟩,⟨578,106⟩,⟨586,106⟩,⟨293,62⟩,71⟩,
  ⟨⟨1158,191⟩,⟨1185,194⟩,⟨592,107⟩,⟨592,107⟩,⟨296,62⟩,72⟩,
  ⟨⟨1186,194⟩,⟨1214,198⟩,⟨607,111⟩,⟨607,111⟩,⟨303,62⟩,77⟩,
  ⟨⟨1215,198⟩,⟨1244,203⟩,⟨622,114⟩,⟨622,114⟩,⟨311,64⟩,79⟩,
  ⟨⟨1245,203⟩,⟨1275,205⟩,⟨637,115⟩,⟨637,115⟩,⟨318,66⟩,79⟩,
  ⟨⟨1276,205⟩,⟨1306,213⟩,⟨653,119⟩,⟨653,119⟩,⟨326,66⟩,83⟩,
  ⟨⟨1307,214⟩,⟨1338,217⟩,⟨669,121⟩,⟨669,121⟩,⟨334,67⟩,85⟩,
  ⟨⟨1339,217⟩,⟨1371,219⟩,⟨685,124⟩,⟨685,124⟩,⟨342,68⟩,87⟩,
  ⟨⟨1372,219⟩,⟨1405,222⟩,⟨702,126⟩,⟨702,126⟩,⟨351,70⟩,87⟩,
  ⟨⟨1406,222⟩,⟨1440,228⟩,⟨720,128⟩,⟨720,128⟩,⟨360,72⟩,88⟩,
  ⟨⟨1441,228⟩,⟨1476,233⟩,⟨738,130⟩,⟨738,130⟩,⟨369,73⟩,90⟩,
  ⟨⟨1477,233⟩,⟨1512,240⟩,⟨756,133⟩,⟨756,133⟩,⟨378,74⟩,93⟩,
  ⟨⟨1513,240⟩,⟨1549,244⟩,⟨774,137⟩,⟨774,137⟩,⟨387,76⟩,95⟩,
  ⟨⟨1550,244⟩,⟨1587,250⟩,⟨793,138⟩,⟨793,138⟩,⟨396,77⟩,96⟩,
  ⟨⟨1588,250⟩,⟨1626,257⟩,⟨813,141⟩,⟨813,141⟩,⟨406,79⟩,98⟩,
  ⟨⟨1627,258⟩,⟨1666,261⟩,⟨833,145⟩,⟨833,145⟩,⟨416,80⟩,102⟩,
  ⟨⟨1667,262⟩,⟨1707,266⟩,⟨853,147⟩,⟨853,147⟩,⟨426,82⟩,103⟩,
  ⟨⟨1708,266⟩,⟨1749,272⟩,⟨874,150⟩,⟨874,150⟩,⟨437,84⟩,104⟩,
  ⟨⟨1750,272⟩,⟨1792,278⟩,⟨896,154⟩,⟨896,154⟩,⟨448,86⟩,107⟩,
  ⟨⟨1793,278⟩,⟨1836,282⟩,⟨918,156⟩,⟨918,156⟩,⟨459,88⟩,108⟩,
  ⟨⟨1837,282⟩,⟨1881,289⟩,⟨940,159⟩,⟨940,159⟩,⟨470,91⟩,109⟩,
  ⟨⟨1882,289⟩,⟨1928,293⟩,⟨964,162⟩,⟨964,162⟩,⟨482,92⟩,111⟩,
  ⟨⟨1929,293⟩,⟨1976,298⟩,⟨988,166⟩,⟨988,166⟩,⟨494,94⟩,114⟩,
  ⟨⟨1977,298⟩,⟨2025,306⟩,⟨1012,169⟩,⟨1012,169⟩,⟨506,96⟩,116⟩,
  ⟨⟨2026,306⟩,⟨2075,312⟩,⟨1037,174⟩,⟨1037,174⟩,⟨518,97⟩,121⟩,
  ⟨⟨2076,312⟩,⟨2126,319⟩,⟨1063,179⟩,⟨1063,179⟩,⟨531,99⟩,125⟩,
  ⟨⟨2127,319⟩,⟨2179,327⟩,⟨1089,181⟩,⟨1089,181⟩,⟨544,100⟩,127⟩,
  ⟨⟨2180,327⟩,⟨2233,331⟩,⟨1116,186⟩,⟨1116,186⟩,⟨558,102⟩,131⟩,
  ⟨⟨2234,331⟩,⟨2288,340⟩,⟨1144,189⟩,⟨1144,189⟩,⟨572,105⟩,132⟩,
  ⟨⟨2289,340⟩,⟨2345,347⟩,⟨1172,193⟩,⟨1172,193⟩,⟨586,106⟩,136⟩,
  ⟨⟨2346,347⟩,⟨2403,357⟩,⟨1201,197⟩,⟨1201,197⟩,⟨600,109⟩,139⟩,
  ⟨⟨2404,357⟩,⟨2463,364⟩,⟨1231,202⟩,⟨1231,202⟩,⟨615,112⟩,142⟩,
  ⟨⟨2464,364⟩,⟨2524,369⟩,⟨1262,205⟩,⟨1262,205⟩,⟨631,115⟩,142⟩,
  ⟨⟨2525,369⟩,⟨2587,376⟩,⟨1293,210⟩,⟨1293,210⟩,⟨646,117⟩,146⟩,
  ⟨⟨2588,376⟩,⟨2651,383⟩,⟨1325,216⟩,⟨1325,216⟩,⟨662,121⟩,149⟩,
  ⟨⟨2652,383⟩,⟨2717,396⟩,⟨1358,217⟩,⟨1358,217⟩,⟨679,123⟩,150⟩,
  ⟨⟨2718,396⟩,⟨2784,404⟩,⟨1392,221⟩,⟨1392,221⟩,⟨696,125⟩,153⟩,
  ⟨⟨2785,404⟩,⟨2853,414⟩,⟨1426,224⟩,⟨1426,224⟩,⟨713,127⟩,156⟩,
  ⟨⟨2854,414⟩,⟨2924,422⟩,⟨1462,232⟩,⟨1462,232⟩,⟨731,129⟩,163⟩,
  ⟨⟨2925,422⟩,⟨2997,429⟩,⟨1498,238⟩,⟨1498,238⟩,⟨749,132⟩,167⟩,
  ⟨⟨2998,429⟩,⟨3071,439⟩,⟨1535,242⟩,⟨1535,242⟩,⟨767,135⟩,169⟩,
  ⟨⟨3072,439⟩,⟨3147,446⟩,⟨1573,248⟩,⟨1573,248⟩,⟨786,137⟩,174⟩,
  ⟨⟨3148,446⟩,⟨3225,456⟩,⟨1612,254⟩,⟨1612,254⟩,⟨806,139⟩,180⟩,
  ⟨⟨3226,456⟩,⟨3305,464⟩,⟨1652,259⟩,⟨1652,259⟩,⟨826,143⟩,182⟩,
  ⟨⟨3306,464⟩,⟨3387,476⟩,⟨1693,264⟩,⟨1693,264⟩,⟨846,146⟩,186⟩,
  ⟨⟨3388,476⟩,⟨3471,487⟩,⟨1735,270⟩,⟨1735,270⟩,⟨867,150⟩,189⟩,
  ⟨⟨3472,487⟩,⟨3557,498⟩,⟨1778,275⟩,⟨1778,275⟩,⟨889,154⟩,192⟩,
  ⟨⟨3558,498⟩,⟨3645,510⟩,⟨1822,280⟩,⟨1822,280⟩,⟨911,156⟩,196⟩,
  ⟨⟨3646,510⟩,⟨3736,521⟩,⟨1868,285⟩,⟨1868,285⟩,⟨934,158⟩,201⟩,
  ⟨⟨3737,521⟩,⟨3829,531⟩,⟨1914,293⟩,⟨1914,293⟩,⟨957,162⟩,206⟩,
  ⟨⟨3830,531⟩,⟨3924,544⟩,⟨1962,297⟩,⟨1962,297⟩,⟨981,165⟩,209⟩,
  ⟨⟨3925,544⟩,⟨4022,556⟩,⟨2011,305⟩,⟨2011,305⟩,⟨1005,168⟩,216⟩,
  ⟨⟨4023,556⟩,⟨4122,566⟩,⟨2061,310⟩,⟨2061,310⟩,⟨1030,172⟩,218⟩,
  ⟨⟨4123,566⟩,⟨4225,578⟩,⟨2112,318⟩,⟨2112,318⟩,⟨1056,177⟩,223⟩,
  ⟨⟨4226,578⟩,⟨4330,591⟩,⟨2165,326⟩,⟨2165,326⟩,⟨1082,180⟩,230⟩,
  ⟨⟨4331,591⟩,⟨4438,602⟩,⟨2219,330⟩,⟨2219,330⟩,⟨1109,186⟩,230⟩,
  ⟨⟨4439,602⟩,⟨4548,616⟩,⟨2274,338⟩,⟨2274,338⟩,⟨1137,189⟩,237⟩,
  ⟨⟨4549,617⟩,⟨4661,630⟩,⟨2330,344⟩,⟨2330,344⟩,⟨1165,192⟩,242⟩,
  ⟨⟨4662,630⟩,⟨4777,641⟩,⟨2388,354⟩,⟨2388,354⟩,⟨1194,196⟩,249⟩,
  ⟨⟨4778,641⟩,⟨4896,654⟩,⟨2448,363⟩,⟨2448,363⟩,⟨1224,200⟩,256⟩,
  ⟨⟨4897,654⟩,⟨5018,672⟩,⟨2509,368⟩,⟨2509,368⟩,⟨1254,204⟩,260⟩,
  ⟨⟨5019,672⟩,⟨5143,685⟩,⟨2571,375⟩,⟨2571,375⟩,⟨1285,208⟩,264⟩,
  ⟨⟨5144,685⟩,⟨5271,698⟩,⟨2635,382⟩,⟨2635,382⟩,⟨1317,214⟩,267⟩,
  ⟨⟨5272,698⟩,⟨5402,712⟩,⟨2701,393⟩,⟨2701,393⟩,⟨1350,217⟩,277⟩,
  ⟨⟨5403,712⟩,⟨5537,732⟩,⟨2768,403⟩,⟨2768,403⟩,⟨1384,221⟩,286⟩,
  ⟨⟨5538,732⟩,⟨5675,747⟩,⟨2837,412⟩,⟨2837,412⟩,⟨1418,223⟩,295⟩,
  ⟨⟨5676,747⟩,⟨5816,763⟩,⟨2908,420⟩,⟨2908,420⟩,⟨1454,231⟩,298⟩,
  ⟨⟨5817,763⟩,⟨5961,781⟩,⟨2980,429⟩,⟨2980,429⟩,⟨1490,237⟩,303⟩,
  ⟨⟨5962,781⟩,⟨6110,796⟩,⟨3055,437⟩,⟨3055,437⟩,⟨1527,241⟩,309⟩,
  ⟨⟨6111,796⟩,⟨6262,813⟩,⟨3131,445⟩,⟨3131,445⟩,⟨1565,246⟩,315⟩,
  ⟨⟨6263,814⟩,⟨6418,834⟩,⟨3209,454⟩,⟨3209,454⟩,⟨1604,252⟩,321⟩,
  ⟨⟨6419,834⟩,⟨6578,851⟩,⟨3289,462⟩,⟨3289,462⟩,⟨1644,259⟩,324⟩,
  ⟨⟨6579,851⟩,⟨6742,869⟩,⟨3371,475⟩,⟨3371,475⟩,⟨1685,263⟩,336⟩,
  ⟨⟨6743,869⟩,⟨6910,888⟩,⟨3455,482⟩,⟨3455,482⟩,⟨1727,269⟩,339⟩,
  ⟨⟨6911,889⟩,⟨7082,909⟩,⟨3541,496⟩,⟨3541,496⟩,⟨1770,274⟩,351⟩,
  ⟨⟨7083,909⟩,⟨7259,928⟩,⟨3629,507⟩,⟨3629,507⟩,⟨1814,280⟩,359⟩,
  ⟨⟨7260,928⟩,⟨7440,942⟩,⟨3720,519⟩,⟨3720,519⟩,⟨1860,283⟩,370⟩,
  ⟨⟨7441,942⟩,⟨7626,968⟩,⟨3813,529⟩,⟨3813,529⟩,⟨1906,291⟩,376⟩,
  ⟨⟨7627,968⟩,⟨7816,987⟩,⟨3908,540⟩,⟨3908,540⟩,⟨1954,297⟩,384⟩,
  ⟨⟨7817,988⟩,⟨8011,1009⟩,⟨4005,552⟩,⟨4005,552⟩,⟨2002,303⟩,393⟩,
  ⟨⟨8012,1009⟩,⟨8211,1029⟩,⟨4105,565⟩,⟨4105,565⟩,⟨2052,309⟩,403⟩,
  ⟨⟨8212,1029⟩,⟨8416,1051⟩,⟨4208,575⟩,⟨4208,575⟩,⟨2104,317⟩,408⟩,
  ⟨⟨8417,1051⟩,⟨8626,1073⟩,⟨4313,590⟩,⟨4313,590⟩,⟨2156,325⟩,418⟩,
  ⟨⟨8627,1074⟩,⟨8841,1102⟩,⟨4420,600⟩,⟨4420,600⟩,⟨2210,329⟩,428⟩,
  ⟨⟨8842,1102⟩,⟨9062,1126⟩,⟨4531,615⟩,⟨4531,615⟩,⟨2265,335⟩,440⟩,
  ⟨⟨9063,1126⟩,⟨9288,1150⟩,⟨4644,627⟩,⟨4644,627⟩,⟨2322,344⟩,447⟩,
  ⟨⟨9289,1150⟩,⟨9520,1178⟩,⟨4760,641⟩,⟨4760,641⟩,⟨2380,352⟩,457⟩,
  ⟨⟨9521,1179⟩,⟨9758,1203⟩,⟨4879,653⟩,⟨4879,653⟩,⟨2439,361⟩,463⟩,
  ⟨⟨9759,1203⟩,⟨10001,1229⟩,⟨5000,669⟩,⟨5000,669⟩,⟨2500,367⟩,477⟩,
  ⟨⟨10002,1229⟩,⟨10251,1256⟩,⟨5125,685⟩,⟨5125,685⟩,⟨2562,375⟩,489⟩,
  ⟨⟨10252,1256⟩,⟨10507,1285⟩,⟨5253,697⟩,⟨5253,697⟩,⟨2626,381⟩,499⟩,
  ⟨⟨10508,1285⟩,⟨10769,1311⟩,⟨5384,709⟩,⟨5384,709⟩,⟨2692,391⟩,505⟩,
  ⟨⟨10770,1311⟩,⟨11038,1337⟩,⟨5519,729⟩,⟨5519,729⟩,⟨2759,402⟩,518⟩,
  ⟨⟨11039,1337⟩,⟨11313,1367⟩,⟨5656,744⟩,⟨5656,744⟩,⟨2828,410⟩,529⟩,
  ⟨⟨11314,1367⟩,⟨11595,1395⟩,⟨5797,760⟩,⟨5797,760⟩,⟨2898,419⟩,540⟩,
  ⟨⟨11596,1395⟩,⟨11884,1423⟩,⟨5942,780⟩,⟨5942,780⟩,⟨2971,429⟩,554⟩,
  ⟨⟨11885,1423⟩,⟨12181,1457⟩,⟨6090,794⟩,⟨6090,794⟩,⟨3045,436⟩,566⟩,
  ⟨⟨12182,1457⟩,⟨12485,1489⟩,⟨6242,811⟩,⟨6242,811⟩,⟨3121,445⟩,578⟩,
  ⟨⟨12486,1489⟩,⟨12797,1525⟩,⟨6398,834⟩,⟨6398,834⟩,⟨3199,452⟩,599⟩,
  ⟨⟨12798,1525⟩,⟨13116,1560⟩,⟨6558,847⟩,⟨6558,847⟩,⟨3279,462⟩,607⟩,
  ⟨⟨13117,1560⟩,⟨13443,1593⟩,⟨6721,867⟩,⟨6721,867⟩,⟨3360,473⟩,621⟩,
  ⟨⟨13444,1593⟩,⟨13779,1629⟩,⟨6889,886⟩,⟨6889,886⟩,⟨3444,481⟩,637⟩,
  ⟨⟨13780,1629⟩,⟨14123,1663⟩,⟨7061,907⟩,⟨7061,907⟩,⟨3530,493⟩,651⟩,
  ⟨⟨14124,1663⟩,⟨14476,1696⟩,⟨7238,925⟩,⟨7238,925⟩,⟨3619,506⟩,661⟩,
  ⟨⟨14477,1696⟩,⟨14837,1738⟩,⟨7418,941⟩,⟨7418,941⟩,⟨3709,518⟩,671⟩,
  ⟨⟨14838,1738⟩,⟨15207,1775⟩,⟨7603,966⟩,⟨7603,966⟩,⟨3801,528⟩,691⟩,
  ⟨⟨15208,1775⟩,⟨15587,1818⟩,⟨7793,987⟩,⟨7793,987⟩,⟨3896,539⟩,707⟩,
  ⟨⟨15588,1818⟩,⟨15976,1861⟩,⟨7988,1006⟩,⟨7988,1006⟩,⟨3994,550⟩,721⟩,
  ⟨⟨15977,1861⟩,⟨16375,1899⟩,⟨8187,1027⟩,⟨8187,1027⟩,⟨4093,564⟩,734⟩,
  ⟨⟨16376,1899⟩,⟨16784,1938⟩,⟨8392,1051⟩,⟨8392,1051⟩,⟨4196,574⟩,753⟩,
  ⟨⟨16785,1938⟩,⟨17203,1981⟩,⟨8601,1071⟩,⟨8601,1071⟩,⟨4300,590⟩,764⟩,
  ⟨⟨17204,1981⟩,⟨17633,2027⟩,⟨8816,1097⟩,⟨8816,1097⟩,⟨4408,599⟩,787⟩,
  ⟨⟨17634,2027⟩,⟨18073,2071⟩,⟨9036,1122⟩,⟨9036,1122⟩,⟨4518,613⟩,804⟩,
  ⟨⟨18074,2071⟩,⟨18524,2122⟩,⟨9262,1147⟩,⟨9262,1147⟩,⟨4631,624⟩,826⟩,
  ⟨⟨18525,2122⟩,⟨18987,2158⟩,⟨9493,1176⟩,⟨9493,1176⟩,⟨4746,639⟩,845⟩,
  ⟨⟨18988,2158⟩,⟨19461,2206⟩,⟨9730,1199⟩,⟨9730,1199⟩,⟨4865,651⟩,863⟩,
  ⟨⟨19462,2206⟩,⟨19947,2254⟩,⟨9973,1229⟩,⟨9973,1229⟩,⟨4986,666⟩,885⟩,
  ⟨⟨19948,2254⟩,⟨20445,2310⟩,⟨10222,1253⟩,⟨10222,1253⟩,⟨5111,683⟩,900⟩,
  ⟨⟨20446,2310⟩,⟨20956,2356⟩,⟨10478,1282⟩,⟨10478,1282⟩,⟨5239,697⟩,921⟩,
  ⟨⟨20957,2356⟩,⟨21479,2407⟩,⟨10739,1310⟩,⟨10739,1310⟩,⟨5369,708⟩,945⟩,
  ⟨⟨21480,2407⟩,⟨22016,2466⟩,⟨11008,1336⟩,⟨11008,1336⟩,⟨5504,727⟩,961⟩,
  ⟨⟨22017,2466⟩,⟨22566,2521⟩,⟨11283,1364⟩,⟨11283,1364⟩,⟨5641,741⟩,983⟩,
  ⟨⟨22567,2522⟩,⟨23130,2581⟩,⟨11565,1392⟩,⟨11565,1392⟩,⟨5782,758⟩,1002⟩,
  ⟨⟨23131,2582⟩,⟨23708,2637⟩,⟨11854,1421⟩,⟨11854,1421⟩,⟨5927,779⟩,1018⟩,
  ⟨⟨23709,2637⟩,⟨24300,2700⟩,⟨12150,1454⟩,⟨12150,1454⟩,⟨6075,792⟩,1047⟩,
  ⟨⟨24301,2700⟩,⟨24907,2752⟩,⟨12453,1486⟩,⟨12453,1486⟩,⟨6226,810⟩,1069⟩,
  ⟨⟨24908,2752⟩,⟨25529,2811⟩,⟨12764,1523⟩,⟨12764,1523⟩,⟨6382,832⟩,1092⟩,
  ⟨⟨25530,2811⟩,⟨26167,2875⟩,⟨13083,1556⟩,⟨13083,1556⟩,⟨6541,844⟩,1122⟩,
  ⟨⟨26168,2875⟩,⟨26821,2942⟩,⟨13410,1589⟩,⟨13410,1589⟩,⟨6705,865⟩,1144⟩,
  ⟨⟨26822,2942⟩,⟨27491,3004⟩,⟨13745,1625⟩,⟨13745,1625⟩,⟨6872,885⟩,1169⟩,
  ⟨⟨27492,3004⟩,⟨28178,3071⟩,⟨14089,1662⟩,⟨14089,1662⟩,⟨7044,906⟩,1194⟩,
  ⟨⟨28179,3071⟩,⟨28882,3145⟩,⟨14441,1693⟩,⟨14441,1693⟩,⟨7220,923⟩,1219⟩,
  ⟨⟨28883,3145⟩,⟨29604,3213⟩,⟨14802,1734⟩,⟨14802,1734⟩,⟨7401,939⟩,1254⟩,
  ⟨⟨29605,3213⟩,⟨30344,3280⟩,⟨15172,1771⟩,⟨15172,1771⟩,⟨7586,963⟩,1276⟩,
  ⟨⟨30345,3280⟩,⟨31102,3350⟩,⟨15551,1814⟩,⟨15551,1814⟩,⟨7775,985⟩,1307⟩,
  ⟨⟨31103,3350⟩,⟨31879,3424⟩,⟨15939,1858⟩,⟨15939,1858⟩,⟨7969,1006⟩,1341⟩,
  ⟨⟨31880,3424⟩,⟨32676,3505⟩,⟨16338,1894⟩,⟨16338,1894⟩,⟨8169,1025⟩,1369⟩,
  ⟨⟨32677,3505⟩,⟨33492,3585⟩,⟨16746,1935⟩,⟨16746,1935⟩,⟨8373,1048⟩,1399⟩,
  ⟨⟨33493,3586⟩,⟨34329,3669⟩,⟨17164,1976⟩,⟨17164,1976⟩,⟨8582,1069⟩,1431⟩,
  ⟨⟨34330,3669⟩,⟨35187,3751⟩,⟨17593,2022⟩,⟨17593,2022⟩,⟨8796,1095⟩,1462⟩,
  ⟨⟨35188,3751⟩,⟨36066,3830⟩,⟨18033,2065⟩,⟨18033,2065⟩,⟨9016,1121⟩,1491⟩,
  ⟨⟨36067,3831⟩,⟨36967,3920⟩,⟨18483,2117⟩,⟨18483,2117⟩,⟨9241,1146⟩,1531⟩,
  ⟨⟨36968,3920⟩,⟨37891,4007⟩,⟨18945,2154⟩,⟨18945,2154⟩,⟨9472,1173⟩,1553⟩,
  ⟨⟨37892,4007⟩,⟨38838,4091⟩,⟨19419,2198⟩,⟨19419,2198⟩,⟨9709,1197⟩,1585⟩,
  ⟨⟨38839,4092⟩,⟨39808,4183⟩,⟨19904,2250⟩,⟨19904,2250⟩,⟨9952,1227⟩,1620⟩,
  ⟨⟨39809,4183⟩,⟨40803,4271⟩,⟨20401,2305⟩,⟨20401,2305⟩,⟨10200,1252⟩,1663⟩,
  ⟨⟨40804,4271⟩,⟨41823,4372⟩,⟨20911,2352⟩,⟨20911,2352⟩,⟨10455,1278⟩,1698⟩,
  ⟨⟨41824,4372⟩,⟨42868,4483⟩,⟨21434,2406⟩,⟨21434,2406⟩,⟨10717,1306⟩,1740⟩,
  ⟨⟨42869,4483⟩,⟨43939,4570⟩,⟨21969,2461⟩,⟨21969,2461⟩,⟨10984,1333⟩,1780⟩,
  ⟨⟨43940,4570⟩,⟨45037,4677⟩,⟨22518,2517⟩,⟨22518,2517⟩,⟨11259,1361⟩,1824⟩,
  ⟨⟨45038,4677⟩,⟨46162,4775⟩,⟨23081,2578⟩,⟨23081,2578⟩,⟨11540,1390⟩,1870⟩,
  ⟨⟨46163,4775⟩,⟨47316,4879⟩,⟨23658,2631⟩,⟨23658,2631⟩,⟨11829,1418⟩,1910⟩,
  ⟨⟨47317,4880⟩,⟨48498,4990⟩,⟨24249,2698⟩,⟨24249,2698⟩,⟨12124,1452⟩,1958⟩,
  ⟨⟨48499,4990⟩,⟨49710,5104⟩,⟨24855,2748⟩,⟨24855,2748⟩,⟨12427,1483⟩,1994⟩,
  ⟨⟨49711,5105⟩,⟨50952,5217⟩,⟨25476,2810⟩,⟨25476,2810⟩,⟨12738,1519⟩,2036⟩,
  ⟨⟨50953,5217⟩,⟨52225,5339⟩,⟨26112,2870⟩,⟨26112,2870⟩,⟨13056,1555⟩,2077⟩,
  ⟨⟨52226,5339⟩,⟨53530,5455⟩,⟨26765,2937⟩,⟨26765,2937⟩,⟨13382,1587⟩,2129⟩,
  ⟨⟨53531,5455⟩,⟨54868,5578⟩,⟨27434,2998⟩,⟨27434,2998⟩,⟨13717,1622⟩,2172⟩,
  ⟨⟨54869,5579⟩,⟨56239,5705⟩,⟨28119,3068⟩,⟨28119,3068⟩,⟨14059,1658⟩,2225⟩,
  ⟨⟨56240,5705⟩,⟨57645,5838⟩,⟨28822,3139⟩,⟨28822,3139⟩,⟨14411,1689⟩,2284⟩,
  ⟨⟨57646,5838⟩,⟨59086,5974⟩,⟨29543,3207⟩,⟨29543,3207⟩,⟨14771,1731⟩,2329⟩,
  ⟨⟨59087,5974⟩,⟨60563,6104⟩,⟨30281,3274⟩,⟨30281,3274⟩,⟨15140,1769⟩,2377⟩,
  ⟨⟨60564,6104⟩,⟨62077,6240⟩,⟨31038,3343⟩,⟨31038,3343⟩,⟨15519,1811⟩,2423⟩,
  ⟨⟨62078,6240⟩,⟨63628,6378⟩,⟨31814,3419⟩,⟨31814,3419⟩,⟨15907,1854⟩,2476⟩,
  ⟨⟨63629,6379⟩,⟨65218,6517⟩,⟨32609,3500⟩,⟨32609,3500⟩,⟨16304,1892⟩,2539⟩,
  ⟨⟨65219,6517⟩,⟨66848,6660⟩,⟨33424,3579⟩,⟨33424,3579⟩,⟨16712,1933⟩,2597⟩,
  ⟨⟨66849,6660⟩,⟨68519,6813⟩,⟨34259,3659⟩,⟨34259,3659⟩,⟨17129,1974⟩,2658⟩,
  ⟨⟨68520,6813⟩,⟨70232,6961⟩,⟨35116,3744⟩,⟨35116,3744⟩,⟨17558,2018⟩,2720⟩,
  ⟨⟨70233,6961⟩,⟨71987,7126⟩,⟨35993,3823⟩,⟨35993,3823⟩,⟨17996,2064⟩,2777⟩,
  ⟨⟨71988,7126⟩,⟨73786,7285⟩,⟨36893,3911⟩,⟨36893,3911⟩,⟨18446,2113⟩,2838⟩,
  ⟨⟨73787,7285⟩,⟨75630,7451⟩,⟨37815,4000⟩,⟨37815,4000⟩,⟨18907,2150⟩,2914⟩,
  ⟨⟨75631,7451⟩,⟨77520,7615⟩,⟨38760,4085⟩,⟨38760,4085⟩,⟨19380,2193⟩,2979⟩,
  ⟨⟨77521,7616⟩,⟨79458,7787⟩,⟨39729,4176⟩,⟨39729,4176⟩,⟨19864,2247⟩,3041⟩,
  ⟨⟨79459,7787⟩,⟨81444,7968⟩,⟨40722,4264⟩,⟨40722,4264⟩,⟨20361,2301⟩,3101⟩,
  ⟨⟨81445,7968⟩,⟨83480,8151⟩,⟨41740,4365⟩,⟨41740,4365⟩,⟨20870,2346⟩,3183⟩,
  ⟨⟨83481,8151⟩,⟨85567,8326⟩,⟨42783,4473⟩,⟨42783,4473⟩,⟨21391,2401⟩,3261⟩,
  ⟨⟨85568,8326⟩,⟨87706,8518⟩,⟨43853,4565⟩,⟨43853,4565⟩,⟨21926,2457⟩,3324⟩,
  ⟨⟨87707,8518⟩,⟨89898,8703⟩,⟨44949,4669⟩,⟨44949,4669⟩,⟨22474,2513⟩,3399⟩,
  ⟨⟨89899,8704⟩,⟨92145,8898⟩,⟨46072,4766⟩,⟨46072,4766⟩,⟨23036,2570⟩,3467⟩,
  ⟨⟨92146,8898⟩,⟨94448,9110⟩,⟨47224,4870⟩,⟨47224,4870⟩,⟨23612,2627⟩,3544⟩,
  ⟨⟨94449,9110⟩,⟨96809,9320⟩,⟨48404,4978⟩,⟨48404,4978⟩,⟨24202,2693⟩,3616⟩,
  ⟨⟨96810,9320⟩,⟨99229,9525⟩,⟨49614,5096⟩,⟨49614,5096⟩,⟨24807,2743⟩,3713⟩,
  ⟨⟨99230,9525⟩,⟨101709,9739⟩,⟨50854,5208⟩,⟨50854,5208⟩,⟨25427,2803⟩,3796⟩,
  ⟨⟨101710,9739⟩,⟨104251,9957⟩,⟨52125,5329⟩,⟨52125,5329⟩,⟨26062,2866⟩,3885⟩,
  ⟨⟨104252,9957⟩,⟨106857,10183⟩,⟨53428,5448⟩,⟨53428,5448⟩,⟨26714,2931⟩,3971⟩,
  ⟨⟨106858,10183⟩,⟨109528,10412⟩,⟨54764,5570⟩,⟨54764,5570⟩,⟨27382,2993⟩,4064⟩,
  ⟨⟨109529,10412⟩,⟨112266,10645⟩,⟨56133,5696⟩,⟨56133,5696⟩,⟨28066,3061⟩,4155⟩,
  ⟨⟨112267,10645⟩,⟨115072,10878⟩,⟨57536,5830⟩,⟨57536,5830⟩,⟨28768,3133⟩,4251⟩,
  ⟨⟨115073,10878⟩,⟨117948,11129⟩,⟨58974,5960⟩,⟨58974,5960⟩,⟨29487,3203⟩,4346⟩,
  ⟨⟨117949,11129⟩,⟨120896,11378⟩,⟨60448,6096⟩,⟨60448,6096⟩,⟨30224,3269⟩,4452⟩,
  ⟨⟨120897,11378⟩,⟨123918,11642⟩,⟨61959,6226⟩,⟨61959,6226⟩,⟨30979,3339⟩,4550⟩,
  ⟨⟨123919,11642⟩,⟨127015,11901⟩,⟨63507,6365⟩,⟨63507,6365⟩,⟨31753,3415⟩,4650⟩,
  ⟨⟨127016,11901⟩,⟨130190,12175⟩,⟨65095,6502⟩,⟨65095,6502⟩,⟨32547,3492⟩,4749⟩,
  ⟨⟨130191,12175⟩,⟨133444,12453⟩,⟨66722,6650⟩,⟨66722,6650⟩,⟨33361,3574⟩,4855⟩,
  ⟨⟨133445,12453⟩,⟨136780,12741⟩,⟨68390,6801⟩,⟨68390,6801⟩,⟨34195,3653⟩,4968⟩,
  ⟨⟨136781,12741⟩,⟨140199,13024⟩,⟨70099,6945⟩,⟨70099,6945⟩,⟨35049,3734⟩,5071⟩,
  ⟨⟨140200,13024⟩,⟨143704,13320⟩,⟨71852,7111⟩,⟨71852,7111⟩,⟨35926,3816⟩,5197⟩,
  ⟨⟨143705,13320⟩,⟨147296,13616⟩,⟨73648,7272⟩,⟨73648,7272⟩,⟨36824,3905⟩,5312⟩,
  ⟨⟨147297,13616⟩,⟨150978,13930⟩,⟨75489,7435⟩,⟨75489,7435⟩,⟨37744,3994⟩,5431⟩,
  ⟨⟨150979,13931⟩,⟨154752,14252⟩,⟨77376,7602⟩,⟨77376,7602⟩,⟨38688,4075⟩,5563⟩,
  ⟨⟨154753,14253⟩,⟨158620,14571⟩,⟨79310,7772⟩,⟨79310,7772⟩,⟨39655,4168⟩,5685⟩,
  ⟨⟨158621,14572⟩,⟨162585,14893⟩,⟨81292,7954⟩,⟨81292,7954⟩,⟨40646,4260⟩,5821⟩,
  ⟨⟨162586,14893⟩,⟨166649,15224⟩,⟨83324,8134⟩,⟨83324,8134⟩,⟨41662,4359⟩,5949⟩,
  ⟨⟨166650,15224⟩,⟨170815,15570⟩,⟨85407,8312⟩,⟨85407,8312⟩,⟨42703,4465⟩,6071⟩,
  ⟨⟨170816,15570⟩,⟨175085,15924⟩,⟨87542,8498⟩,⟨87542,8498⟩,⟨43771,4557⟩,6215⟩,
  ⟨⟨175086,15924⟩,⟨179462,16289⟩,⟨89731,8688⟩,⟨89731,8688⟩,⟨44865,4661⟩,6354⟩,
  ⟨⟨179463,16289⟩,⟨183948,16657⟩,⟨91974,8886⟩,⟨91974,8886⟩,⟨45987,4760⟩,6505⟩,
  ⟨⟨183949,16658⟩,⟨188546,17043⟩,⟨94273,9092⟩,⟨94273,9092⟩,⟨47136,4862⟩,6664⟩,
  ⟨⟨188547,17043⟩,⟨193259,17435⟩,⟨96629,9303⟩,⟨96629,9303⟩,⟨48314,4972⟩,6821⟩,
  ⟨⟨193260,17435⟩,⟨198090,17828⟩,⟨99045,9509⟩,⟨99045,9509⟩,⟨49522,5086⟩,6969⟩,
  ⟨⟨198091,17829⟩,⟨203042,18230⟩,⟨101521,9722⟩,⟨101521,9722⟩,⟨50760,5200⟩,7126⟩,
  ⟨⟨203043,18230⟩,⟨208118,18644⟩,⟨104059,9940⟩,⟨104059,9940⟩,⟨52029,5322⟩,7281⟩,
  ⟨⟨208119,18644⟩,⟨213320,19075⟩,⟨106660,10163⟩,⟨106660,10163⟩,⟨53330,5440⟩,7448⟩,
  ⟨⟨213321,19075⟩,⟨218653,19497⟩,⟨109326,10393⟩,⟨109326,10393⟩,⟨54663,5562⟩,7616⟩,
  ⟨⟨218654,19497⟩,⟨224119,19947⟩,⟨112059,10622⟩,⟨112059,10622⟩,⟨56029,5685⟩,7786⟩,
  ⟨⟨224120,19947⟩,⟨229722,20411⟩,⟨114861,10863⟩,⟨114861,10863⟩,⟨57430,5823⟩,7955⟩,
  ⟨⟨229723,20411⟩,⟨235465,20865⟩,⟨117732,11108⟩,⟨117732,11108⟩,⟨58866,5949⟩,8139⟩,
  ⟨⟨235466,20865⟩,⟨241351,21332⟩,⟨120675,11355⟩,⟨120675,11355⟩,⟨60337,6088⟩,8314⟩,
  ⟨⟨241352,21332⟩,⟨247384,21823⟩,⟨123692,11623⟩,⟨123692,11623⟩,⟨61846,6219⟩,8521⟩,
  ⟨⟨247385,21823⟩,⟨253568,22321⟩,⟨126784,11888⟩,⟨126784,11888⟩,⟨63392,6353⟩,8723⟩,
  ⟨⟨253569,22321⟩,⟨259907,22830⟩,⟨129953,12156⟩,⟨129953,12156⟩,⟨64976,6492⟩,8925⟩,
  ⟨⟨259908,22830⟩,⟨266404,23345⟩,⟨133202,12432⟩,⟨133202,12432⟩,⟨66601,6641⟩,9126⟩,
  ⟨⟨266405,23345⟩,⟨273064,23893⟩,⟨136532,12718⟩,⟨136532,12718⟩,⟨68266,6794⟩,9337⟩,
  ⟨⟨273065,23893⟩,⟨279890,24425⟩,⟨139945,13004⟩,⟨139945,13004⟩,⟨69972,6933⟩,9560⟩,
  ⟨⟨279891,24425⟩,⟨286887,24986⟩,⟨143443,13294⟩,⟨143443,13294⟩,⟨71721,7101⟩,9762⟩,
  ⟨⟨286888,24986⟩,⟨294059,25538⟩,⟨147029,13593⟩,⟨147029,13593⟩,⟨73514,7257⟩,9984⟩,
  ⟨⟨294060,25538⟩,⟨301410,26114⟩,⟨150705,13907⟩,⟨150705,13907⟩,⟨75352,7424⟩,10213⟩,
  ⟨⟨301411,26114⟩,⟨308945,26717⟩,⟨154472,14229⟩,⟨154472,14229⟩,⟨77236,7585⟩,10460⟩,
  ⟨⟨308946,26717⟩,⟨316668,27328⟩,⟨158334,14545⟩,⟨158334,14545⟩,⟨79167,7759⟩,10690⟩,
  ⟨⟨316669,27328⟩,⟨324584,27967⟩,⟨162292,14872⟩,⟨162292,14872⟩,⟨81146,7942⟩,10925⟩,
  ⟨⟨324585,27967⟩,⟨332698,28616⟩,⟨166349,15199⟩,⟨166349,15199⟩,⟨83174,8119⟩,11168⟩,
  ⟨⟨332699,28617⟩,⟨341015,29266⟩,⟨170507,15543⟩,⟨170507,15543⟩,⟨85253,8302⟩,11421⟩,
  ⟨⟨341016,29266⟩,⟨349540,29940⟩,⟨174770,15899⟩,⟨174770,15899⟩,⟨87385,8483⟩,11693⟩,
  ⟨⟨349541,29940⟩,⟨358278,30622⟩,⟨179139,16260⟩,⟨179139,16260⟩,⟨89569,8674⟩,11960⟩,
  ⟨⟨358279,30623⟩,⟨367234,31324⟩,⟨183617,16636⟩,⟨183617,16636⟩,⟨91808,8870⟩,12240⟩,
  ⟨⟨367235,31324⟩,⟨376414,32017⟩,⟨188207,17015⟩,⟨188207,17015⟩,⟨94103,9078⟩,12510⟩,
  ⟨⟨376415,32017⟩,⟨385824,32747⟩,⟨192912,17406⟩,⟨192912,17406⟩,⟨96456,9288⟩,12796⟩,
  ⟨⟨385825,32747⟩,⟨395469,33514⟩,⟨197734,17798⟩,⟨197734,17798⟩,⟨98867,9488⟩,13097⟩,
  ⟨⟨395470,33514⟩,⟨405355,34251⟩,⟨202677,18198⟩,⟨202677,18198⟩,⟨101338,9704⟩,13387⟩,
  ⟨⟨405356,34251⟩,⟨415488,35035⟩,⟨207744,18615⟩,⟨207744,18615⟩,⟨103872,9920⟩,13700⟩,
  ⟨⟨415489,35036⟩,⟨425875,35844⟩,⟨212937,19042⟩,⟨212937,19042⟩,⟨106468,10150⟩,14012⟩,
  ⟨⟨425876,35844⟩,⟨436521,36684⟩,⟨218260,19464⟩,⟨218260,19464⟩,⟨109130,10375⟩,14329⟩,
  ⟨⟨436522,36684⟩,⟨447434,37514⟩,⟨223717,19918⟩,⟨223717,19918⟩,⟨111858,10608⟩,14669⟩,
  ⟨⟨447435,37514⟩,⟨458619,38357⟩,⟨229309,20375⟩,⟨229309,20375⟩,⟨114654,10842⟩,15012⟩,
  ⟨⟨458620,38357⟩,⟨470084,39229⟩,⟨235042,20837⟩,⟨235042,20837⟩,⟨117521,11089⟩,15352⟩,
  ⟨⟨470085,39229⟩,⟨481836,40148⟩,⟨240918,21296⟩,⟨240918,21296⟩,⟨120459,11338⟩,15693⟩,
  ⟨⟨481837,40149⟩,⟨493881,41060⟩,⟨246940,21793⟩,⟨246940,21793⟩,⟨123470,11602⟩,16056⟩,
  ⟨⟨493882,41060⟩,⟨506228,42006⟩,⟨253114,22288⟩,⟨253114,22288⟩,⟨126557,11869⟩,16419⟩,
  ⟨⟨506229,42006⟩,⟨518883,42976⟩,⟨259441,22792⟩,⟨259441,22792⟩,⟨129720,12139⟩,16792⟩,
  ⟨⟨518884,42976⟩,⟨531855,43962⟩,⟨265927,23305⟩,⟨265927,23305⟩,⟨132963,12411⟩,17174⟩,
  ⟨⟨531856,43962⟩,⟨545151,44961⟩,⟨272575,23856⟩,⟨272575,23856⟩,⟨136287,12689⟩,17590⟩,
  ⟨⟨545152,44961⟩,⟨558779,45978⟩,⟨279389,24384⟩,⟨279389,24384⟩,⟨139694,12981⟩,17971⟩,
  ⟨⟨558780,45978⟩,⟨572748,47039⟩,⟨286374,24940⟩,⟨286374,24940⟩,⟨143187,13276⟩,18383⟩,
  ⟨⟨572749,47040⟩,⟨587066,48130⟩,⟨293533,25500⟩,⟨293533,25500⟩,⟨146766,13570⟩,18805⟩,
  ⟨⟨587067,48130⟩,⟨601742,49225⟩,⟨300871,26071⟩,⟨300871,26071⟩,⟨150435,13888⟩,19215⟩,
  ⟨⟨601743,49225⟩,⟨616785,50372⟩,⟨308392,26674⟩,⟨308392,26674⟩,⟨154196,14206⟩,19664⟩,
  ⟨⟨616786,50372⟩,⟨632204,51503⟩,⟨316102,27282⟩,⟨316102,27282⟩,⟨158051,14526⟩,20113⟩,
  ⟨⟨632205,51503⟩,⟨648009,52675⟩,⟨324004,27919⟩,⟨324004,27919⟩,⟨162002,14852⟩,20592⟩,
  ⟨⟨648010,52675⟩,⟨664209,53885⟩,⟨332104,28573⟩,⟨332104,28573⟩,⟨166052,15178⟩,21092⟩,
  ⟨⟨664210,53885⟩,⟨680814,55125⟩,⟨340407,29215⟩,⟨340407,29215⟩,⟨170203,15513⟩,21577⟩,
  ⟨⟨680815,55125⟩,⟨697834,56397⟩,⟨348917,29889⟩,⟨348917,29889⟩,⟨174458,15872⟩,22073⟩,
  ⟨⟨697835,56397⟩,⟨715279,57693⟩,⟨357639,30571⟩,⟨357639,30571⟩,⟨178819,16231⟩,22581⟩,
  ⟨⟨715280,57693⟩,⟨733161,59017⟩,⟨366580,31269⟩,⟨366580,31269⟩,⟨183290,16601⟩,23099⟩,
  ⟨⟨733162,59017⟩,⟨751490,60350⟩,⟨375745,31971⟩,⟨375745,31971⟩,⟨187872,16990⟩,23602⟩,
  ⟨⟨751491,60350⟩,⟨770277,61756⟩,⟨385138,32693⟩,⟨385138,32693⟩,⟨192569,17374⟩,24141⟩,
  ⟨⟨770278,61756⟩,⟨789533,63174⟩,⟨394766,33457⟩,⟨394766,33457⟩,⟨197383,17772⟩,24709⟩,
  ⟨⟨789534,63174⟩,⟨809271,64626⟩,⟨404635,34202⟩,⟨404635,34202⟩,⟨202317,18171⟩,25263⟩,
  ⟨⟨809272,64626⟩,⟨829502,66124⟩,⟨414751,34979⟩,⟨414751,34979⟩,⟨207375,18579⟩,25846⟩,
  ⟨⟨829503,66124⟩,⟨850239,67637⟩,⟨425119,35788⟩,⟨425119,35788⟩,⟨212559,19013⟩,26437⟩,
  ⟨⟨850240,67637⟩,⟨871495,69199⟩,⟨435747,36628⟩,⟨435747,36628⟩,⟨217873,19435⟩,27078⟩,
  ⟨⟨871496,69199⟩,⟨893282,70797⟩,⟨446641,37460⟩,⟨446641,37460⟩,⟨223320,19888⟩,27685⟩,
  ⟨⟨893283,70797⟩,⟨915614,72411⟩,⟨457807,38303⟩,⟨457807,38303⟩,⟨228903,20340⟩,28307⟩,
  ⟨⟨915615,72411⟩,⟨938504,74086⟩,⟨469252,39167⟩,⟨469252,39167⟩,⟨234626,20799⟩,28951⟩,
  ⟨⟨938505,74086⟩,⟨961966,75770⟩,⟨480983,40081⟩,⟨480983,40081⟩,⟨240491,21261⟩,29644⟩,
  ⟨⟨961967,75770⟩,⟨986015,77495⟩,⟨493007,40988⟩,⟨493007,40988⟩,⟨246503,21750⟩,30308⟩,
  ⟨⟨986016,77495⟩,⟨1010665,79289⟩,⟨505332,41941⟩,⟨505332,41941⟩,⟨252666,22253⟩,31015⟩,
  ⟨⟨1010666,79289⟩,⟨1035931,81121⟩,⟨517965,42903⟩,⟨517965,42903⟩,⟨258982,22759⟩,31732⟩,
  ⟨⟨1035932,81121⟩,⟨1061829,82961⟩,⟨530914,43900⟩,⟨530914,43900⟩,⟨265457,23266⟩,32485⟩,
  ⟨⟨1061830,82961⟩,⟨1088374,84868⟩,⟨544187,44897⟩,⟨544187,44897⟩,⟨272093,23812⟩,33209⟩,
  ⟨⟨1088375,84868⟩,⟨1115583,86867⟩,⟨557791,45909⟩,⟨557791,45909⟩,⟨278895,24353⟩,33965⟩,
  ⟨⟨1115584,86867⟩,⟨1143472,88845⟩,⟨571736,46954⟩,⟨571736,46954⟩,⟨285868,24912⟩,34734⟩,
  ⟨⟨1143473,88846⟩,⟨1172058,90916⟩,⟨586029,48045⟩,⟨586029,48045⟩,⟨293014,25463⟩,35570⟩,
  ⟨⟨1172059,90916⟩,⟨1201359,93032⟩,⟨600679,49149⟩,⟨600679,49149⟩,⟨300339,26024⟩,36415⟩,
  ⟨⟨1201360,93032⟩,⟨1231393,95153⟩,⟨615696,50281⟩,⟨615696,50281⟩,⟨307848,26636⟩,37238⟩,
  ⟨⟨1231394,95153⟩,⟨1262177,97333⟩,⟨631088,51412⟩,⟨631088,51412⟩,⟨315544,27237⟩,38079⟩,
  ⟨⟨1262178,97333⟩,⟨1293731,99582⟩,⟨646865,52581⟩,⟨646865,52581⟩,⟨323432,27879⟩,38928⟩,
  ⟨⟨1293732,99582⟩,⟨1326074,101874⟩,⟨663037,53795⟩,⟨663037,53795⟩,⟨331518,28524⟩,39824⟩,
  ⟨⟨1326075,101874⟩,⟨1359225,104204⟩,⟨679612,55027⟩,⟨679612,55027⟩,⟨339806,29170⟩,40743⟩,
  ⟨⟨1359226,104204⟩,⟨1393205,106605⟩,⟨696602,56298⟩,⟨696602,56298⟩,⟨348301,29841⟩,41686⟩,
  ⟨⟨1393206,106605⟩,⟨1428035,109067⟩,⟨714017,57605⟩,⟨714017,57605⟩,⟨357008,30523⟩,42663⟩,
  ⟨⟨1428036,109067⟩,⟨1463735,111607⟩,⟨731867,58923⟩,⟨731867,58923⟩,⟨365933,31215⟩,43651⟩,
  ⟨⟨1463736,111607⟩,⟨1500328,114178⟩,⟨750164,60253⟩,⟨750164,60253⟩,⟨375082,31910⟩,44654⟩,
  ⟨⟨1500329,114178⟩,⟨1537836,116812⟩,⟨768918,61653⟩,⟨768918,61653⟩,⟨384459,32640⟩,45700⟩,
  ⟨⟨1537837,116812⟩,⟨1576281,119503⟩,⟨788140,63070⟩,⟨788140,63070⟩,⟨394070,33405⟩,46736⟩,
  ⟨⟨1576282,119503⟩,⟨1615688,122237⟩,⟨807844,64525⟩,⟨807844,64525⟩,⟨403922,34145⟩,47842⟩,
  ⟨⟨1615689,122237⟩,⟨1656080,125073⟩,⟨828040,66028⟩,⟨828040,66028⟩,⟨414020,34914⟩,48981⟩,
  ⟨⟨1656081,125073⟩,⟨1697482,127955⟩,⟨848741,67525⟩,⟨848741,67525⟩,⟨424370,35731⟩,50073⟩,
  ⟨⟨1697483,127955⟩,⟨1739919,130897⟩,⟨869959,69093⟩,⟨869959,69093⟩,⟨434979,36564⟩,51228⟩,
  ⟨⟨1739920,130897⟩,⟨1783417,133915⟩,⟨891708,70679⟩,⟨891708,70679⟩,⟨445854,37406⟩,52403⟩,
  ⟨⟨1783418,133915⟩,⟨1828002,137024⟩,⟨914001,72294⟩,⟨914001,72294⟩,⟨457000,38238⟩,53630⟩,
  ⟨⟨1828003,137025⟩,⟨1873702,140211⟩,⟨936851,73966⟩,⟨936851,73966⟩,⟨468425,39100⟩,54896⟩,
  ⟨⟨1873703,140211⟩,⟨1920544,143452⟩,⟨960272,75638⟩,⟨960272,75638⟩,⟨480136,40020⟩,56111⟩,
  ⟨⟨1920545,143452⟩,⟨1968557,146768⟩,⟨984278,77365⟩,⟨984278,77365⟩,⟨492139,40933⟩,57398⟩,
  ⟨⟨1968558,146768⟩,⟨2017770,150177⟩,⟨1008885,79166⟩,⟨1008885,79166⟩,⟨504442,41867⟩,58752⟩,
  ⟨⟨2017771,150177⟩,⟨2068214,153640⟩,⟨1034107,80989⟩,⟨1034107,80989⟩,⟨517053,42826⟩,60111⟩,
  ⟨⟨2068215,153640⟩,⟨2119919,157182⟩,⟨1059959,82832⟩,⟨1059959,82832⟩,⟨529979,43822⟩,61464⟩,
  ⟨⟨2119920,157182⟩,⟨2172917,160839⟩,⟨1086458,84738⟩,⟨1086458,84738⟩,⟨543229,44818⟩,62897⟩,
  ⟨⟨2172918,160839⟩,⟨2227239,164518⟩,⟨1113619,86723⟩,⟨1113619,86723⟩,⟨556809,45834⟩,64391⟩,
  ⟨⟨2227240,164518⟩,⟨2282920,168351⟩,⟨1141460,88710⟩,⟨1141460,88710⟩,⟨570730,46883⟩,65877⟩,
  ⟨⟨2282921,168351⟩,⟨2339993,172206⟩,⟨1169996,90764⟩,⟨1169996,90764⟩,⟨584998,47962⟩,67402⟩,
  ⟨⟨2339994,172206⟩,⟨2398492,176198⟩,⟨1199246,92878⟩,⟨1199246,92878⟩,⟨599623,49070⟩,68979⟩,
  ⟨⟨2398493,176199⟩,⟨2458454,180259⟩,⟨1229227,94997⟩,⟨1229227,94997⟩,⟨614613,50199⟩,70549⟩,
  ⟨⟨2458455,180259⟩,⟨2519915,184415⟩,⟨1259957,97180⟩,⟨1259957,97180⟩,⟨629978,51339⟩,72186⟩,
  ⟨⟨2519916,184415⟩,⟨2582912,188720⟩,⟨1291456,99431⟩,⟨1291456,99431⟩,⟨645728,52502⟩,73889⟩,
  ⟨⟨2582913,188720⟩,⟨2647484,193085⟩,⟨1323742,101718⟩,⟨1323742,101718⟩,⟨661871,53703⟩,75598⟩,
  ⟨⟨2647485,193085⟩,⟨2713671,197573⟩,⟨1356835,104045⟩,⟨1356835,104045⟩,⟨678417,54929⟩,77340⟩,
  ⟨⟨2713672,197573⟩,⟨2781512,202119⟩,⟨1390756,106439⟩,⟨1390756,106439⟩,⟨695378,56212⟩,79101⟩,
  ⟨⟨2781513,202119⟩,⟨2851049,206858⟩,⟨1425524,108880⟩,⟨1425524,108880⟩,⟨712762,57513⟩,80918⟩,
  ⟨⟨2851050,206858⟩,⟨2922325,211611⟩,⟨1461162,111414⟩,⟨1461162,111414⟩,⟨730581,58823⟩,82821⟩,
  ⟨⟨2922326,211611⟩,⟨2995383,216494⟩,⟨1497691,114009⟩,⟨1497691,114009⟩,⟨748845,60154⟩,84782⟩,
  ⟨⟨2995384,216494⟩,⟨3070267,221476⟩,⟨1535133,116617⟩,⟨1535133,116617⟩,⟨767566,61553⟩,86703⟩,
  ⟨⟨3070268,221476⟩,⟨3147023,226633⟩,⟨1573511,119308⟩,⟨1573511,119308⟩,⟨786755,62967⟩,88717⟩,
  ⟨⟨3147024,226633⟩,⟨3225698,231952⟩,⟨1612849,122046⟩,⟨1612849,122046⟩,⟨806424,64432⟩,90750⟩,
  ⟨⟨3225699,231952⟩,⟨3306340,237316⟩,⟨1653170,124859⟩,⟨1653170,124859⟩,⟨826585,65920⟩,92841⟩,
  ⟨⟨3306341,237317⟩,⟨3388998,242812⟩,⟨1694499,127747⟩,⟨1694499,127747⟩,⟨847249,67420⟩,95014⟩,
  ⟨⟨3388999,242813⟩,⟨3473722,248451⟩,⟨1736861,130677⟩,⟨1736861,130677⟩,⟨868430,68976⟩,97194⟩,
  ⟨⟨3473723,248451⟩,⟨3560565,254118⟩,⟨1780282,133694⟩,⟨1780282,133694⟩,⟨890141,70566⟩,99430⟩,
  ⟨⟨3560566,254118⟩,⟨3649579,260041⟩,⟨1824789,136794⟩,⟨1824789,136794⟩,⟨912394,72194⟩,101748⟩,
  ⟨⟨3649580,260041⟩,⟨3740818,266114⟩,⟨1870409,139983⟩,⟨1870409,139983⟩,⟨935204,73853⟩,104146⟩,
  ⟨⟨3740819,266114⟩,⟨3834338,272275⟩,⟨1917169,143226⟩,⟨1917169,143226⟩,⟨958584,75519⟩,106603⟩,
  ⟨⟨3834339,272275⟩,⟨3930196,278601⟩,⟨1965098,146535⟩,⟨1965098,146535⟩,⟨982549,77244⟩,109091⟩,
  ⟨⟨3930197,278602⟩,⟨4028450,285031⟩,⟨2014225,149930⟩,⟨2014225,149930⟩,⟨1007112,79028⟩,111620⟩,
  ⟨⟨4028451,285031⟩,⟨4129161,291666⟩,⟨2064580,153399⟩,⟨2064580,153399⟩,⟨1032290,80850⟩,114215⟩,
  ⟨⟨4129162,291666⟩,⟨4194303,295947⟩,⟨2097151,155611⟩,⟨2097151,155611⟩,⟨1048575,82025⟩,115864⟩]
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 8192 in
private def starts : List PiSpan := [⟨1048576,⟨1056767,82604⟩⟩,⟨1056768,⟨1064959,83184⟩⟩,⟨1064960,⟨1073151,83772⟩⟩,⟨1073152,⟨1081343,84379⟩⟩,⟨1081344,⟨1089535,84953⟩⟩,⟨1089536,⟨1097727,85557⟩⟩,⟨1097728,⟨1105919,86152⟩⟩,⟨1105920,⟨1114111,86756⟩⟩,⟨1114112,⟨1122303,87337⟩⟩,⟨1122304,⟨1130495,87917⟩⟩,⟨1130496,⟨1138687,88507⟩⟩,⟨1138688,⟨1146879,89082⟩⟩,⟨1146880,⟨1155071,89667⟩⟩,⟨1155072,⟨1163263,90288⟩⟩,⟨1163264,⟨1171455,90871⟩⟩,⟨1171456,⟨1179647,91465⟩⟩,⟨1179648,⟨1187839,92066⟩⟩,⟨1187840,⟨1196031,92654⟩⟩,⟨1196032,⟨1204223,93230⟩⟩,⟨1204224,⟨1212415,93794⟩⟩,⟨1212416,⟨1220607,94388⟩⟩,⟨1220608,⟨1228799,94964⟩⟩,⟨1228800,⟨1236991,95521⟩⟩,⟨1236992,⟨1245183,96113⟩⟩,⟨1245184,⟨1253375,96693⟩⟩,⟨1253376,⟨1261567,97291⟩⟩,⟨1261568,⟨1269759,97887⟩⟩,⟨1269760,⟨1277951,98460⟩⟩,⟨1277952,⟨1286143,99045⟩⟩,⟨1286144,⟨1294335,99627⟩⟩,⟨1294336,⟨1302527,100205⟩⟩,⟨1302528,⟨1310719,100786⟩⟩,⟨1310720,⟨1318911,101361⟩⟩,⟨1318912,⟨1327103,101953⟩⟩,⟨1327104,⟨1335295,102512⟩⟩,⟨1335296,⟨1343487,103109⟩⟩,⟨1343488,⟨1351679,103670⟩⟩,⟨1351680,⟨1359871,104248⟩⟩,⟨1359872,⟨1368063,104826⟩⟩,⟨1368064,⟨1376255,105407⟩⟩,⟨1376256,⟨1384447,105991⟩⟩,⟨1384448,⟨1392639,106565⟩⟩,⟨1392640,⟨1400831,107179⟩⟩,⟨1400832,⟨1409023,107738⟩⟩,⟨1409024,⟨1417215,108293⟩⟩,⟨1417216,⟨1425407,108870⟩⟩,⟨1425408,⟨1433599,109464⟩⟩,⟨1433600,⟨1441791,110056⟩⟩,⟨1441792,⟨1449983,110630⟩⟩,⟨1449984,⟨1458175,111213⟩⟩,⟨1458176,⟨1466367,111800⟩⟩,⟨1466368,⟨1474559,112363⟩⟩,⟨1474560,⟨1482751,112944⟩⟩,⟨1482752,⟨1490943,113528⟩⟩,⟨1490944,⟨1499135,114100⟩⟩,⟨1499136,⟨1507327,114700⟩⟩,⟨1507328,⟨1515519,115273⟩⟩,⟨1515520,⟨1523711,115842⟩⟩,⟨1523712,⟨1531903,116400⟩⟩,⟨1531904,⟨1540095,116973⟩⟩,⟨1540096,⟨1548287,117542⟩⟩,⟨1548288,⟨1556479,118120⟩⟩,⟨1556480,⟨1564671,118688⟩⟩,⟨1564672,⟨1572863,119268⟩⟩,⟨1572864,⟨1581055,119833⟩⟩,⟨1581056,⟨1589247,120390⟩⟩,⟨1589248,⟨1597439,120955⟩⟩,⟨1597440,⟨1605631,121550⟩⟩,⟨1605632,⟨1613823,122106⟩⟩,⟨1613824,⟨1622015,122682⟩⟩,⟨1622016,⟨1630207,123265⟩⟩,⟨1630208,⟨1638399,123841⟩⟩,⟨1638400,⟨1646591,124403⟩⟩,⟨1646592,⟨1654783,124972⟩⟩,⟨1654784,⟨1662975,125545⟩⟩,⟨1662976,⟨1671167,126129⟩⟩,⟨1671168,⟨1679359,126711⟩⟩,⟨1679360,⟨1687551,127265⟩⟩,⟨1687552,⟨1695743,127829⟩⟩,⟨1695744,⟨1703935,128413⟩⟩,⟨1703936,⟨1712127,128981⟩⟩,⟨1712128,⟨1720319,129549⟩⟩,⟨1720320,⟨1728511,130109⟩⟩,⟨1728512,⟨1736703,130666⟩⟩,⟨1736704,⟨1744895,131235⟩⟩,⟨1744896,⟨1753087,131836⟩⟩,⟨1753088,⟨1761279,132369⟩⟩,⟨1761280,⟨1769471,132937⟩⟩,⟨1769472,⟨1777663,133500⟩⟩,⟨1777664,⟨1785855,134085⟩⟩,⟨1785856,⟨1794047,134650⟩⟩,⟨1794048,⟨1802239,135227⟩⟩,⟨1802240,⟨1810431,135805⟩⟩,⟨1810432,⟨1818623,136361⟩⟩,⟨1818624,⟨1826815,136942⟩⟩,⟨1826816,⟨1835007,137524⟩⟩,⟨1835008,⟨1843199,138069⟩⟩,⟨1843200,⟨1851391,138630⟩⟩,⟨1851392,⟨1859583,139223⟩⟩,⟨1859584,⟨1867775,139802⟩⟩,⟨1867776,⟨1875967,140360⟩⟩,⟨1875968,⟨1884159,140930⟩⟩,⟨1884160,⟨1892351,141504⟩⟩,⟨1892352,⟨1900543,142071⟩⟩,⟨1900544,⟨1908735,142626⟩⟩,⟨1908736,⟨1916927,143210⟩⟩,⟨1916928,⟨1925119,143764⟩⟩,⟨1925120,⟨1933311,144348⟩⟩,⟨1933312,⟨1941503,144917⟩⟩,⟨1941504,⟨1949695,145481⟩⟩,⟨1949696,⟨1957887,146045⟩⟩,⟨1957888,⟨1966079,146605⟩⟩,⟨1966080,⟨1974271,147139⟩⟩,⟨1974272,⟨1982463,147705⟩⟩,⟨1982464,⟨1990655,148272⟩⟩,⟨1990656,⟨1998847,148858⟩⟩,⟨1998848,⟨2007039,149417⟩⟩,⟨2007040,⟨2015231,150005⟩⟩,⟨2015232,⟨2023423,150571⟩⟩,⟨2023424,⟨2031615,151128⟩⟩,⟨2031616,⟨2039807,151693⟩⟩,⟨2039808,⟨2047999,152252⟩⟩,⟨2048000,⟨2056191,152798⟩⟩,⟨2056192,⟨2064383,153384⟩⟩,⟨2064384,⟨2072575,153947⟩⟩,⟨2072576,⟨2080767,154499⟩⟩,⟨2080768,⟨2088959,155064⟩⟩,⟨2088960,⟨2097151,155611⟩⟩]
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 8192 in
private theorem small_table : validCover tab 0 0 spans := by decide +kernel
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 8192 in
private theorem pi_table : validPi tab 1048576 starts := by decide +kernel
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 8192 in
theorem finite_windows (tail : ∀ y : ℕ, 4194304 ≤ y → 127466 ≤ halfCount y) (x : ℕ)
    (hx : x < 4194304) : ∃ z : ℕ, x/2 ≤ z ∧ ∀ y : ℕ, x ≤ y →
       halfCount z + x.primeCounting/7 ≤ halfCount y :=
  (cover_sound table_sound tail small_table).2 x (Nat.zero_le _) hx
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 8192 in
theorem pi_base {x : ℕ} (hl : 1048576 ≤ x) (hu : x < 2097152) :
    x.primeCounting*(21*694) ≤ 1180*x := piBase_sound table_sound pi_table hl hu
end NoeDyadic.FiniteCheck

open Finset Real ArithmeticFunction
namespace NoeDyadic
noncomputable section
namespace Lower

theorem mass_lower (loglo : (6931471803/10000000000:ℝ) ≤ Real.log 2)
    (loghi : Real.log 2 ≤ (6931471808/10000000000:ℝ))
    (cert : ∀ r, kernel ws r ≤ wanted (100000000) r + budget gs r)
    {X : ℕ} (hX : 1048576 ≤ X)
    (gates : ∀ i : ℕ, 0 < i → (∑ d ∈ Ioc 0 (X/i), vonMangoldt d) ≤ (7/5)*((X:ℝ)/i)) :
    (464/1000:ℝ)*X+(21/5)*√(X:ℝ) ≤ mass X := by
  have hw (v : Term) (hv : v∈ws) : WellScaled v := by
    unfold WellScaled
    exact of_decide_eq_true (List.all_eq_true.mp weight_spec v hv)
  have hg (g : Gate) (hv : g∈gs) : 0 < g.1 := (of_decide_eq_true (List.all_eq_true.mp gate_spec g hv)).1
  have lo := form_lower ws hw hX
  rw [density_zero,score_eq,Int.cast_zero,zero_mul,zero_add] at lo
  have hi := form_upper gates ws gs (100000000) hg cert
  have hnn : (0:ℝ) ≤ X := Nat.cast_nonneg _
  have logval : (48355129:ℝ) ≤ ((142871973380:ℝ)/2048)*Real.log 2 := by linarith only [loglo]
  have mant := mul_le_mul_of_nonneg_left logval hnn
  have absw : (((ws.map fun v => |v.weight|).sum:ℤ):ℝ) ≤ 15003323517 := by exact_mod_cast weight_sum
  have err := mul_le_mul_of_nonneg_right absw (show 0≤16*((X:ℝ)/1048576) by positivity)
  have gasto : (7/5:ℝ)*(cost gs:ℝ) ≤ 1255710 := by
    simpa only [Rat.cast_mul,Rat.cast_div,Rat.cast_ofNat] using ((Rat.cast_le (K:=ℝ)).2 (show (7/5:ℚ)*cost gs ≤ 1255710 from cost_bound))
  have spent := mul_le_mul_of_nonneg_left gasto hnn
  have hs : (1024:ℝ) ≤ √(X:ℝ) := (Real.le_sqrt (by norm_num) hnn).2 (by norm_num; exact_mod_cast hX)
  have sq := Real.sq_sqrt hnn
  have root := mul_le_mul_of_nonneg_right hs (Real.sqrt_nonneg (X:ℝ))
  norm_num only [Int.cast_ofNat,Int.cast_neg] at lo hi
  nlinarith only [lo,hi,mant,err,spent,root,sq,hnn]
end Lower
namespace Upper

theorem mass_upper (loglo : (6931471803/10000000000:ℝ) ≤ Real.log 2)
    (loghi : Real.log 2 ≤ (6931471808/10000000000:ℝ))
    (cert : ∀ r, kernel ws r ≤ wanted (-100000000) r + budget gs r)
    {X : ℕ} (hX : 1048576 ≤ X)
    (gates : ∀ i : ℕ, 0 < i → (∑ d ∈ Ioc 0 (X/i), vonMangoldt d) ≤ (7/5)*((X:ℝ)/i)) :
    mass X ≤ (533/1000:ℝ)*X := by
  have hw (v : Term) (hv : v∈ws) : WellScaled v := by
    unfold WellScaled
    exact of_decide_eq_true (List.all_eq_true.mp weight_spec v hv)
  have hg (g : Gate) (hv : g∈gs) : 0 < g.1 := (of_decide_eq_true (List.all_eq_true.mp gate_spec g hv)).1
  have lo := form_lower ws hw hX
  rw [density_zero,score_eq,Int.cast_zero,zero_mul,zero_add] at lo
  have hi := form_upper gates ws gs (-100000000) hg cert
  have hnn : (0:ℝ) ≤ X := Nat.cast_nonneg _
  have logval : (-51732353:ℝ) ≤ ((-152850448731:ℝ)/2048)*Real.log 2 := by linarith only [loghi]
  have mant := mul_le_mul_of_nonneg_left logval hnn
  have absw : (((ws.map fun v => |v.weight|).sum:ℤ):ℝ) ≤ 15787277038 := by exact_mod_cast weight_sum
  have err := mul_le_mul_of_nonneg_right absw (show 0≤16*((X:ℝ)/1048576) by positivity)
  have gasto : (7/5:ℝ)*(cost gs:ℝ) ≤ 1229428 := by
    simpa only [Rat.cast_mul,Rat.cast_div,Rat.cast_ofNat] using ((Rat.cast_le (K:=ℝ)).2 (show (7/5:ℚ)*cost gs ≤ 1229428 from cost_bound))
  have spent := mul_le_mul_of_nonneg_left gasto hnn
  norm_num only [Int.cast_ofNat,Int.cast_neg,Int.cast_negSucc] at lo hi
  linarith only [lo,hi,mant,err,spent,hnn]
end Upper
end
end NoeDyadic

open Finset Nat Real ArithmeticFunction OMA.S_oeis_a192820
open scoped Chebyshev
namespace NoeDyadic
noncomputable section

theorem gate_estimate (x i : ℕ) (_hi : 0 < i) :
    (∑ d ∈ Ioc 0 (x/i), vonMangoldt d) ≤ (7/5)*((x:ℝ)/i) := by
  have he : (∑ d ∈ Ioc 0 (x/i), vonMangoldt d) = ψ ((x:ℝ)/i) := by
    rw [Chebyshev.psi,Nat.floor_div_natCast,Nat.floor_natCast]
  rw [he]; exact DyadicAP.psi_sharp (by positivity)

abbrev LowerCertificate := ∀ r, kernel Lower.ws r ≤ wanted 100000000 r + budget Lower.gs r
abbrev UpperCertificate := ∀ r, kernel Upper.ws r ≤ wanted (-100000000) r + budget Upper.gs r

theorem count_estimates (lc : LowerCertificate) (uc : UpperCertificate) : LowCount ∧ HighCount ∧ HighHalf := by
  have ll : (6931471803/10000000000:ℝ) ≤ Real.log 2 := by linarith only [Real.log_two_gt_d9]
  have uu : Real.log 2 ≤ (6931471808/10000000000:ℝ) := by linarith only [Real.log_two_lt_d9]
  constructor
  · intro y hy
    have low := Lower.mass_lower ll uu lc hy (gate_estimate y)
    have h := mass_logs (x:=y) (by omega)
    have eq : nonprimeMass y = ψ (y:ℝ)-θ (y:ℝ) := by
      rw [Chebyshev.psi_sub_theta_eq_sum_not_prime,Nat.floor_natCast]; rfl
    rw [eq] at h
    have np := DyadicAP.psi_powers (x:=(y:ℝ)) (by exact_mod_cast (show 1≤ y by omega))
    linarith only [low,h,np]
  constructor
  · intro y hy
    apply le_trans (logs_mass y (u:=(y:ℝ)/2) (by positivity) (fun _ hp => log_on_window hp))
    exact Upper.mass_upper ll uu uc hy (gate_estimate y)
  · intro x hx
    have hpos : (0:ℝ) < x := by exact_mod_cast (show 0 < x by omega)
    have h := logs_mass (x/2) (u:=(x:ℝ)/4) (by positivity) (fun _ hp => log_on_half hp)
    have upper := Upper.mass_upper ll uu uc (X:=x/2) (by omega) (gate_estimate (x/2))
    have hh : (2:ℝ)*(↑(x/2:ℕ):ℝ) ≤ x := by exact_mod_cast (show 2*(x/2) ≤ x by omega)
    linarith

theorem from_certificates (lc : LowerCertificate) (uc : UpperCertificate) (base : PiBase)
    (small : (∀ y : ℕ, 4194304 ≤ y → 127466 ≤ halfCount y) → ∀ x : ℕ, x < 4194304 →
      ∃ z, x/2 ≤ z ∧ ∀ y : ℕ, x ≤ y → halfCount z + x.primeCounting/7 ≤ halfCount y) :
    ∀ n : ℕ, 1 ≤ n → ∃ m : ℕ, IsLeast (Thresholds n) m ∧ Nat.primeCounting m ≤ 7*n := by
  obtain ⟨low,high,half⟩ := count_estimates lc uc
  have ll : (69/100:ℝ) ≤ Real.log 2 := by linarith only [Real.log_two_gt_d9]
  have uu : Real.log 2 ≤ (694/1000:ℝ) := by linarith only [Real.log_two_lt_d9]
  have all : WindowCondition := by
    intro x; by_cases h : x < 4194304
    · exact small (fun _ hx => tail_supply low ll uu hx) x h
    · exact large_windows low half (pi_upper base high ll uu) ll (by omega)
  exact fun n _ => from_windows all n
end
end NoeDyadic

theorem OMA.solution : type_of% @OMA.S_oeis_a192820.main :=
  NoeDyadic.from_certificates NoeDyadic.Lower.pointwise NoeDyadic.Upper.pointwise
    (fun _ hl hu => NoeDyadic.FiniteCheck.pi_base hl hu)
    NoeDyadic.FiniteCheck.finite_windows
