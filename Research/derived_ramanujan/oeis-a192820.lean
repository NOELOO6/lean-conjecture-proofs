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
import Mathlib.Data.Nat.Bitwise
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

open Nat
namespace NoeDyadic.FiniteCheck
namespace Sieve

/- The mask has a set bit at the first 2^h nonnegative multiples of p. -/
def pattern (p : ℕ) : ℕ → ℕ
  | 0 => 1
  | h+1 => let a := pattern p h; a ||| (a <<< (p*2^h))

theorem pattern_spec {p : ℕ} (hp : 0 < p) (h i : ℕ) :
    (pattern p h).testBit i ↔ p ∣ i ∧ i < p*2^h := by
  induction h generalizing i with
  | zero =>
    simp only [pattern, pow_zero, mul_one]
    rw [show (1:ℕ).testBit i = decide (i=0) by cases i <;> simp [Nat.testBit_succ]]
    simp only [decide_eq_true_eq]
    constructor
    · rintro rfl; exact ⟨dvd_zero _,hp⟩
    · rintro ⟨hd,hs⟩
      by_contra hn
      exact hs.not_ge (Nat.le_of_dvd (by omega) hd)
  | succ h ih =>
    let t := p*2^h
    have dt : p ∣ t := dvd_mul_right _ _
    have ht : p*2^(h+1) = t+t := by simp [t,pow_succ]; ring
    simp only [pattern,Nat.testBit_or,Nat.testBit_shiftLeft,Bool.or_eq_true,
      Bool.and_eq_true,decide_eq_true_eq,ih,ht]
    change (p ∣ i ∧ i < t) ∨ (t ≤ i ∧ p ∣ i-t ∧ i-t < t) ↔ _
    by_cases small : i < t
    · constructor
      · rintro (a|a)
        · exact ⟨a.1,by omega⟩
        · omega
      · rintro ⟨hd,_⟩; exact Or.inl ⟨hd,small⟩
    · have le : t ≤ i := by omega
      have eq : i = (i-t)+t := by omega
      constructor
      · rintro (a|a)
        · omega
        · refine ⟨?_,by omega⟩; rw [eq]; exact dvd_add a.2.1 dt
      · rintro ⟨hd,hh⟩
        exact Or.inr ⟨le,Nat.dvd_sub hd dt,by omega⟩

abbrev Row := ℕ × ℕ
def marks (base : ℕ) : List Row → ℕ
  | [] => 0
  | (p,h)::xs => (pattern p h >>> (base%p)) ||| marks base xs

theorem marks_spec (xs : List Row) (valid : ∀ r ∈ xs, 0 < r.1 ∧ 2048+r.1 ≤ r.1*2^r.2)
    (base i : ℕ) (hi : i < 2048) : (marks base xs).testBit i ↔ ∃ r ∈ xs, r.1 ∣ base+i := by
  induction xs with
  | nil => simp [marks]
  | cons r rs ih =>
    obtain ⟨p,h⟩ := r
    obtain ⟨hp,cap⟩ := valid (p,h) (by simp)
    change 0 < p at hp
    change 2048+p ≤ p*2^h at cap
    have bound := Nat.mod_lt base hp
    have equiv : p ∣ base%p+i ↔ p ∣ base+i := by
      rw [Nat.dvd_iff_mod_eq_zero,Nat.dvd_iff_mod_eq_zero,Nat.mod_add_mod]
    simp only [marks,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftRight,
      pattern_spec hp,ih (fun r hr => valid r (by simp [hr]))]
    have fits : base%p+i < p*2^h := by omega
    simp [fits,equiv]

def countBits (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => countBits x k + (x.testBit k).toNat

theorem countBits_add (x a b : ℕ) :
    countBits x (a+b) = countBits x a + countBits (x >>> a) b := by
  induction b with
  | zero => simp [countBits]
  | succ b ih =>
    rw [Nat.add_succ,countBits,countBits,ih,Nat.testBit_shiftRight,Nat.add_assoc]

theorem lowByte (x : ℕ) : countBits (x%256) 8 = countBits x 8 := by
  have aux (k : ℕ) (hk : k≤8) : countBits (x%2^8) k = countBits x k := by
    induction k with
    | zero => rfl
    | succ k ih => rw [countBits,countBits,ih (by omega),Nat.testBit_mod_two_pow]; simp [show k<8 by omega]
  exact aux 8 le_rfl


end Sieve
end NoeDyadic.FiniteCheck

open Nat
namespace NoeDyadic.FiniteCheck
namespace Sieve
private def lookup (x : ℕ) := (95125173855764218123276304889944061997689682402263585766959741291920687686033329201817409157123347502415384089435969498586180241031507595463600295898153685276653211633572815512294064538494957912327413386667662218713394765509704508661031522276467630197481635010039778342554499416459730172574551513689147646224 >>> (4*x)) % 16
private def byteOK (x : ℕ) := decide (lookup x = countBits x 8)
private theorem bytes_verified : rows byteOK 0 256 := by decide +kernel
def octets (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => lookup ((x >>> (8*k))%256) + octets x k

theorem octets_spec (x k : ℕ) : octets x k = countBits x (8*k) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    let y := x >>> (8*k)
    have h := rows_sound bytes_verified (Nat.zero_le (y%256)) (Nat.mod_lt y (by decide : 0<256))
    have q : lookup (y%256) = countBits y 8 := (of_decide_eq_true h).trans (lowByte y)
    rw [octets,ih,Nat.mul_succ,countBits_add, Nat.add_comm]
    exact congrArg (countBits x (8*k) + ·) q

def ones (x len : ℕ) := octets x (len/8) + countBits (x >>> (8*(len/8))) (len%8)
theorem ones_spec (x len : ℕ) : ones x len = countBits x len := by
  rw [ones,octets_spec,← countBits_add]; congr 1; omega


end Sieve
end NoeDyadic.FiniteCheck

open Nat
namespace NoeDyadic.FiniteCheck
namespace Sieve
private def smallTrial (n : ℕ) := (List.range 44).all (fun i => decide (n = i+2 ∨ n%(i+2) ≠ 0))

private theorem trial_prime {n : ℕ} (h : smallTrial n) (lo : 2≤ n) (hi : n≤2048) : n.Prime := by
  by_contra hn
  have sq := Nat.minFac_sq_le_self (by omega : 0 < n) hn
  have hp := Nat.minFac_prime (by omega : n≠1)
  have bd : n.minFac ≤ 45 := by by_contra! hh; nlinarith only [sq,hi,sq_nonneg (n.minFac-46:ℤ),hh]
  have two := hp.two_le
  have k := of_decide_eq_true (List.all_eq_true.mp h (n.minFac-2) (List.mem_range.mpr (by omega)))
  have add : n.minFac-2+2 = n.minFac := by omega
  change n = n.minFac-2+2 ∨ n%(n.minFac-2+2) ≠ 0 at k
  rw [add] at k
  rcases k with eq|no
  · exact hn (eq ▸ hp)
  · exact no (Nat.dvd_iff_mod_eq_zero.mp (Nat.minFac_dvd n))

private def goodRow (r : Row) := decide (2≤ r.1 ∧ r.1 ≤ 2048 ∧ 2048+r.1 ≤ r.1*2^r.2) && smallTrial r.1
private def group0 : List Row := [(2,11),(3,10),(5,9),(7,9),(11,8),(13,8),(17,7),(19,7),(23,7),(29,7),(31,7),(37,6)]
private theorem groupOK0 : group0.all goodRow := by decide +kernel
private def group1 : List Row := [(41,6),(43,6),(47,6),(53,6),(59,6),(61,6),(67,5),(71,5),(73,5),(79,5),(83,5),(89,5)]
private theorem groupOK1 : group1.all goodRow := by decide +kernel
private def group2 : List Row := [(97,5),(101,5),(103,5),(107,5),(109,5),(113,5),(127,5),(131,5),(137,4),(139,4),(149,4),(151,4)]
private theorem groupOK2 : group2.all goodRow := by decide +kernel
private def group3 : List Row := [(157,4),(163,4),(167,4),(173,4),(179,4),(181,4),(191,4),(193,4),(197,4),(199,4),(211,4),(223,4)]
private theorem groupOK3 : group3.all goodRow := by decide +kernel
private def group4 : List Row := [(227,4),(229,4),(233,4),(239,4),(241,4),(251,4),(257,4),(263,4),(269,4),(271,4),(277,4),(281,4)]
private theorem groupOK4 : group4.all goodRow := by decide +kernel
private def group5 : List Row := [(283,4),(293,3),(307,3),(311,3),(313,3),(317,3),(331,3),(337,3),(347,3),(349,3),(353,3),(359,3)]
private theorem groupOK5 : group5.all goodRow := by decide +kernel
private def group6 : List Row := [(367,3),(373,3),(379,3),(383,3),(389,3),(397,3),(401,3),(409,3),(419,3),(421,3),(431,3),(433,3)]
private theorem groupOK6 : group6.all goodRow := by decide +kernel
private def group7 : List Row := [(439,3),(443,3),(449,3),(457,3),(461,3),(463,3),(467,3),(479,3),(487,3),(491,3),(499,3),(503,3)]
private theorem groupOK7 : group7.all goodRow := by decide +kernel
private def group8 : List Row := [(509,3),(521,3),(523,3),(541,3),(547,3),(557,3),(563,3),(569,3),(571,3),(577,3),(587,3),(593,3)]
private theorem groupOK8 : group8.all goodRow := by decide +kernel
private def group9 : List Row := [(599,3),(601,3),(607,3),(613,3),(617,3),(619,3),(631,3),(641,3),(643,3),(647,3),(653,3),(659,3)]
private theorem groupOK9 : group9.all goodRow := by decide +kernel
private def group10 : List Row := [(661,3),(673,3),(677,3),(683,2),(691,2),(701,2),(709,2),(719,2),(727,2),(733,2),(739,2),(743,2)]
private theorem groupOK10 : group10.all goodRow := by decide +kernel
private def group11 : List Row := [(751,2),(757,2),(761,2),(769,2),(773,2),(787,2),(797,2),(809,2),(811,2),(821,2),(823,2),(827,2)]
private theorem groupOK11 : group11.all goodRow := by decide +kernel
private def group12 : List Row := [(829,2),(839,2),(853,2),(857,2),(859,2),(863,2),(877,2),(881,2),(883,2),(887,2),(907,2),(911,2)]
private theorem groupOK12 : group12.all goodRow := by decide +kernel
private def group13 : List Row := [(919,2),(929,2),(937,2),(941,2),(947,2),(953,2),(967,2),(971,2),(977,2),(983,2),(991,2),(997,2)]
private theorem groupOK13 : group13.all goodRow := by decide +kernel
private def group14 : List Row := [(1009,2),(1013,2),(1019,2),(1021,2),(1031,2),(1033,2),(1039,2),(1049,2),(1051,2),(1061,2),(1063,2),(1069,2)]
private theorem groupOK14 : group14.all goodRow := by decide +kernel
private def group15 : List Row := [(1087,2),(1091,2),(1093,2),(1097,2),(1103,2),(1109,2),(1117,2),(1123,2),(1129,2),(1151,2),(1153,2),(1163,2)]
private theorem groupOK15 : group15.all goodRow := by decide +kernel
private def group16 : List Row := [(1171,2),(1181,2),(1187,2),(1193,2),(1201,2),(1213,2),(1217,2),(1223,2),(1229,2),(1231,2),(1237,2),(1249,2)]
private theorem groupOK16 : group16.all goodRow := by decide +kernel
private def group17 : List Row := [(1259,2),(1277,2),(1279,2),(1283,2),(1289,2),(1291,2),(1297,2),(1301,2),(1303,2),(1307,2),(1319,2),(1321,2)]
private theorem groupOK17 : group17.all goodRow := by decide +kernel
private def group18 : List Row := [(1327,2),(1361,2),(1367,2),(1373,2),(1381,2),(1399,2),(1409,2),(1423,2),(1427,2),(1429,2),(1433,2),(1439,2)]
private theorem groupOK18 : group18.all goodRow := by decide +kernel
private def group19 : List Row := [(1447,2),(1451,2),(1453,2),(1459,2),(1471,2),(1481,2),(1483,2),(1487,2),(1489,2),(1493,2),(1499,2),(1511,2)]
private theorem groupOK19 : group19.all goodRow := by decide +kernel
private def group20 : List Row := [(1523,2),(1531,2),(1543,2),(1549,2),(1553,2),(1559,2),(1567,2),(1571,2),(1579,2),(1583,2),(1597,2),(1601,2)]
private theorem groupOK20 : group20.all goodRow := by decide +kernel
private def group21 : List Row := [(1607,2),(1609,2),(1613,2),(1619,2),(1621,2),(1627,2),(1637,2),(1657,2),(1663,2),(1667,2),(1669,2),(1693,2)]
private theorem groupOK21 : group21.all goodRow := by decide +kernel
private def group22 : List Row := [(1697,2),(1699,2),(1709,2),(1721,2),(1723,2),(1733,2),(1741,2),(1747,2),(1753,2),(1759,2),(1777,2),(1783,2)]
private theorem groupOK22 : group22.all goodRow := by decide +kernel
private def group23 : List Row := [(1787,2),(1789,2),(1801,2),(1811,2),(1823,2),(1831,2),(1847,2),(1861,2),(1867,2),(1871,2),(1873,2),(1877,2)]
private theorem groupOK23 : group23.all goodRow := by decide +kernel
private def group24 : List Row := [(1879,2),(1889,2),(1901,2),(1907,2),(1913,2),(1931,2),(1933,2),(1949,2),(1951,2),(1973,2),(1979,2),(1987,2)]
private theorem groupOK24 : group24.all goodRow := by decide +kernel
private def group25 : List Row := [(1993,2),(1997,2),(1999,2),(2003,2),(2011,2),(2017,2),(2027,2),(2029,2),(2039,2)]
private theorem groupOK25 : group25.all goodRow := by decide +kernel
def primes : List Row := group0 ++ group1 ++ group2 ++ group3 ++ group4 ++ group5 ++ group6 ++ group7 ++ group8 ++ group9 ++ group10 ++ group11 ++ group12 ++ group13 ++ group14 ++ group15 ++ group16 ++ group17 ++ group18 ++ group19 ++ group20 ++ group21 ++ group22 ++ group23 ++ group24 ++ group25
private theorem join_good {a b : List Row} (ha : a.all goodRow) (hb : b.all goodRow) : (a++b).all goodRow := by simp [List.all_append,ha,hb]
set_option maxHeartbeats 5000000 in
private theorem goodPrimes : primes.all goodRow :=
  join_good (a:=group0) groupOK0 (join_good (a:=group1) groupOK1 (join_good (a:=group2) groupOK2 (join_good (a:=group3) groupOK3 (join_good (a:=group4) groupOK4 (join_good (a:=group5) groupOK5 (join_good (a:=group6) groupOK6 (join_good (a:=group7) groupOK7 (join_good (a:=group8) groupOK8 (join_good (a:=group9) groupOK9 (join_good (a:=group10) groupOK10 (join_good (a:=group11) groupOK11 (join_good (a:=group12) groupOK12 (join_good (a:=group13) groupOK13 (join_good (a:=group14) groupOK14 (join_good (a:=group15) groupOK15 (join_good (a:=group16) groupOK16 (join_good (a:=group17) groupOK17 (join_good (a:=group18) groupOK18 (join_good (a:=group19) groupOK19 (join_good (a:=group20) groupOK20 (join_good (a:=group21) groupOK21 (join_good (a:=group22) groupOK22 (join_good (a:=group23) groupOK23 (join_good (a:=group24) groupOK24 (groupOK25)))))))))))))))))))))))))

theorem row_spec {r : Row} (hr : r ∈ primes) :
    r.1.Prime ∧ r.1 ≤ 2048 ∧ 2048+r.1 ≤ r.1*2^r.2 :=
  by
  obtain ⟨bounds,cert⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp goodPrimes r hr)
  obtain ⟨lo,hi,cap⟩ := of_decide_eq_true bounds
  exact ⟨trial_prime cert lo hi,hi,cap⟩

set_option maxRecDepth 8192 in
private theorem rows_product : (primes.map Prod.fst).prod = wheel := by decide +kernel

theorem divisor_row {p : ℕ} (hp : p.Prime) (xs : List Row)
    (valid : ∀ r ∈ xs, r.1.Prime) (hd : p ∣ (xs.map Prod.fst).prod) :
    ∃ r ∈ xs, r.1=p := by
  induction xs with
  | nil => simp at hd; exact (hp.ne_one hd).elim
  | cons r rs ih =>
    simp only [List.map_cons,List.prod_cons] at hd
    rcases hp.dvd_mul.mp hd with d|d
    · exact ⟨r,by simp,((Nat.prime_dvd_prime_iff_eq hp (valid r (by simp))).mp d).symm⟩
    · obtain ⟨s,hs,eq⟩ := ih (fun s hs => valid s (by simp [hs])) d
      exact ⟨s,by simp [hs],eq⟩

theorem in_rows {p : ℕ} (hp : p.Prime) (small : p ≤ 2048) : ∃ r ∈ primes, r.1=p := by
  apply divisor_row hp primes (fun r hr => (row_spec hr).1)
  rw [rows_product]; exact (divides_wheel hp).2 small


end Sieve
end NoeDyadic.FiniteCheck

open Nat
namespace NoeDyadic.FiniteCheck
namespace Sieve
theorem bit_composite {base i : ℕ} (start : 2048 < base) (last : base+i ≤ 4194304) (hi : i<2048) :
    (marks base primes).testBit i ↔ ¬ (base+i).Prime := by
  rw [marks_spec primes (fun r hr => ⟨(row_spec hr).1.pos,(row_spec hr).2.2⟩) base i hi]
  constructor
  · rintro ⟨r,hr,hd⟩ pr
    have eq := (Nat.prime_dvd_prime_iff_eq (row_spec hr).1 pr).mp hd
    have sm := (row_spec hr).2.1; omega
  · intro hn
    have hmin := Nat.minFac_sq_le_self (show 0 < base+i by omega) hn
    have hprime := Nat.minFac_prime (show base+i≠1 by omega)
    have hb : (base+i).minFac ≤ 2048 := by
      by_contra! hh
      nlinarith only [hmin,last,sq_nonneg ((base+i).minFac-2049:ℤ),hh]
    obtain ⟨r,hr,he⟩ := in_rows hprime hb
    exact ⟨r,hr,he ▸ Nat.minFac_dvd _⟩

theorem segment_spec (l k : ℕ) (hl : 2048 ≤ l) (hk : k≤2048) (cap : l+k≤4194304) :
    (l+k).primeCounting + countBits (marks (l+1) primes) k = l.primeCounting+k := by
  induction k with
  | zero => simp [countBits]
  | succ k ih =>
    have prev := ih (by omega) (by omega)
    have eq := bit_composite (base:=l+1) (i:=k) (by omega) (by omega) (by omega)
    rw [Nat.add_succ,test_step (by omega),countBits]
    have ts := test_spec (n:=l+k+1) (by omega)
    have id : l+1+k = l+k+1 := by omega
    rw [id] at eq
    have pair : (test (l+k+1)).toNat + ((marks (l+1) primes).testBit k).toNat = 1 := by
      by_cases prime : (l+k+1).Prime
      · have ht := ts.mpr prime
        have hf : (marks (l+1) primes).testBit k = false := by
          cases e : (marks (l+1) primes).testBit k
          · rfl
          · exact (eq.mp e prime).elim
        simp [ht,hf]
      · have ht := eq.mpr prime
        have hf : test (l+k+1) = false := by
          cases e : test (l+k+1)
          · rfl
          · exact (prime (ts.mp e)).elim
        simp [ht,hf]
    omega

def shortLink (l h : Px) := if l.x < 2048 then link l h else
  decide (l.x ≤ h.x ∧ h.x ≤ 4194304 ∧ h.x-l.x ≤ 2048 ∧
    h.p + ones (marks (l.x+1) primes) (h.x-l.x) = l.p + (h.x-l.x))

theorem shortLink_sound {l h : Px} (hl : l.sound) (hm : shortLink l h) : h.sound := by
  by_cases hx : l.x < 2048
  · exact link_sound hl (by simpa [shortLink,hx] using hm)
  · simp only [shortLink,hx,if_false,decide_eq_true_eq] at hm
    obtain ⟨le,cap,len,numeric⟩ := hm
    have result := segment_spec l.x (h.x-l.x) (by omega) len (by omega)
    rw [ones_spec] at numeric
    have add : l.x+(h.x-l.x)=h.x := by omega
    rw [add,← hl] at result; unfold Px.sound; omega

def shortChain (l : Px) : List Px → Bool
  | [] => true
  | h::xs => shortLink l h && shortChain h xs

theorem shortChain_sound {l : Px} {xs : List Px} (start : l.sound) (ok : shortChain l xs) :
    ∀ r ∈ xs, r.sound := by
  induction xs generalizing l with
  | nil => simp
  | cons h xs ih =>
    obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp ok
    have valid := shortLink_sound start a
    intro r hr
    rcases List.mem_cons.mp hr with e|inTail
    · simpa [e] using valid
    · exact ih valid b r inTail

end Sieve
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

def validSpan (tab : Px → Bool) (start prior : ℕ) (s : Span) : Bool := decide (
  tab s.l = true ∧ tab s.h = true ∧ tab s.hh = true ∧ tab s.z = true ∧ tab s.zh = true ∧
  s.l.x = start ∧ s.l.x ≤ s.h.x ∧ s.hh.x = s.h.x/2 ∧ s.zh.x = s.z.x/2 ∧
  s.hh.x ≤ s.z.x ∧ prior ≤ s.top ∧
  s.z.p - s.zh.p + s.h.p/7 ≤ s.top ∧ s.top ≤ s.l.p-s.hh.p)

def validCover (tab : Px → Bool) (start prior : ℕ) : List Span → Bool
  | [] => decide (4194304 ≤ start ∧ prior ≤ 127466)
  | s::rs => validSpan tab start prior s && validCover tab (s.h.x+1) s.top rs

theorem cover_sound {tab : Px → Bool} (trusted : ∀ r, tab r → r.sound)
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

def validPi (tab : Px → Bool) (start : ℕ) : List PiSpan → Bool
  | [] => decide (2097152 ≤ start)
  | s::rs => decide (tab s.h = true ∧ s.l=start ∧ s.h.p*(21*694) ≤ 1180*s.l) &&
      validPi tab (s.h.x+1) rs

theorem piBase_sound {tab : Px → Bool} (trusted : ∀ r, tab r → r.sound)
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

structure Chunk (l h : Px) where
  accepts : Px → Bool
  sound : l.sound → (∀ r, accepts r → r.sound) ∧ h.sound

def chunk {l h : Px} (xs : List Px) (hc : Sieve.shortChain l xs) (hm : h ∈ xs) : Chunk l h where
  accepts r := decide (r ∈ xs)
  sound start :=
    let all := Sieve.shortChain_sound start hc
    ⟨fun r hr => all r (of_decide_eq_true hr), all h hm⟩

def joinChunk {l m h : Px} (a : Chunk l m) (b : Chunk m h) : Chunk l h where
  accepts r := if r.x ≤ m.x then a.accepts r else b.accepts r
  sound start := by
    obtain ⟨ha, hm⟩ := a.sound start
    obtain ⟨hb, hh⟩ := b.sound hm
    refine ⟨?_,hh⟩
    intro r ok
    by_cases hc : r.x ≤ m.x
    · exact ha r (by simpa [hc] using ok)
    · exact hb r (by simpa [hc] using ok)
set_option maxRecDepth 8192 in
private def block0 : Chunk ⟨0,0⟩ ⟨47,15⟩ :=
  chunk [⟨0,0⟩,⟨1,0⟩,⟨2,1⟩,⟨3,2⟩,⟨4,2⟩,⟨5,3⟩,⟨6,3⟩,⟨7,4⟩,⟨8,4⟩,⟨9,4⟩,⟨10,4⟩,⟨11,5⟩,⟨12,5⟩,⟨13,6⟩,⟨14,6⟩,⟨15,6⟩,⟨16,6⟩,⟨17,7⟩,⟨18,7⟩,⟨19,8⟩,⟨20,8⟩,⟨21,8⟩,⟨22,8⟩,⟨23,9⟩,⟨24,9⟩,⟨25,9⟩,⟨26,9⟩,⟨27,9⟩,⟨28,9⟩,⟨29,10⟩,⟨30,10⟩,⟨31,11⟩,⟨32,11⟩,⟨33,11⟩,⟨34,11⟩,⟨35,11⟩,⟨36,11⟩,⟨37,12⟩,⟨38,12⟩,⟨39,12⟩,⟨40,12⟩,⟨41,13⟩,⟨42,13⟩,⟨43,14⟩,⟨44,14⟩,⟨45,14⟩,⟨46,14⟩,⟨47,15⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block1 : Chunk ⟨47,15⟩ ⟨95,24⟩ :=
  chunk [⟨48,15⟩,⟨49,15⟩,⟨50,15⟩,⟨51,15⟩,⟨52,15⟩,⟨53,16⟩,⟨54,16⟩,⟨55,16⟩,⟨56,16⟩,⟨57,16⟩,⟨58,16⟩,⟨59,17⟩,⟨60,17⟩,⟨61,18⟩,⟨62,18⟩,⟨63,18⟩,⟨64,18⟩,⟨65,18⟩,⟨66,18⟩,⟨67,19⟩,⟨68,19⟩,⟨69,19⟩,⟨70,19⟩,⟨71,20⟩,⟨72,20⟩,⟨73,21⟩,⟨74,21⟩,⟨75,21⟩,⟨76,21⟩,⟨77,21⟩,⟨78,21⟩,⟨79,22⟩,⟨80,22⟩,⟨81,22⟩,⟨82,22⟩,⟨83,23⟩,⟨84,23⟩,⟨85,23⟩,⟨86,23⟩,⟨87,23⟩,⟨88,23⟩,⟨89,24⟩,⟨90,24⟩,⟨91,24⟩,⟨92,24⟩,⟨93,24⟩,⟨94,24⟩,⟨95,24⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block2 : Chunk ⟨95,24⟩ ⟨147,34⟩ :=
  chunk [⟨96,24⟩,⟨97,25⟩,⟨98,25⟩,⟨99,25⟩,⟨100,25⟩,⟨101,26⟩,⟨102,26⟩,⟨103,27⟩,⟨104,27⟩,⟨105,27⟩,⟨106,27⟩,⟨107,28⟩,⟨108,28⟩,⟨109,29⟩,⟨110,29⟩,⟨111,29⟩,⟨112,29⟩,⟨113,30⟩,⟨114,30⟩,⟨115,30⟩,⟨116,30⟩,⟨117,30⟩,⟨118,30⟩,⟨119,30⟩,⟨120,30⟩,⟨121,30⟩,⟨122,30⟩,⟨123,30⟩,⟨124,30⟩,⟨125,30⟩,⟨126,30⟩,⟨127,31⟩,⟨128,31⟩,⟨129,31⟩,⟨131,32⟩,⟨132,32⟩,⟨133,32⟩,⟨134,32⟩,⟨135,32⟩,⟨137,33⟩,⟨138,33⟩,⟨140,34⟩,⟨141,34⟩,⟨143,34⟩,⟨144,34⟩,⟨145,34⟩,⟨146,34⟩,⟨147,34⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block3 : Chunk ⟨147,34⟩ ⟨216,47⟩ :=
  chunk [⟨148,34⟩,⟨149,35⟩,⟨151,36⟩,⟨152,36⟩,⟨154,36⟩,⟨155,36⟩,⟨157,37⟩,⟨158,37⟩,⟨159,37⟩,⟨160,37⟩,⟨161,37⟩,⟨162,37⟩,⟨163,38⟩,⟨164,38⟩,⟨165,38⟩,⟨166,38⟩,⟨167,39⟩,⟨168,39⟩,⟨169,39⟩,⟨170,39⟩,⟨172,39⟩,⟨173,40⟩,⟨174,40⟩,⟨176,40⟩,⟨177,40⟩,⟨178,40⟩,⟨179,41⟩,⟨180,41⟩,⟨181,42⟩,⟨182,42⟩,⟨184,42⟩,⟨185,42⟩,⟨187,42⟩,⟨188,42⟩,⟨189,42⟩,⟨191,43⟩,⟨192,43⟩,⟨193,44⟩,⟨196,44⟩,⟨197,45⟩,⟨200,46⟩,⟨201,46⟩,⟨205,46⟩,⟨206,46⟩,⟨210,46⟩,⟨211,47⟩,⟨215,47⟩,⟨216,47⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block4 : Chunk ⟨216,47⟩ ⟨302,62⟩ :=
  chunk [⟨218,47⟩,⟨220,47⟩,⟨221,47⟩,⟨223,48⟩,⟨225,48⟩,⟨226,48⟩,⟨227,49⟩,⟨231,50⟩,⟨232,50⟩,⟨233,51⟩,⟨236,51⟩,⟨237,51⟩,⟨239,52⟩,⟨241,53⟩,⟨242,53⟩,⟨244,53⟩,⟨247,53⟩,⟨248,53⟩,⟨251,54⟩,⟨253,54⟩,⟨254,54⟩,⟨257,55⟩,⟨259,55⟩,⟨260,55⟩,⟨262,55⟩,⟨265,56⟩,⟨266,56⟩,⟨267,56⟩,⟨269,57⟩,⟨271,58⟩,⟨272,58⟩,⟨273,58⟩,⟨274,58⟩,⟨277,59⟩,⟨278,59⟩,⟨280,59⟩,⟨283,61⟩,⟨284,61⟩,⟨287,61⟩,⟨290,61⟩,⟨291,61⟩,⟨293,62⟩,⟨294,62⟩,⟨296,62⟩,⟨297,62⟩,⟨298,62⟩,⟨301,62⟩,⟨302,62⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block5 : Chunk ⟨302,62⟩ ⟨421,82⟩ :=
  chunk [⟨303,62⟩,⟨304,62⟩,⟨305,62⟩,⟨308,63⟩,⟨311,64⟩,⟨312,64⟩,⟨316,65⟩,⟨318,66⟩,⟨319,66⟩,⟨323,66⟩,⟨325,66⟩,⟨326,66⟩,⟨331,67⟩,⟨333,67⟩,⟨334,67⟩,⟨339,68⟩,⟨341,68⟩,⟨342,68⟩,⟨346,68⟩,⟨348,69⟩,⟨349,70⟩,⟨350,70⟩,⟨351,70⟩,⟨356,71⟩,⟨357,71⟩,⟨358,71⟩,⟨360,72⟩,⟨365,72⟩,⟨366,72⟩,⟨369,73⟩,⟨374,74⟩,⟨375,74⟩,⟨378,74⟩,⟨383,76⟩,⟨384,76⟩,⟨386,76⟩,⟨387,76⟩,⟨392,77⟩,⟨393,77⟩,⟨394,77⟩,⟨396,77⟩,⟨401,79⟩,⟨402,79⟩,⟨406,79⟩,⟨411,80⟩,⟨412,80⟩,⟨416,80⟩,⟨421,82⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block6 : Chunk ⟨421,82⟩ ⟨548,101⟩ :=
  chunk [⟨422,82⟩,⟨426,82⟩,⟨431,83⟩,⟨432,83⟩,⟨437,84⟩,⟨441,85⟩,⟨442,85⟩,⟨443,86⟩,⟨446,86⟩,⟨448,86⟩,⟨452,87⟩,⟨453,87⟩,⟨454,87⟩,⟨459,88⟩,⟨463,90⟩,⟨464,90⟩,⟨465,90⟩,⟨466,90⟩,⟨470,91⟩,⟨474,91⟩,⟨475,91⟩,⟨476,91⟩,⟨478,91⟩,⟨482,92⟩,⟨485,92⟩,⟨486,92⟩,⟨488,93⟩,⟨494,94⟩,⟨497,94⟩,⟨498,94⟩,⟨500,95⟩,⟨502,95⟩,⟨506,96⟩,⟨509,97⟩,⟨510,97⟩,⟨512,97⟩,⟨514,97⟩,⟨518,97⟩,⟨521,98⟩,⟨522,98⟩,⟨525,99⟩,⟨531,99⟩,⟨534,99⟩,⟨535,99⟩,⟨538,99⟩,⟨544,100⟩,⟨547,101⟩,⟨548,101⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block7 : Chunk ⟨548,101⟩ ⟨748,132⟩ :=
  chunk [⟨551,101⟩,⟨554,101⟩,⟨558,102⟩,⟨560,102⟩,⟨561,102⟩,⟨564,103⟩,⟨566,103⟩,⟨572,105⟩,⟨574,105⟩,⟨575,105⟩,⟨578,106⟩,⟨586,106⟩,⟨588,107⟩,⟨589,107⟩,⟨592,107⟩,⟨600,109⟩,⟨602,110⟩,⟨603,110⟩,⟨607,111⟩,⟨615,112⟩,⟨617,113⟩,⟨618,113⟩,⟨622,114⟩,⟨631,115⟩,⟨632,115⟩,⟨633,115⟩,⟨637,115⟩,⟨646,117⟩,⟨647,118⟩,⟨648,118⟩,⟨653,119⟩,⟨662,121⟩,⟨663,121⟩,⟨664,121⟩,⟨669,121⟩,⟨679,123⟩,⟨680,123⟩,⟨685,124⟩,⟨696,125⟩,⟨697,125⟩,⟨702,126⟩,⟨713,127⟩,⟨714,127⟩,⟨720,128⟩,⟨730,129⟩,⟨731,129⟩,⟨738,130⟩,⟨748,132⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block8 : Chunk ⟨748,132⟩ ⟨1012,169⟩ :=
  chunk [⟨749,132⟩,⟨756,133⟩,⟨766,135⟩,⟨767,135⟩,⟨774,137⟩,⟨785,137⟩,⟨786,137⟩,⟨793,138⟩,⟨804,139⟩,⟨805,139⟩,⟨806,139⟩,⟨813,141⟩,⟨824,143⟩,⟨825,143⟩,⟨826,143⟩,⟨833,145⟩,⟨844,146⟩,⟨845,146⟩,⟨846,146⟩,⟨853,147⟩,⟨865,150⟩,⟨866,150⟩,⟨867,150⟩,⟨874,150⟩,⟨886,153⟩,⟨887,154⟩,⟨889,154⟩,⟨896,154⟩,⟨908,155⟩,⟨909,155⟩,⟨911,156⟩,⟨918,156⟩,⟨930,158⟩,⟨931,158⟩,⟨934,158⟩,⟨940,159⟩,⟨953,162⟩,⟨954,162⟩,⟨957,162⟩,⟨964,162⟩,⟨976,164⟩,⟨977,165⟩,⟨981,165⟩,⟨988,166⟩,⟨1000,168⟩,⟨1001,168⟩,⟨1005,168⟩,⟨1012,169⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block9 : Chunk ⟨1012,169⟩ ⟨1358,217⟩ :=
  chunk [⟨1025,172⟩,⟨1026,172⟩,⟨1030,172⟩,⟨1037,174⟩,⟨1050,176⟩,⟨1051,177⟩,⟨1056,177⟩,⟨1063,179⟩,⟨1076,180⟩,⟨1077,180⟩,⟨1082,180⟩,⟨1089,181⟩,⟨1102,184⟩,⟨1103,185⟩,⟨1109,186⟩,⟨1116,186⟩,⟨1129,189⟩,⟨1130,189⟩,⟨1137,189⟩,⟨1144,189⟩,⟨1157,191⟩,⟨1158,191⟩,⟨1165,192⟩,⟨1172,193⟩,⟨1185,194⟩,⟨1186,194⟩,⟨1194,196⟩,⟨1201,197⟩,⟨1214,198⟩,⟨1215,198⟩,⟨1224,200⟩,⟨1231,202⟩,⟨1244,203⟩,⟨1245,203⟩,⟨1254,204⟩,⟨1262,205⟩,⟨1275,205⟩,⟨1276,205⟩,⟨1285,208⟩,⟨1293,210⟩,⟨1306,213⟩,⟨1307,214⟩,⟨1317,214⟩,⟨1325,216⟩,⟨1338,217⟩,⟨1339,217⟩,⟨1350,217⟩,⟨1358,217⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block10 : Chunk ⟨1358,217⟩ ⟨1822,280⟩ :=
  chunk [⟨1371,219⟩,⟨1372,219⟩,⟨1384,221⟩,⟨1392,221⟩,⟨1405,222⟩,⟨1406,222⟩,⟨1418,223⟩,⟨1426,224⟩,⟨1440,228⟩,⟨1441,228⟩,⟨1454,231⟩,⟨1462,232⟩,⟨1476,233⟩,⟨1477,233⟩,⟨1490,237⟩,⟨1498,238⟩,⟨1512,240⟩,⟨1513,240⟩,⟨1527,241⟩,⟨1535,242⟩,⟨1549,244⟩,⟨1550,244⟩,⟨1565,246⟩,⟨1573,248⟩,⟨1587,250⟩,⟨1588,250⟩,⟨1604,252⟩,⟨1612,254⟩,⟨1626,257⟩,⟨1627,258⟩,⟨1644,259⟩,⟨1652,259⟩,⟨1666,261⟩,⟨1667,262⟩,⟨1685,263⟩,⟨1693,264⟩,⟨1707,266⟩,⟨1708,266⟩,⟨1727,269⟩,⟨1735,270⟩,⟨1749,272⟩,⟨1750,272⟩,⟨1770,274⟩,⟨1778,275⟩,⟨1792,278⟩,⟨1793,278⟩,⟨1814,280⟩,⟨1822,280⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block11 : Chunk ⟨1822,280⟩ ⟨2439,361⟩ :=
  chunk [⟨1836,282⟩,⟨1837,282⟩,⟨1860,283⟩,⟨1868,285⟩,⟨1881,289⟩,⟨1882,289⟩,⟨1906,291⟩,⟨1914,293⟩,⟨1928,293⟩,⟨1929,293⟩,⟨1954,297⟩,⟨1962,297⟩,⟨1976,298⟩,⟨1977,298⟩,⟨2002,303⟩,⟨2011,305⟩,⟨2025,306⟩,⟨2026,306⟩,⟨2048,309⟩,⟨2052,309⟩,⟨2061,310⟩,⟨2075,312⟩,⟨2076,312⟩,⟨2104,317⟩,⟨2112,318⟩,⟨2126,319⟩,⟨2127,319⟩,⟨2156,325⟩,⟨2165,326⟩,⟨2179,327⟩,⟨2180,327⟩,⟨2210,329⟩,⟨2219,330⟩,⟨2233,331⟩,⟨2234,331⟩,⟨2265,335⟩,⟨2274,338⟩,⟨2288,340⟩,⟨2289,340⟩,⟨2322,344⟩,⟨2330,344⟩,⟨2345,347⟩,⟨2346,347⟩,⟨2380,352⟩,⟨2388,354⟩,⟨2403,357⟩,⟨2404,357⟩,⟨2439,361⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block12 : Chunk ⟨2439,361⟩ ⟨3279,462⟩ :=
  chunk [⟨2448,363⟩,⟨2463,364⟩,⟨2464,364⟩,⟨2500,367⟩,⟨2509,368⟩,⟨2524,369⟩,⟨2525,369⟩,⟨2562,375⟩,⟨2571,375⟩,⟨2587,376⟩,⟨2588,376⟩,⟨2626,381⟩,⟨2635,382⟩,⟨2651,383⟩,⟨2652,383⟩,⟨2692,391⟩,⟨2701,393⟩,⟨2717,396⟩,⟨2718,396⟩,⟨2759,402⟩,⟨2768,403⟩,⟨2784,404⟩,⟨2785,404⟩,⟨2828,410⟩,⟨2837,412⟩,⟨2853,414⟩,⟨2854,414⟩,⟨2898,419⟩,⟨2908,420⟩,⟨2924,422⟩,⟨2925,422⟩,⟨2971,429⟩,⟨2980,429⟩,⟨2997,429⟩,⟨2998,429⟩,⟨3045,436⟩,⟨3055,437⟩,⟨3071,439⟩,⟨3072,439⟩,⟨3121,445⟩,⟨3131,445⟩,⟨3147,446⟩,⟨3148,446⟩,⟨3199,452⟩,⟨3209,454⟩,⟨3225,456⟩,⟨3226,456⟩,⟨3279,462⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block13 : Chunk ⟨3279,462⟩ ⟨4331,591⟩ :=
  chunk [⟨3289,462⟩,⟨3305,464⟩,⟨3306,464⟩,⟨3360,473⟩,⟨3371,475⟩,⟨3387,476⟩,⟨3388,476⟩,⟨3444,481⟩,⟨3455,482⟩,⟨3471,487⟩,⟨3472,487⟩,⟨3530,493⟩,⟨3541,496⟩,⟨3557,498⟩,⟨3558,498⟩,⟨3619,506⟩,⟨3629,507⟩,⟨3645,510⟩,⟨3646,510⟩,⟨3709,518⟩,⟨3720,519⟩,⟨3736,521⟩,⟨3737,521⟩,⟨3801,528⟩,⟨3813,529⟩,⟨3829,531⟩,⟨3830,531⟩,⟨3896,539⟩,⟨3908,540⟩,⟨3924,544⟩,⟨3925,544⟩,⟨3994,550⟩,⟨4005,552⟩,⟨4022,556⟩,⟨4023,556⟩,⟨4093,564⟩,⟨4096,564⟩,⟨4105,565⟩,⟨4122,566⟩,⟨4123,566⟩,⟨4196,574⟩,⟨4208,575⟩,⟨4225,578⟩,⟨4226,578⟩,⟨4300,590⟩,⟨4313,590⟩,⟨4330,591⟩,⟨4331,591⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block14 : Chunk ⟨4331,591⟩ ⟨5817,763⟩ :=
  chunk [⟨4408,599⟩,⟨4420,600⟩,⟨4438,602⟩,⟨4439,602⟩,⟨4518,613⟩,⟨4531,615⟩,⟨4548,616⟩,⟨4549,617⟩,⟨4631,624⟩,⟨4644,627⟩,⟨4661,630⟩,⟨4662,630⟩,⟨4746,639⟩,⟨4760,641⟩,⟨4777,641⟩,⟨4778,641⟩,⟨4865,651⟩,⟨4879,653⟩,⟨4896,654⟩,⟨4897,654⟩,⟨4986,666⟩,⟨5000,669⟩,⟨5018,672⟩,⟨5019,672⟩,⟨5111,683⟩,⟨5125,685⟩,⟨5143,685⟩,⟨5144,685⟩,⟨5239,697⟩,⟨5253,697⟩,⟨5271,698⟩,⟨5272,698⟩,⟨5369,708⟩,⟨5384,709⟩,⟨5402,712⟩,⟨5403,712⟩,⟨5504,727⟩,⟨5519,729⟩,⟨5537,732⟩,⟨5538,732⟩,⟨5641,741⟩,⟨5656,744⟩,⟨5675,747⟩,⟨5676,747⟩,⟨5782,758⟩,⟨5797,760⟩,⟨5816,763⟩,⟨5817,763⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block15 : Chunk ⟨5817,763⟩ ⟨7816,987⟩ :=
  chunk [⟨5927,779⟩,⟨5942,780⟩,⟨5961,781⟩,⟨5962,781⟩,⟨6075,792⟩,⟨6090,794⟩,⟨6110,796⟩,⟨6111,796⟩,⟨6144,801⟩,⟨6226,810⟩,⟨6242,811⟩,⟨6262,813⟩,⟨6263,814⟩,⟨6382,832⟩,⟨6398,834⟩,⟨6418,834⟩,⟨6419,834⟩,⟨6541,844⟩,⟨6558,847⟩,⟨6578,851⟩,⟨6579,851⟩,⟨6705,865⟩,⟨6721,867⟩,⟨6742,869⟩,⟨6743,869⟩,⟨6872,885⟩,⟨6889,886⟩,⟨6910,888⟩,⟨6911,889⟩,⟨7044,906⟩,⟨7061,907⟩,⟨7082,909⟩,⟨7083,909⟩,⟨7220,923⟩,⟨7238,925⟩,⟨7259,928⟩,⟨7260,928⟩,⟨7401,939⟩,⟨7418,941⟩,⟨7440,942⟩,⟨7441,942⟩,⟨7586,963⟩,⟨7603,966⟩,⟨7626,968⟩,⟨7627,968⟩,⟨7775,985⟩,⟨7793,987⟩,⟨7816,987⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block16 : Chunk ⟨7816,987⟩ ⟨10455,1278⟩ :=
  chunk [⟨7817,988⟩,⟨7969,1006⟩,⟨7988,1006⟩,⟨8011,1009⟩,⟨8012,1009⟩,⟨8169,1025⟩,⟨8187,1027⟩,⟨8192,1028⟩,⟨8211,1029⟩,⟨8212,1029⟩,⟨8373,1048⟩,⟨8392,1051⟩,⟨8416,1051⟩,⟨8417,1051⟩,⟨8582,1069⟩,⟨8601,1071⟩,⟨8626,1073⟩,⟨8627,1074⟩,⟨8796,1095⟩,⟨8816,1097⟩,⟨8841,1102⟩,⟨8842,1102⟩,⟨9016,1121⟩,⟨9036,1122⟩,⟨9062,1126⟩,⟨9063,1126⟩,⟨9241,1146⟩,⟨9262,1147⟩,⟨9288,1150⟩,⟨9289,1150⟩,⟨9472,1173⟩,⟨9493,1176⟩,⟨9520,1178⟩,⟨9521,1179⟩,⟨9709,1197⟩,⟨9730,1199⟩,⟨9758,1203⟩,⟨9759,1203⟩,⟨9952,1227⟩,⟨9973,1229⟩,⟨10001,1229⟩,⟨10002,1229⟩,⟨10200,1252⟩,⟨10222,1253⟩,⟨10240,1254⟩,⟨10251,1256⟩,⟨10252,1256⟩,⟨10455,1278⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block17 : Chunk ⟨10455,1278⟩ ⟨13780,1629⟩ :=
  chunk [⟨10478,1282⟩,⟨10507,1285⟩,⟨10508,1285⟩,⟨10717,1306⟩,⟨10739,1310⟩,⟨10769,1311⟩,⟨10770,1311⟩,⟨10984,1333⟩,⟨11008,1336⟩,⟨11038,1337⟩,⟨11039,1337⟩,⟨11259,1361⟩,⟨11283,1364⟩,⟨11313,1367⟩,⟨11314,1367⟩,⟨11540,1390⟩,⟨11565,1392⟩,⟨11595,1395⟩,⟨11596,1395⟩,⟨11829,1418⟩,⟨11854,1421⟩,⟨11884,1423⟩,⟨11885,1423⟩,⟨12124,1452⟩,⟨12150,1454⟩,⟨12181,1457⟩,⟨12182,1457⟩,⟨12288,1469⟩,⟨12427,1483⟩,⟨12453,1486⟩,⟨12485,1489⟩,⟨12486,1489⟩,⟨12738,1519⟩,⟨12764,1523⟩,⟨12797,1525⟩,⟨12798,1525⟩,⟨13056,1555⟩,⟨13083,1556⟩,⟨13116,1560⟩,⟨13117,1560⟩,⟨13382,1587⟩,⟨13410,1589⟩,⟨13443,1593⟩,⟨13444,1593⟩,⟨13717,1622⟩,⟨13745,1625⟩,⟨13779,1629⟩,⟨13780,1629⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block18 : Chunk ⟨13780,1629⟩ ⟨18446,2113⟩ :=
  chunk [⟨14059,1658⟩,⟨14089,1662⟩,⟨14123,1663⟩,⟨14124,1663⟩,⟨14336,1681⟩,⟨14411,1689⟩,⟨14441,1693⟩,⟨14476,1696⟩,⟨14477,1696⟩,⟨14771,1731⟩,⟨14802,1734⟩,⟨14837,1738⟩,⟨14838,1738⟩,⟨15140,1769⟩,⟨15172,1771⟩,⟨15207,1775⟩,⟨15208,1775⟩,⟨15519,1811⟩,⟨15551,1814⟩,⟨15587,1818⟩,⟨15588,1818⟩,⟨15907,1854⟩,⟨15939,1858⟩,⟨15976,1861⟩,⟨15977,1861⟩,⟨16304,1892⟩,⟨16338,1894⟩,⟨16375,1899⟩,⟨16376,1899⟩,⟨16384,1900⟩,⟨16712,1933⟩,⟨16746,1935⟩,⟨16784,1938⟩,⟨16785,1938⟩,⟨17129,1974⟩,⟨17164,1976⟩,⟨17203,1981⟩,⟨17204,1981⟩,⟨17558,2018⟩,⟨17593,2022⟩,⟨17633,2027⟩,⟨17634,2027⟩,⟨17996,2064⟩,⟨18033,2065⟩,⟨18073,2071⟩,⟨18074,2071⟩,⟨18432,2110⟩,⟨18446,2113⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block19 : Chunk ⟨18446,2113⟩ ⟨24300,2700⟩ :=
  chunk [⟨18483,2117⟩,⟨18524,2122⟩,⟨18525,2122⟩,⟨18907,2150⟩,⟨18945,2154⟩,⟨18987,2158⟩,⟨18988,2158⟩,⟨19380,2193⟩,⟨19419,2198⟩,⟨19461,2206⟩,⟨19462,2206⟩,⟨19864,2247⟩,⟨19904,2250⟩,⟨19947,2254⟩,⟨19948,2254⟩,⟨20361,2301⟩,⟨20401,2305⟩,⟨20445,2310⟩,⟨20446,2310⟩,⟨20480,2312⟩,⟨20870,2346⟩,⟨20911,2352⟩,⟨20956,2356⟩,⟨20957,2356⟩,⟨21391,2401⟩,⟨21434,2406⟩,⟨21479,2407⟩,⟨21480,2407⟩,⟨21926,2457⟩,⟨21969,2461⟩,⟨22016,2466⟩,⟨22017,2466⟩,⟨22474,2513⟩,⟨22518,2517⟩,⟨22528,2517⟩,⟨22566,2521⟩,⟨22567,2522⟩,⟨23036,2570⟩,⟨23081,2578⟩,⟨23130,2581⟩,⟨23131,2582⟩,⟨23612,2627⟩,⟨23658,2631⟩,⟨23708,2637⟩,⟨23709,2637⟩,⟨24202,2693⟩,⟨24249,2698⟩,⟨24300,2700⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block20 : Chunk ⟨24300,2700⟩ ⟨31879,3424⟩ :=
  chunk [⟨24301,2700⟩,⟨24576,2725⟩,⟨24807,2743⟩,⟨24855,2748⟩,⟨24907,2752⟩,⟨24908,2752⟩,⟨25427,2803⟩,⟨25476,2810⟩,⟨25529,2811⟩,⟨25530,2811⟩,⟨26062,2866⟩,⟨26112,2870⟩,⟨26167,2875⟩,⟨26168,2875⟩,⟨26624,2918⟩,⟨26714,2931⟩,⟨26765,2937⟩,⟨26821,2942⟩,⟨26822,2942⟩,⟨27382,2993⟩,⟨27434,2998⟩,⟨27491,3004⟩,⟨27492,3004⟩,⟨28066,3061⟩,⟨28119,3068⟩,⟨28178,3071⟩,⟨28179,3071⟩,⟨28672,3124⟩,⟨28768,3133⟩,⟨28822,3139⟩,⟨28882,3145⟩,⟨28883,3145⟩,⟨29487,3203⟩,⟨29543,3207⟩,⟨29604,3213⟩,⟨29605,3213⟩,⟨30224,3269⟩,⟨30281,3274⟩,⟨30344,3280⟩,⟨30345,3280⟩,⟨30720,3314⟩,⟨30979,3339⟩,⟨31038,3343⟩,⟨31102,3350⟩,⟨31103,3350⟩,⟨31753,3415⟩,⟨31814,3419⟩,⟨31879,3424⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block21 : Chunk ⟨31879,3424⟩ ⟨39809,4183⟩ :=
  chunk [⟨31880,3424⟩,⟨32547,3492⟩,⟨32609,3500⟩,⟨32676,3505⟩,⟨32677,3505⟩,⟨32768,3512⟩,⟨33361,3574⟩,⟨33424,3579⟩,⟨33492,3585⟩,⟨33493,3586⟩,⟨34195,3653⟩,⟨34259,3659⟩,⟨34329,3669⟩,⟨34330,3669⟩,⟨34816,3716⟩,⟨35049,3734⟩,⟨35116,3744⟩,⟨35187,3751⟩,⟨35188,3751⟩,⟨35926,3816⟩,⟨35993,3823⟩,⟨36066,3830⟩,⟨36067,3831⟩,⟨36824,3905⟩,⟨36864,3908⟩,⟨36893,3911⟩,⟨36967,3920⟩,⟨36968,3920⟩,⟨37744,3994⟩,⟨37815,4000⟩,⟨37891,4007⟩,⟨37892,4007⟩,⟨38688,4075⟩,⟨38760,4085⟩,⟨38838,4091⟩,⟨38839,4092⟩,⟨38912,4098⟩,⟨39655,4168⟩,⟨39729,4176⟩,⟨39808,4183⟩,⟨39809,4183⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block22 : Chunk ⟨39809,4183⟩ ⟨47317,4880⟩ :=
  chunk [⟨40646,4260⟩,⟨40722,4264⟩,⟨40803,4271⟩,⟨40804,4271⟩,⟨40960,4288⟩,⟨41662,4359⟩,⟨41740,4365⟩,⟨41823,4372⟩,⟨41824,4372⟩,⟨42703,4465⟩,⟨42783,4473⟩,⟨42868,4483⟩,⟨42869,4483⟩,⟨43008,4495⟩,⟨43771,4557⟩,⟨43853,4565⟩,⟨43939,4570⟩,⟨43940,4570⟩,⟨44865,4661⟩,⟨44949,4669⟩,⟨45037,4677⟩,⟨45038,4677⟩,⟨45056,4678⟩,⟨45987,4760⟩,⟨46072,4766⟩,⟨46162,4775⟩,⟨46163,4775⟩,⟨47104,4858⟩,⟨47136,4862⟩,⟨47224,4870⟩,⟨47316,4879⟩,⟨47317,4880⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block23 : Chunk ⟨47317,4880⟩ ⟨55296,5616⟩ :=
  chunk [⟨48314,4972⟩,⟨48404,4978⟩,⟨48498,4990⟩,⟨48499,4990⟩,⟨49152,5051⟩,⟨49522,5086⟩,⟨49614,5096⟩,⟨49710,5104⟩,⟨49711,5105⟩,⟨50760,5200⟩,⟨50854,5208⟩,⟨50952,5217⟩,⟨50953,5217⟩,⟨51200,5239⟩,⟨52029,5322⟩,⟨52125,5329⟩,⟨52225,5339⟩,⟨52226,5339⟩,⟨53248,5432⟩,⟨53330,5440⟩,⟨53428,5448⟩,⟨53530,5455⟩,⟨53531,5455⟩,⟨54663,5562⟩,⟨54764,5570⟩,⟨54868,5578⟩,⟨54869,5579⟩,⟨55296,5616⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block24 : Chunk ⟨55296,5616⟩ ⟨63488,6363⟩ :=
  chunk [⟨56029,5685⟩,⟨56133,5696⟩,⟨56239,5705⟩,⟨56240,5705⟩,⟨57344,5814⟩,⟨57430,5823⟩,⟨57536,5830⟩,⟨57645,5838⟩,⟨57646,5838⟩,⟨58866,5949⟩,⟨58974,5960⟩,⟨59086,5974⟩,⟨59087,5974⟩,⟨59392,6003⟩,⟨60337,6088⟩,⟨60448,6096⟩,⟨60563,6104⟩,⟨60564,6104⟩,⟨61440,6179⟩,⟨61846,6219⟩,⟨61959,6226⟩,⟨62077,6240⟩,⟨62078,6240⟩,⟨63392,6353⟩,⟨63488,6363⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block25 : Chunk ⟨63488,6363⟩ ⟨71680,7095⟩ :=
  chunk [⟨63507,6365⟩,⟨63628,6378⟩,⟨63629,6379⟩,⟨64976,6492⟩,⟨65095,6502⟩,⟨65218,6517⟩,⟨65219,6517⟩,⟨65536,6542⟩,⟨66601,6641⟩,⟨66722,6650⟩,⟨66848,6660⟩,⟨66849,6660⟩,⟨67584,6734⟩,⟨68266,6794⟩,⟨68390,6801⟩,⟨68519,6813⟩,⟨68520,6813⟩,⟨69632,6906⟩,⟨69972,6933⟩,⟨70099,6945⟩,⟨70232,6961⟩,⟨70233,6961⟩,⟨71680,7095⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block26 : Chunk ⟨71680,7095⟩ ⟨79872,7824⟩ :=
  chunk [⟨71721,7101⟩,⟨71852,7111⟩,⟨71987,7126⟩,⟨71988,7126⟩,⟨73514,7257⟩,⟨73648,7272⟩,⟨73728,7281⟩,⟨73786,7285⟩,⟨73787,7285⟩,⟨75352,7424⟩,⟨75489,7435⟩,⟨75630,7451⟩,⟨75631,7451⟩,⟨75776,7465⟩,⟨77236,7585⟩,⟨77376,7602⟩,⟨77520,7615⟩,⟨77521,7616⟩,⟨77824,7649⟩,⟨79167,7759⟩,⟨79310,7772⟩,⟨79458,7787⟩,⟨79459,7787⟩,⟨79872,7824⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block27 : Chunk ⟨79872,7824⟩ ⟨88064,8548⟩ :=
  chunk [⟨81146,7942⟩,⟨81292,7954⟩,⟨81444,7968⟩,⟨81445,7968⟩,⟨81920,8009⟩,⟨83174,8119⟩,⟨83324,8134⟩,⟨83480,8151⟩,⟨83481,8151⟩,⟨83968,8187⟩,⟨85253,8302⟩,⟨85407,8312⟩,⟨85567,8326⟩,⟨85568,8326⟩,⟨86016,8363⟩,⟨87385,8483⟩,⟨87542,8498⟩,⟨87706,8518⟩,⟨87707,8518⟩,⟨88064,8548⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block28 : Chunk ⟨88064,8548⟩ ⟨96256,9271⟩ :=
  chunk [⟨89569,8674⟩,⟨89731,8688⟩,⟨89898,8703⟩,⟨89899,8704⟩,⟨90112,8727⟩,⟨91808,8870⟩,⟨91974,8886⟩,⟨92145,8898⟩,⟨92146,8898⟩,⟨92160,8899⟩,⟨94103,9078⟩,⟨94208,9087⟩,⟨94273,9092⟩,⟨94448,9110⟩,⟨94449,9110⟩,⟨96256,9271⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block29 : Chunk ⟨96256,9271⟩ ⟨104448,9971⟩ :=
  chunk [⟨96456,9288⟩,⟨96629,9303⟩,⟨96809,9320⟩,⟨96810,9320⟩,⟨98304,9439⟩,⟨98867,9488⟩,⟨99045,9509⟩,⟨99229,9525⟩,⟨99230,9525⟩,⟨100352,9618⟩,⟨101338,9704⟩,⟨101521,9722⟩,⟨101709,9739⟩,⟨101710,9739⟩,⟨102400,9805⟩,⟨103872,9920⟩,⟨104059,9940⟩,⟨104251,9957⟩,⟨104252,9957⟩,⟨104448,9971⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block30 : Chunk ⟨104448,9971⟩ ⟨112640,10674⟩ :=
  chunk [⟨106468,10150⟩,⟨106496,10151⟩,⟨106660,10163⟩,⟨106857,10183⟩,⟨106858,10183⟩,⟨108544,10324⟩,⟨109130,10375⟩,⟨109326,10393⟩,⟨109528,10412⟩,⟨109529,10412⟩,⟨110592,10499⟩,⟨111858,10608⟩,⟨112059,10622⟩,⟨112266,10645⟩,⟨112267,10645⟩,⟨112640,10674⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block31 : Chunk ⟨112640,10674⟩ ⟨120832,11371⟩ :=
  chunk [⟨114654,10842⟩,⟨114688,10846⟩,⟨114861,10863⟩,⟨115072,10878⟩,⟨115073,10878⟩,⟨116736,11021⟩,⟨117521,11089⟩,⟨117732,11108⟩,⟨117948,11129⟩,⟨117949,11129⟩,⟨118784,11196⟩,⟨120459,11338⟩,⟨120675,11355⟩,⟨120832,11371⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block32 : Chunk ⟨120832,11371⟩ ⟨129024,12079⟩ :=
  chunk [⟨120896,11378⟩,⟨120897,11378⟩,⟨122880,11554⟩,⟨123470,11602⟩,⟨123692,11623⟩,⟨123918,11642⟩,⟨123919,11642⟩,⟨124928,11729⟩,⟨126557,11869⟩,⟨126784,11888⟩,⟨126976,11900⟩,⟨127015,11901⟩,⟨127016,11901⟩,⟨129024,12079⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block33 : Chunk ⟨129024,12079⟩ ⟨137216,12777⟩ :=
  chunk [⟨129720,12139⟩,⟨129953,12156⟩,⟨130190,12175⟩,⟨130191,12175⟩,⟨131072,12251⟩,⟨132963,12411⟩,⟨133120,12425⟩,⟨133202,12432⟩,⟨133444,12453⟩,⟨133445,12453⟩,⟨135168,12589⟩,⟨136287,12689⟩,⟨136532,12718⟩,⟨136780,12741⟩,⟨136781,12741⟩,⟨137216,12777⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block34 : Chunk ⟨137216,12777⟩ ⟨145408,13452⟩ :=
  chunk [⟨139264,12941⟩,⟨139694,12981⟩,⟨139945,13004⟩,⟨140199,13024⟩,⟨140200,13024⟩,⟨141312,13125⟩,⟨143187,13276⟩,⟨143360,13289⟩,⟨143443,13294⟩,⟨143704,13320⟩,⟨143705,13320⟩,⟨145408,13452⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block35 : Chunk ⟨145408,13452⟩ ⟨153600,14159⟩ :=
  chunk [⟨146766,13570⟩,⟨147029,13593⟩,⟨147296,13616⟩,⟨147297,13616⟩,⟨147456,13631⟩,⟨149504,13807⟩,⟨150435,13888⟩,⟨150705,13907⟩,⟨150978,13930⟩,⟨150979,13931⟩,⟨151552,13982⟩,⟨153600,14159⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block36 : Chunk ⟨153600,14159⟩ ⟨161792,14835⟩ :=
  chunk [⟨154196,14206⟩,⟨154472,14229⟩,⟨154752,14252⟩,⟨154753,14253⟩,⟨155648,14327⟩,⟨157696,14497⟩,⟨158051,14526⟩,⟨158334,14545⟩,⟨158620,14571⟩,⟨158621,14572⟩,⟨159744,14662⟩,⟨161792,14835⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block37 : Chunk ⟨161792,14835⟩ ⟨169984,15495⟩ :=
  chunk [⟨162002,14852⟩,⟨162292,14872⟩,⟨162585,14893⟩,⟨162586,14893⟩,⟨163840,14999⟩,⟨165888,15167⟩,⟨166052,15178⟩,⟨166349,15199⟩,⟨166649,15224⟩,⟨166650,15224⟩,⟨167936,15334⟩,⟨169984,15495⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block38 : Chunk ⟨169984,15495⟩ ⟨178176,16173⟩ :=
  chunk [⟨170203,15513⟩,⟨170507,15543⟩,⟨170815,15570⟩,⟨170816,15570⟩,⟨172032,15670⟩,⟨174080,15843⟩,⟨174458,15872⟩,⟨174770,15899⟩,⟨175085,15924⟩,⟨175086,15924⟩,⟨176128,16003⟩,⟨178176,16173⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block39 : Chunk ⟨178176,16173⟩ ⟨186368,16869⟩ :=
  chunk [⟨178819,16231⟩,⟨179139,16260⟩,⟨179462,16289⟩,⟨179463,16289⟩,⟨180224,16357⟩,⟨182272,16519⟩,⟨183290,16601⟩,⟨183617,16636⟩,⟨183948,16657⟩,⟨183949,16658⟩,⟨184320,16690⟩,⟨186368,16869⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block40 : Chunk ⟨186368,16869⟩ ⟨194560,17536⟩ :=
  chunk [⟨187872,16990⟩,⟨188207,17015⟩,⟨188416,17032⟩,⟨188546,17043⟩,⟨188547,17043⟩,⟨190464,17200⟩,⟨192512,17369⟩,⟨192569,17374⟩,⟨192912,17406⟩,⟨193259,17435⟩,⟨193260,17435⟩,⟨194560,17536⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block41 : Chunk ⟨194560,17536⟩ ⟨202752,18205⟩ :=
  chunk [⟨196608,17704⟩,⟨197383,17772⟩,⟨197734,17798⟩,⟨198090,17828⟩,⟨198091,17829⟩,⟨198656,17877⟩,⟨200704,18038⟩,⟨202317,18171⟩,⟨202677,18198⟩,⟨202752,18205⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block42 : Chunk ⟨202752,18205⟩ ⟨210944,18889⟩ :=
  chunk [⟨203042,18230⟩,⟨203043,18230⟩,⟨204800,18367⟩,⟨206848,18535⟩,⟨207375,18579⟩,⟨207744,18615⟩,⟨208118,18644⟩,⟨208119,18644⟩,⟨208896,18710⟩,⟨210944,18889⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block43 : Chunk ⟨210944,18889⟩ ⟨219136,19541⟩ :=
  chunk [⟨212559,19013⟩,⟨212937,19042⟩,⟨212992,19045⟩,⟨213320,19075⟩,⟨213321,19075⟩,⟨215040,19213⟩,⟨217088,19370⟩,⟨217873,19435⟩,⟨218260,19464⟩,⟨218653,19497⟩,⟨218654,19497⟩,⟨219136,19541⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block44 : Chunk ⟨219136,19541⟩ ⟨227328,20206⟩ :=
  chunk [⟨221184,19709⟩,⟨223232,19876⟩,⟨223320,19888⟩,⟨223717,19918⟩,⟨224119,19947⟩,⟨224120,19947⟩,⟨225280,20043⟩,⟨227328,20206⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block45 : Chunk ⟨227328,20206⟩ ⟨235520,20870⟩ :=
  chunk [⟨228903,20340⟩,⟨229309,20375⟩,⟨229376,20379⟩,⟨229722,20411⟩,⟨229723,20411⟩,⟨231424,20552⟩,⟨233472,20709⟩,⟨234626,20799⟩,⟨235042,20837⟩,⟨235465,20865⟩,⟨235466,20865⟩,⟨235520,20870⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block46 : Chunk ⟨235520,20870⟩ ⟨243712,21527⟩ :=
  chunk [⟨237568,21022⟩,⟨239616,21191⟩,⟨240491,21261⟩,⟨240918,21296⟩,⟨241351,21332⟩,⟨241352,21332⟩,⟨241664,21359⟩,⟨243712,21527⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block47 : Chunk ⟨243712,21527⟩ ⟨251904,22196⟩ :=
  chunk [⟨245760,21695⟩,⟨246503,21750⟩,⟨246940,21793⟩,⟨247384,21823⟩,⟨247385,21823⟩,⟨247808,21859⟩,⟨249856,22031⟩,⟨251904,22196⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block48 : Chunk ⟨251904,22196⟩ ⟨260096,22845⟩ :=
  chunk [⟨252666,22253⟩,⟨253114,22288⟩,⟨253568,22321⟩,⟨253569,22321⟩,⟨253952,22358⟩,⟨256000,22525⟩,⟨258048,22678⟩,⟨258982,22759⟩,⟨259441,22792⟩,⟨259907,22830⟩,⟨259908,22830⟩,⟨260096,22845⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block49 : Chunk ⟨260096,22845⟩ ⟨268288,23509⟩ :=
  chunk [⟨262144,23000⟩,⟨264192,23168⟩,⟨265457,23266⟩,⟨265927,23305⟩,⟨266240,23332⟩,⟨266404,23345⟩,⟨266405,23345⟩,⟨268288,23509⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block50 : Chunk ⟨268288,23509⟩ ⟨276480,24162⟩ :=
  chunk [⟨270336,23672⟩,⟨272093,23812⟩,⟨272384,23841⟩,⟨272575,23856⟩,⟨273064,23893⟩,⟨273065,23893⟩,⟨274432,23992⟩,⟨276480,24162⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block51 : Chunk ⟨276480,24162⟩ ⟨284672,24812⟩ :=
  chunk [⟨278528,24318⟩,⟨278895,24353⟩,⟨279389,24384⟩,⟨279890,24425⟩,⟨279891,24425⟩,⟨280576,24477⟩,⟨282624,24651⟩,⟨284672,24812⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block52 : Chunk ⟨284672,24812⟩ ⟨292864,25454⟩ :=
  chunk [⟨285868,24912⟩,⟨286374,24940⟩,⟨286720,24973⟩,⟨286887,24986⟩,⟨286888,24986⟩,⟨288768,25120⟩,⟨290816,25293⟩,⟨292864,25454⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block53 : Chunk ⟨292864,25454⟩ ⟨301056,26086⟩ :=
  chunk [⟨293014,25463⟩,⟨293533,25500⟩,⟨294059,25538⟩,⟨294060,25538⟩,⟨294912,25607⟩,⟨296960,25768⟩,⟨299008,25919⟩,⟨300339,26024⟩,⟨300871,26071⟩,⟨301056,26086⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block54 : Chunk ⟨301056,26086⟩ ⟨309248,26741⟩ :=
  chunk [⟨301410,26114⟩,⟨301411,26114⟩,⟨303104,26248⟩,⟨305152,26424⟩,⟨307200,26588⟩,⟨307848,26636⟩,⟨308392,26674⟩,⟨308945,26717⟩,⟨308946,26717⟩,⟨309248,26741⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block55 : Chunk ⟨309248,26741⟩ ⟨317440,27393⟩ :=
  chunk [⟨311296,26899⟩,⟨313344,27063⟩,⟨315392,27223⟩,⟨315544,27237⟩,⟨316102,27282⟩,⟨316668,27328⟩,⟨316669,27328⟩,⟨317440,27393⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block56 : Chunk ⟨317440,27393⟩ ⟨325632,28057⟩ :=
  chunk [⟨319488,27566⟩,⟨321536,27730⟩,⟨323432,27879⟩,⟨323584,27891⟩,⟨324004,27919⟩,⟨324584,27967⟩,⟨324585,27967⟩,⟨325632,28057⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block57 : Chunk ⟨325632,28057⟩ ⟨333824,28709⟩ :=
  chunk [⟨327680,28223⟩,⟨329728,28384⟩,⟨331518,28524⟩,⟨331776,28546⟩,⟨332104,28573⟩,⟨332698,28616⟩,⟨332699,28617⟩,⟨333824,28709⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block58 : Chunk ⟨333824,28709⟩ ⟨342016,29343⟩ :=
  chunk [⟨335872,28865⟩,⟨337920,29032⟩,⟨339806,29170⟩,⟨339968,29181⟩,⟨340407,29215⟩,⟨341015,29266⟩,⟨341016,29266⟩,⟨342016,29343⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block59 : Chunk ⟨342016,29343⟩ ⟨350208,29990⟩ :=
  chunk [⟨344064,29504⟩,⟨346112,29664⟩,⟨348160,29828⟩,⟨348301,29841⟩,⟨348917,29889⟩,⟨349540,29940⟩,⟨349541,29940⟩,⟨350208,29990⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block60 : Chunk ⟨350208,29990⟩ ⟨358400,30632⟩ :=
  chunk [⟨352256,30152⟩,⟨354304,30317⟩,⟨356352,30480⟩,⟨357008,30523⟩,⟨357639,30571⟩,⟨358278,30622⟩,⟨358279,30623⟩,⟨358400,30632⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block61 : Chunk ⟨358400,30632⟩ ⟨366592,31269⟩ :=
  chunk [⟨360448,30789⟩,⟨362496,30948⟩,⟨364544,31107⟩,⟨365933,31215⟩,⟨366580,31269⟩,⟨366592,31269⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block62 : Chunk ⟨366592,31269⟩ ⟨374784,31884⟩ :=
  chunk [⟨367234,31324⟩,⟨367235,31324⟩,⟨368640,31431⟩,⟨370688,31577⟩,⟨372736,31725⟩,⟨374784,31884⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block63 : Chunk ⟨374784,31884⟩ ⟨382976,32520⟩ :=
  chunk [⟨375082,31910⟩,⟨375745,31971⟩,⟨376414,32017⟩,⟨376415,32017⟩,⟨376832,32055⟩,⟨378880,32206⟩,⟨380928,32366⟩,⟨382976,32520⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block64 : Chunk ⟨382976,32520⟩ ⟨391168,33163⟩ :=
  chunk [⟨384459,32640⟩,⟨385024,32683⟩,⟨385138,32693⟩,⟨385824,32747⟩,⟨385825,32747⟩,⟨387072,32844⟩,⟨389120,32995⟩,⟨391168,33163⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block65 : Chunk ⟨391168,33163⟩ ⟨399360,33807⟩ :=
  chunk [⟨393216,33335⟩,⟨394070,33405⟩,⟨394766,33457⟩,⟨395264,33498⟩,⟨395469,33514⟩,⟨395470,33514⟩,⟨397312,33647⟩,⟨399360,33807⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block66 : Chunk ⟨399360,33807⟩ ⟨407552,34414⟩ :=
  chunk [⟨401408,33961⟩,⟨403456,34111⟩,⟨403922,34145⟩,⟨404635,34202⟩,⟨405355,34251⟩,⟨405356,34251⟩,⟨405504,34262⟩,⟨407552,34414⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block67 : Chunk ⟨407552,34414⟩ ⟨415744,35060⟩ :=
  chunk [⟨409600,34579⟩,⟨411648,34741⟩,⟨413696,34891⟩,⟨414020,34914⟩,⟨414751,34979⟩,⟨415488,35035⟩,⟨415489,35036⟩,⟨415744,35060⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block68 : Chunk ⟨415744,35060⟩ ⟨423936,35693⟩ :=
  chunk [⟨417792,35213⟩,⟨419840,35381⟩,⟨421888,35531⟩,⟨423936,35693⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block69 : Chunk ⟨423936,35693⟩ ⟨432128,36329⟩ :=
  chunk [⟨424370,35731⟩,⟨425119,35788⟩,⟨425875,35844⟩,⟨425876,35844⟩,⟨425984,35851⟩,⟨428032,36005⟩,⟨430080,36168⟩,⟨432128,36329⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block70 : Chunk ⟨432128,36329⟩ ⟨440320,36964⟩ :=
  chunk [⟨434176,36493⟩,⟨434979,36564⟩,⟨435747,36628⟩,⟨436224,36663⟩,⟨436521,36684⟩,⟨436522,36684⟩,⟨438272,36809⟩,⟨440320,36964⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block71 : Chunk ⟨440320,36964⟩ ⟨448512,37591⟩ :=
  chunk [⟨442368,37126⟩,⟨444416,37297⟩,⟨445854,37406⟩,⟨446464,37450⟩,⟨446641,37460⟩,⟨447434,37514⟩,⟨447435,37514⟩,⟨448512,37591⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block72 : Chunk ⟨448512,37591⟩ ⟨456704,38219⟩ :=
  chunk [⟨450560,37757⟩,⟨452608,37914⟩,⟨454656,38057⟩,⟨456704,38219⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block73 : Chunk ⟨456704,38219⟩ ⟨464896,38827⟩ :=
  chunk [⟨457000,38238⟩,⟨457807,38303⟩,⟨458619,38357⟩,⟨458620,38357⟩,⟨458752,38368⟩,⟨460800,38516⟩,⟨462848,38666⟩,⟨464896,38827⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block74 : Chunk ⟨464896,38827⟩ ⟨473088,39464⟩ :=
  chunk [⟨466944,38980⟩,⟨468425,39100⟩,⟨468992,39151⟩,⟨469252,39167⟩,⟨470084,39229⟩,⟨470085,39229⟩,⟨471040,39311⟩,⟨473088,39464⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block75 : Chunk ⟨473088,39464⟩ ⟨481280,40108⟩ :=
  chunk [⟨475136,39627⟩,⟨477184,39792⟩,⟨479232,39949⟩,⟨480136,40020⟩,⟨480983,40081⟩,⟨481280,40108⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block76 : Chunk ⟨481280,40108⟩ ⟨489472,40724⟩ :=
  chunk [⟨481836,40148⟩,⟨481837,40149⟩,⟨483328,40264⟩,⟨485376,40406⟩,⟨487424,40558⟩,⟨489472,40724⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block77 : Chunk ⟨489472,40724⟩ ⟨497664,41357⟩ :=
  chunk [⟨491520,40883⟩,⟨492139,40933⟩,⟨493007,40988⟩,⟨493568,41035⟩,⟨493881,41060⟩,⟨493882,41060⟩,⟨495616,41202⟩,⟨497664,41357⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block78 : Chunk ⟨497664,41357⟩ ⟨505856,41983⟩ :=
  chunk [⟨499712,41519⟩,⟨501760,41674⟩,⟨503808,41817⟩,⟨504442,41867⟩,⟨505332,41941⟩,⟨505856,41983⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block79 : Chunk ⟨505856,41983⟩ ⟨514048,42596⟩ :=
  chunk [⟨506228,42006⟩,⟨506229,42006⟩,⟨507904,42132⟩,⟨509952,42288⟩,⟨512000,42445⟩,⟨514048,42596⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block80 : Chunk ⟨514048,42596⟩ ⟨522240,43237⟩ :=
  chunk [⟨516096,42745⟩,⟨517053,42826⟩,⟨517965,42903⟩,⟨518144,42919⟩,⟨518883,42976⟩,⟨518884,42976⟩,⟨520192,43073⟩,⟨522240,43237⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block81 : Chunk ⟨522240,43237⟩ ⟨530432,43860⟩ :=
  chunk [⟨524288,43390⟩,⟨526336,43548⟩,⟨528384,43703⟩,⟨529979,43822⟩,⟨530432,43860⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block82 : Chunk ⟨530432,43860⟩ ⟨538624,44474⟩ :=
  chunk [⟨530914,43900⟩,⟨531855,43962⟩,⟨531856,43962⟩,⟨532480,44011⟩,⟨534528,44164⟩,⟨536576,44319⟩,⟨538624,44474⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block83 : Chunk ⟨538624,44474⟩ ⟨546816,45078⟩ :=
  chunk [⟨540672,44622⟩,⟨542720,44778⟩,⟨543229,44818⟩,⟨544187,44897⟩,⟨544768,44930⟩,⟨545151,44961⟩,⟨545152,44961⟩,⟨546816,45078⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block84 : Chunk ⟨546816,45078⟩ ⟨555008,45704⟩ :=
  chunk [⟨548864,45235⟩,⟨550912,45393⟩,⟨552960,45544⟩,⟨555008,45704⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block85 : Chunk ⟨555008,45704⟩ ⟨563200,46320⟩ :=
  chunk [⟨556809,45834⟩,⟨557056,45858⟩,⟨557791,45909⟩,⟨558779,45978⟩,⟨558780,45978⟩,⟨559104,46002⟩,⟨561152,46170⟩,⟨563200,46320⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block86 : Chunk ⟨563200,46320⟩ ⟨571392,46932⟩ :=
  chunk [⟨565248,46463⟩,⟨567296,46614⟩,⟨569344,46769⟩,⟨570730,46883⟩,⟨571392,46932⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block87 : Chunk ⟨571392,46932⟩ ⟨579584,47555⟩ :=
  chunk [⟨571736,46954⟩,⟨572748,47039⟩,⟨572749,47040⟩,⟨573440,47088⟩,⟨575488,47239⟩,⟨577536,47401⟩,⟨579584,47555⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block88 : Chunk ⟨579584,47555⟩ ⟨587776,48192⟩ :=
  chunk [⟨581632,47711⟩,⟨583680,47869⟩,⟨584998,47962⟩,⟨585728,48018⟩,⟨586029,48045⟩,⟨587066,48130⟩,⟨587067,48130⟩,⟨587776,48192⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block89 : Chunk ⟨587776,48192⟩ ⟨595968,48800⟩ :=
  chunk [⟨589824,48340⟩,⟨591872,48482⟩,⟨593920,48640⟩,⟨595968,48800⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block90 : Chunk ⟨595968,48800⟩ ⟨604160,49414⟩ :=
  chunk [⟨598016,48954⟩,⟨599623,49070⟩,⟨600064,49101⟩,⟨600679,49149⟩,⟨601742,49225⟩,⟨601743,49225⟩,⟨602112,49258⟩,⟨604160,49414⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block91 : Chunk ⟨604160,49414⟩ ⟨612352,50037⟩ :=
  chunk [⟨606208,49569⟩,⟨608256,49719⟩,⟨610304,49878⟩,⟨612352,50037⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block92 : Chunk ⟨612352,50037⟩ ⟨620544,50653⟩ :=
  chunk [⟨614400,50185⟩,⟨614613,50199⟩,⟨615696,50281⟩,⟨616448,50345⟩,⟨616785,50372⟩,⟨616786,50372⟩,⟨618496,50505⟩,⟨620544,50653⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block93 : Chunk ⟨620544,50653⟩ ⟨628736,51245⟩ :=
  chunk [⟨622592,50805⟩,⟨624640,50958⟩,⟨626688,51101⟩,⟨628736,51245⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block94 : Chunk ⟨628736,51245⟩ ⟨636928,51863⟩ :=
  chunk [⟨629978,51339⟩,⟨630784,51392⟩,⟨631088,51412⟩,⟨632204,51503⟩,⟨632205,51503⟩,⟨632832,51552⟩,⟨634880,51709⟩,⟨636928,51863⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block95 : Chunk ⟨636928,51863⟩ ⟨645120,52458⟩ :=
  chunk [⟨638976,51999⟩,⟨641024,52151⟩,⟨643072,52297⟩,⟨645120,52458⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block96 : Chunk ⟨645120,52458⟩ ⟨653312,53068⟩ :=
  chunk [⟨645728,52502⟩,⟨646865,52581⟩,⟨647168,52609⟩,⟨648009,52675⟩,⟨648010,52675⟩,⟨649216,52763⟩,⟨651264,52915⟩,⟨653312,53068⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block97 : Chunk ⟨653312,53068⟩ ⟨661504,53684⟩ :=
  chunk [⟨655360,53228⟩,⟨657408,53371⟩,⟨659456,53520⟩,⟨661504,53684⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block98 : Chunk ⟨661504,53684⟩ ⟨669696,54286⟩ :=
  chunk [⟨661871,53703⟩,⟨663037,53795⟩,⟨663552,53828⟩,⟨664209,53885⟩,⟨664210,53885⟩,⟨665600,53995⟩,⟨667648,54141⟩,⟨669696,54286⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block99 : Chunk ⟨669696,54286⟩ ⟨677888,54892⟩ :=
  chunk [⟨671744,54439⟩,⟨673792,54600⟩,⟨675840,54748⟩,⟨677888,54892⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block100 : Chunk ⟨677888,54892⟩ ⟨686080,55515⟩ :=
  chunk [⟨678417,54929⟩,⟨679612,55027⟩,⟨679936,55056⟩,⟨680814,55125⟩,⟨680815,55125⟩,⟨681984,55215⟩,⟨684032,55362⟩,⟨686080,55515⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block101 : Chunk ⟨686080,55515⟩ ⟨694272,56122⟩ :=
  chunk [⟨688128,55672⟩,⟨690176,55825⟩,⟨692224,55969⟩,⟨694272,56122⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block102 : Chunk ⟨694272,56122⟩ ⟨702464,56728⟩ :=
  chunk [⟨695378,56212⟩,⟨696320,56277⟩,⟨696602,56298⟩,⟨697834,56397⟩,⟨697835,56397⟩,⟨698368,56432⟩,⟨700416,56576⟩,⟨702464,56728⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block103 : Chunk ⟨702464,56728⟩ ⟨710656,57356⟩ :=
  chunk [⟨704512,56884⟩,⟨706560,57041⟩,⟨708608,57205⟩,⟨710656,57356⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block104 : Chunk ⟨710656,57356⟩ ⟨718848,57946⟩ :=
  chunk [⟨712704,57510⟩,⟨712762,57513⟩,⟨714017,57605⟩,⟨714752,57649⟩,⟨715279,57693⟩,⟨715280,57693⟩,⟨716800,57808⟩,⟨718848,57946⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block105 : Chunk ⟨718848,57946⟩ ⟨727040,58567⟩ :=
  chunk [⟨720896,58096⟩,⟨722944,58253⟩,⟨724992,58417⟩,⟨727040,58567⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block106 : Chunk ⟨727040,58567⟩ ⟨735232,59175⟩ :=
  chunk [⟨729088,58720⟩,⟨730581,58823⟩,⟨731136,58865⟩,⟨731867,58923⟩,⟨733161,59017⟩,⟨733162,59017⟩,⟨733184,59019⟩,⟨735232,59175⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block107 : Chunk ⟨735232,59175⟩ ⟨743424,59778⟩ :=
  chunk [⟨737280,59323⟩,⟨739328,59479⟩,⟨741376,59627⟩,⟨743424,59778⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block108 : Chunk ⟨743424,59778⟩ ⟨751616,60357⟩ :=
  chunk [⟨745472,59906⟩,⟨747520,60053⟩,⟨748845,60154⟩,⟨749568,60209⟩,⟨750164,60253⟩,⟨751490,60350⟩,⟨751491,60350⟩,⟨751616,60357⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block109 : Chunk ⟨751616,60357⟩ ⟨759808,60966⟩ :=
  chunk [⟨753664,60509⟩,⟨755712,60669⟩,⟨757760,60807⟩,⟨759808,60966⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block110 : Chunk ⟨759808,60966⟩ ⟨768000,61582⟩ :=
  chunk [⟨761856,61124⟩,⟨763904,61273⟩,⟨765952,61432⟩,⟨767566,61553⟩,⟨768000,61582⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block111 : Chunk ⟨768000,61582⟩ ⟨776192,62186⟩ :=
  chunk [⟨768918,61653⟩,⟨770048,61737⟩,⟨770277,61756⟩,⟨770278,61756⟩,⟨772096,61892⟩,⟨774144,62044⟩,⟨776192,62186⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block112 : Chunk ⟨776192,62186⟩ ⟨784384,62794⟩ :=
  chunk [⟨778240,62336⟩,⟨780288,62487⟩,⟨782336,62648⟩,⟨784384,62794⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block113 : Chunk ⟨784384,62794⟩ ⟨792576,63402⟩ :=
  chunk [⟨786432,62946⟩,⟨786755,62967⟩,⟨788140,63070⟩,⟨788480,63100⟩,⟨789533,63174⟩,⟨789534,63174⟩,⟨790528,63247⟩,⟨792576,63402⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block114 : Chunk ⟨792576,63402⟩ ⟨800768,64020⟩ :=
  chunk [⟨794624,63560⟩,⟨796672,63707⟩,⟨798720,63864⟩,⟨800768,64020⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block115 : Chunk ⟨800768,64020⟩ ⟨808960,64601⟩ :=
  chunk [⟨802816,64162⟩,⟨804864,64307⟩,⟨806424,64432⟩,⟨806912,64459⟩,⟨807844,64525⟩,⟨808960,64601⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block116 : Chunk ⟨808960,64601⟩ ⟨817152,65210⟩ :=
  chunk [⟨809271,64626⟩,⟨809272,64626⟩,⟨811008,64761⟩,⟨813056,64907⟩,⟨815104,65057⟩,⟨817152,65210⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block117 : Chunk ⟨817152,65210⟩ ⟨825344,65826⟩ :=
  chunk [⟨819200,65348⟩,⟨821248,65511⟩,⟨823296,65668⟩,⟨825344,65826⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block118 : Chunk ⟨825344,65826⟩ ⟨833536,66433⟩ :=
  chunk [⟨826585,65920⟩,⟨827392,65978⟩,⟨828040,66028⟩,⟨829440,66119⟩,⟨829502,66124⟩,⟨829503,66124⟩,⟨831488,66270⟩,⟨833536,66433⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block119 : Chunk ⟨833536,66433⟩ ⟨841728,67013⟩ :=
  chunk [⟨835584,66570⟩,⟨837632,66719⟩,⟨839680,66867⟩,⟨841728,67013⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block120 : Chunk ⟨841728,67013⟩ ⟨849920,67610⟩ :=
  chunk [⟨843776,67166⟩,⟨845824,67312⟩,⟨847249,67420⟩,⟨847872,67463⟩,⟨848741,67525⟩,⟨849920,67610⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block121 : Chunk ⟨849920,67610⟩ ⟨858112,68209⟩ :=
  chunk [⟨850239,67637⟩,⟨850240,67637⟩,⟨851968,67763⟩,⟨854016,67904⟩,⟨856064,68052⟩,⟨858112,68209⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block122 : Chunk ⟨858112,68209⟩ ⟨866304,68818⟩ :=
  chunk [⟨860160,68356⟩,⟨862208,68511⟩,⟨864256,68662⟩,⟨866304,68818⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block123 : Chunk ⟨866304,68818⟩ ⟨874496,69410⟩ :=
  chunk [⟨868352,68970⟩,⟨868430,68976⟩,⟨869959,69093⟩,⟨870400,69126⟩,⟨871495,69199⟩,⟨871496,69199⟩,⟨872448,69274⟩,⟨874496,69410⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block124 : Chunk ⟨874496,69410⟩ ⟨882688,70021⟩ :=
  chunk [⟨876544,69571⟩,⟨878592,69713⟩,⟨880640,69872⟩,⟨882688,70021⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block125 : Chunk ⟨882688,70021⟩ ⟨890880,70612⟩ :=
  chunk [⟨884736,70169⟩,⟨886784,70322⟩,⟨888832,70474⟩,⟨890141,70566⟩,⟨890880,70612⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block126 : Chunk ⟨890880,70612⟩ ⟨899072,71217⟩ :=
  chunk [⟨891708,70679⟩,⟨892928,70767⟩,⟨893282,70797⟩,⟨893283,70797⟩,⟨894976,70917⟩,⟨897024,71065⟩,⟨899072,71217⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block127 : Chunk ⟨899072,71217⟩ ⟨907264,71806⟩ :=
  chunk [⟨901120,71357⟩,⟨903168,71501⟩,⟨905216,71654⟩,⟨907264,71806⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block128 : Chunk ⟨907264,71806⟩ ⟨915456,72399⟩ :=
  chunk [⟨909312,71971⟩,⟨911360,72123⟩,⟨912394,72194⟩,⟨913408,72262⟩,⟨914001,72294⟩,⟨915456,72399⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block129 : Chunk ⟨915456,72399⟩ ⟨923648,73004⟩ :=
  chunk [⟨915614,72411⟩,⟨915615,72411⟩,⟨917504,72547⟩,⟨919552,72702⟩,⟨921600,72848⟩,⟨923648,73004⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block130 : Chunk ⟨923648,73004⟩ ⟨931840,73597⟩ :=
  chunk [⟨925696,73166⟩,⟨927744,73309⟩,⟨929792,73460⟩,⟨931840,73597⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block131 : Chunk ⟨931840,73597⟩ ⟨940032,74191⟩ :=
  chunk [⟨933888,73747⟩,⟨935204,73853⟩,⟨935936,73903⟩,⟨936851,73966⟩,⟨937984,74046⟩,⟨938504,74086⟩,⟨938505,74086⟩,⟨940032,74191⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block132 : Chunk ⟨940032,74191⟩ ⟨948224,74782⟩ :=
  chunk [⟨942080,74349⟩,⟨944128,74495⟩,⟨946176,74640⟩,⟨948224,74782⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block133 : Chunk ⟨948224,74782⟩ ⟨956416,75372⟩ :=
  chunk [⟨950272,74928⟩,⟨952320,75080⟩,⟨954368,75224⟩,⟨956416,75372⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block134 : Chunk ⟨956416,75372⟩ ⟨964608,75964⟩ :=
  chunk [⟨958464,75507⟩,⟨958584,75519⟩,⟨960272,75638⟩,⟨960512,75652⟩,⟨961966,75770⟩,⟨961967,75770⟩,⟨962560,75810⟩,⟨964608,75964⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block135 : Chunk ⟨964608,75964⟩ ⟨972800,76565⟩ :=
  chunk [⟨966656,76114⟩,⟨968704,76258⟩,⟨970752,76401⟩,⟨972800,76565⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block136 : Chunk ⟨972800,76565⟩ ⟨980992,77133⟩ :=
  chunk [⟨974848,76708⟩,⟨976896,76856⟩,⟨978944,76999⟩,⟨980992,77133⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block137 : Chunk ⟨980992,77133⟩ ⟨989184,77715⟩ :=
  chunk [⟨982549,77244⟩,⟨983040,77279⟩,⟨984278,77365⟩,⟨985088,77426⟩,⟨986015,77495⟩,⟨986016,77495⟩,⟨987136,77584⟩,⟨989184,77715⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block138 : Chunk ⟨989184,77715⟩ ⟨997376,78314⟩ :=
  chunk [⟨991232,77869⟩,⟨993280,78013⟩,⟨995328,78155⟩,⟨997376,78314⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block139 : Chunk ⟨997376,78314⟩ ⟨1005568,78914⟩ :=
  chunk [⟨999424,78460⟩,⟨1001472,78613⟩,⟨1003520,78769⟩,⟨1005568,78914⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block140 : Chunk ⟨1005568,78914⟩ ⟨1013760,79519⟩ :=
  chunk [⟨1007112,79028⟩,⟨1007616,79063⟩,⟨1008885,79166⟩,⟨1009664,79230⟩,⟨1010665,79289⟩,⟨1010666,79289⟩,⟨1011712,79368⟩,⟨1013760,79519⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block141 : Chunk ⟨1013760,79519⟩ ⟨1021952,80120⟩ :=
  chunk [⟨1015808,79667⟩,⟨1017856,79818⟩,⟨1019904,79968⟩,⟨1021952,80120⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block142 : Chunk ⟨1021952,80120⟩ ⟨1030144,80715⟩ :=
  chunk [⟨1024000,80265⟩,⟨1026048,80418⟩,⟨1028096,80563⟩,⟨1030144,80715⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block143 : Chunk ⟨1030144,80715⟩ ⟨1038336,81297⟩ :=
  chunk [⟨1032192,80844⟩,⟨1032290,80850⟩,⟨1034107,80989⟩,⟨1034240,81003⟩,⟨1035931,81121⟩,⟨1035932,81121⟩,⟨1036288,81150⟩,⟨1038336,81297⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block144 : Chunk ⟨1038336,81297⟩ ⟨1046528,81880⟩ :=
  chunk [⟨1040384,81432⟩,⟨1042432,81587⟩,⟨1044480,81737⟩,⟨1046528,81880⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block145 : Chunk ⟨1046528,81880⟩ ⟨1054720,82460⟩ :=
  chunk [⟨1048575,82025⟩,⟨1048576,82025⟩,⟨1050624,82174⟩,⟨1052672,82314⟩,⟨1054720,82460⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block146 : Chunk ⟨1054720,82460⟩ ⟨1062912,83026⟩ :=
  chunk [⟨1056767,82604⟩,⟨1056768,82604⟩,⟨1058816,82753⟩,⟨1059959,82832⟩,⟨1060864,82894⟩,⟨1061829,82961⟩,⟨1061830,82961⟩,⟨1062912,83026⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block147 : Chunk ⟨1062912,83026⟩ ⟨1071104,83627⟩ :=
  chunk [⟨1064959,83184⟩,⟨1064960,83184⟩,⟨1067008,83326⟩,⟨1069056,83478⟩,⟨1071104,83627⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block148 : Chunk ⟨1071104,83627⟩ ⟨1079296,84213⟩ :=
  chunk [⟨1073151,83772⟩,⟨1073152,83772⟩,⟨1075200,83924⟩,⟨1077248,84073⟩,⟨1079296,84213⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block149 : Chunk ⟨1079296,84213⟩ ⟨1087488,84807⟩ :=
  chunk [⟨1081343,84379⟩,⟨1081344,84379⟩,⟨1083392,84523⟩,⟨1085440,84665⟩,⟨1086458,84738⟩,⟨1087488,84807⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block150 : Chunk ⟨1087488,84807⟩ ⟨1095680,85411⟩ :=
  chunk [⟨1088374,84868⟩,⟨1088375,84868⟩,⟨1089535,84953⟩,⟨1089536,84953⟩,⟨1091584,85102⟩,⟨1093632,85251⟩,⟨1095680,85411⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block151 : Chunk ⟨1095680,85411⟩ ⟨1103872,85995⟩ :=
  chunk [⟨1097727,85557⟩,⟨1097728,85557⟩,⟨1099776,85699⟩,⟨1101824,85846⟩,⟨1103872,85995⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block152 : Chunk ⟨1103872,85995⟩ ⟨1112064,86605⟩ :=
  chunk [⟨1105919,86152⟩,⟨1105920,86152⟩,⟨1107968,86298⟩,⟨1110016,86452⟩,⟨1112064,86605⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block153 : Chunk ⟨1112064,86605⟩ ⟨1120256,87181⟩ :=
  chunk [⟨1113619,86723⟩,⟨1114111,86756⟩,⟨1114112,86756⟩,⟨1115583,86867⟩,⟨1115584,86867⟩,⟨1116160,86901⟩,⟨1118208,87054⟩,⟨1120256,87181⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block154 : Chunk ⟨1120256,87181⟩ ⟨1128448,87764⟩ :=
  chunk [⟨1122303,87337⟩,⟨1122304,87337⟩,⟨1124352,87476⟩,⟨1126400,87616⟩,⟨1128448,87764⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block155 : Chunk ⟨1128448,87764⟩ ⟨1136640,88371⟩ :=
  chunk [⟨1130495,87917⟩,⟨1130496,87917⟩,⟨1132544,88067⟩,⟨1134592,88221⟩,⟨1136640,88371⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block156 : Chunk ⟨1136640,88371⟩ ⟨1144832,88938⟩ :=
  chunk [⟨1138687,88507⟩,⟨1138688,88507⟩,⟨1140736,88651⟩,⟨1141460,88710⟩,⟨1142784,88795⟩,⟨1143472,88845⟩,⟨1143473,88846⟩,⟨1144832,88938⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block157 : Chunk ⟨1144832,88938⟩ ⟨1153024,89522⟩ :=
  chunk [⟨1146879,89082⟩,⟨1146880,89082⟩,⟨1148928,89221⟩,⟨1150976,89378⟩,⟨1153024,89522⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block158 : Chunk ⟨1153024,89522⟩ ⟨1161216,90117⟩ :=
  chunk [⟨1155071,89667⟩,⟨1155072,89667⟩,⟨1157120,89820⟩,⟨1159168,89975⟩,⟨1161216,90117⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block159 : Chunk ⟨1161216,90117⟩ ⟨1169408,90726⟩ :=
  chunk [⟨1163263,90288⟩,⟨1163264,90288⟩,⟨1165312,90437⟩,⟨1167360,90580⟩,⟨1169408,90726⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block160 : Chunk ⟨1169408,90726⟩ ⟨1177600,91305⟩ :=
  chunk [⟨1169996,90764⟩,⟨1171455,90871⟩,⟨1171456,90871⟩,⟨1172058,90916⟩,⟨1172059,90916⟩,⟨1173504,91010⟩,⟨1175552,91155⟩,⟨1177600,91305⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block161 : Chunk ⟨1177600,91305⟩ ⟨1185792,91921⟩ :=
  chunk [⟨1179647,91465⟩,⟨1179648,91465⟩,⟨1181696,91620⟩,⟨1183744,91767⟩,⟨1185792,91921⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block162 : Chunk ⟨1185792,91921⟩ ⟨1193984,92514⟩ :=
  chunk [⟨1187839,92066⟩,⟨1187840,92066⟩,⟨1189888,92217⟩,⟨1191936,92361⟩,⟨1193984,92514⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block163 : Chunk ⟨1193984,92514⟩ ⟨1202176,93085⟩ :=
  chunk [⟨1196031,92654⟩,⟨1196032,92654⟩,⟨1198080,92800⟩,⟨1199246,92878⟩,⟨1200128,92943⟩,⟨1201359,93032⟩,⟨1201360,93032⟩,⟨1202176,93085⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block164 : Chunk ⟨1202176,93085⟩ ⟨1210368,93638⟩ :=
  chunk [⟨1204223,93230⟩,⟨1204224,93230⟩,⟨1206272,93364⟩,⟨1208320,93503⟩,⟨1210368,93638⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block165 : Chunk ⟨1210368,93638⟩ ⟨1218560,94247⟩ :=
  chunk [⟨1212415,93794⟩,⟨1212416,93794⟩,⟨1214464,93951⟩,⟨1216512,94092⟩,⟨1218560,94247⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block166 : Chunk ⟨1218560,94247⟩ ⟨1226752,94826⟩ :=
  chunk [⟨1220607,94388⟩,⟨1220608,94388⟩,⟨1222656,94529⟩,⟨1224704,94671⟩,⟨1226752,94826⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block167 : Chunk ⟨1226752,94826⟩ ⟨1234944,95385⟩ :=
  chunk [⟨1228799,94964⟩,⟨1228800,94964⟩,⟨1229227,94997⟩,⟨1230848,95106⟩,⟨1231393,95153⟩,⟨1231394,95153⟩,⟨1232896,95255⟩,⟨1234944,95385⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block168 : Chunk ⟨1234944,95385⟩ ⟨1243136,95960⟩ :=
  chunk [⟨1236991,95521⟩,⟨1236992,95521⟩,⟨1239040,95674⟩,⟨1241088,95821⟩,⟨1243136,95960⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block169 : Chunk ⟨1243136,95960⟩ ⟨1251328,96560⟩ :=
  chunk [⟨1245183,96113⟩,⟨1245184,96113⟩,⟨1247232,96259⟩,⟨1249280,96416⟩,⟨1251328,96560⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block170 : Chunk ⟨1251328,96560⟩ ⟨1259520,97147⟩ :=
  chunk [⟨1253375,96693⟩,⟨1253376,96693⟩,⟨1255424,96852⟩,⟨1257472,96996⟩,⟨1259520,97147⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block171 : Chunk ⟨1259520,97147⟩ ⟨1267712,97739⟩ :=
  chunk [⟨1259957,97180⟩,⟨1261567,97291⟩,⟨1261568,97291⟩,⟨1262177,97333⟩,⟨1262178,97333⟩,⟨1263616,97441⟩,⟨1265664,97588⟩,⟨1267712,97739⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block172 : Chunk ⟨1267712,97739⟩ ⟨1275904,98319⟩ :=
  chunk [⟨1269759,97887⟩,⟨1269760,97887⟩,⟨1271808,98038⟩,⟨1273856,98187⟩,⟨1275904,98319⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block173 : Chunk ⟨1275904,98319⟩ ⟨1284096,98898⟩ :=
  chunk [⟨1277951,98460⟩,⟨1277952,98460⟩,⟨1280000,98610⟩,⟨1282048,98751⟩,⟨1284096,98898⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block174 : Chunk ⟨1284096,98898⟩ ⟨1292288,99483⟩ :=
  chunk [⟨1286143,99045⟩,⟨1286144,99045⟩,⟨1288192,99203⟩,⟨1290240,99349⟩,⟨1291456,99431⟩,⟨1292288,99483⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block175 : Chunk ⟨1292288,99483⟩ ⟨1300480,100058⟩ :=
  chunk [⟨1293731,99582⟩,⟨1293732,99582⟩,⟨1294335,99627⟩,⟨1294336,99627⟩,⟨1296384,99767⟩,⟨1298432,99915⟩,⟨1300480,100058⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block176 : Chunk ⟨1300480,100058⟩ ⟨1308672,100635⟩ :=
  chunk [⟨1302527,100205⟩,⟨1302528,100205⟩,⟨1304576,100352⟩,⟨1306624,100493⟩,⟨1308672,100635⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block177 : Chunk ⟨1308672,100635⟩ ⟨1316864,101209⟩ :=
  chunk [⟨1310719,100786⟩,⟨1310720,100786⟩,⟨1312768,100929⟩,⟨1314816,101066⟩,⟨1316864,101209⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block178 : Chunk ⟨1316864,101209⟩ ⟨1325056,101806⟩ :=
  chunk [⟨1318911,101361⟩,⟨1318912,101361⟩,⟨1320960,101495⟩,⟨1323008,101663⟩,⟨1323742,101718⟩,⟨1325056,101806⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block179 : Chunk ⟨1325056,101806⟩ ⟨1333248,102375⟩ :=
  chunk [⟨1326074,101874⟩,⟨1326075,101874⟩,⟨1327103,101953⟩,⟨1327104,101953⟩,⟨1329152,102090⟩,⟨1331200,102222⟩,⟨1333248,102375⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block180 : Chunk ⟨1333248,102375⟩ ⟨1341440,102955⟩ :=
  chunk [⟨1335295,102512⟩,⟨1335296,102512⟩,⟨1337344,102659⟩,⟨1339392,102808⟩,⟨1341440,102955⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block181 : Chunk ⟨1341440,102955⟩ ⟨1349632,103520⟩ :=
  chunk [⟨1343487,103109⟩,⟨1343488,103109⟩,⟨1345536,103247⟩,⟨1347584,103388⟩,⟨1349632,103520⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block182 : Chunk ⟨1349632,103520⟩ ⟨1357824,104104⟩ :=
  chunk [⟨1351679,103670⟩,⟨1351680,103670⟩,⟨1353728,103812⟩,⟨1355776,103960⟩,⟨1356835,104045⟩,⟨1357824,104104⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block183 : Chunk ⟨1357824,104104⟩ ⟨1366016,104682⟩ :=
  chunk [⟨1359225,104204⟩,⟨1359226,104204⟩,⟨1359871,104248⟩,⟨1359872,104248⟩,⟨1361920,104396⟩,⟨1363968,104543⟩,⟨1366016,104682⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block184 : Chunk ⟨1366016,104682⟩ ⟨1374208,105256⟩ :=
  chunk [⟨1368063,104826⟩,⟨1368064,104826⟩,⟨1370112,104978⟩,⟨1372160,105118⟩,⟨1374208,105256⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block185 : Chunk ⟨1374208,105256⟩ ⟨1382400,105862⟩ :=
  chunk [⟨1376255,105407⟩,⟨1376256,105407⟩,⟨1378304,105564⟩,⟨1380352,105715⟩,⟨1382400,105862⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block186 : Chunk ⟨1382400,105862⟩ ⟨1390592,106425⟩ :=
  chunk [⟨1384447,105991⟩,⟨1384448,105991⟩,⟨1386496,106144⟩,⟨1388544,106286⟩,⟨1390592,106425⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block187 : Chunk ⟨1390592,106425⟩ ⟨1398784,107033⟩ :=
  chunk [⟨1390756,106439⟩,⟨1392639,106565⟩,⟨1392640,106565⟩,⟨1393205,106605⟩,⟨1393206,106605⟩,⟨1394688,106714⟩,⟨1396736,106870⟩,⟨1398784,107033⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block188 : Chunk ⟨1398784,107033⟩ ⟨1406976,107590⟩ :=
  chunk [⟨1400831,107179⟩,⟨1400832,107179⟩,⟨1402880,107316⟩,⟨1404928,107454⟩,⟨1406976,107590⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block189 : Chunk ⟨1406976,107590⟩ ⟨1415168,108163⟩ :=
  chunk [⟨1409023,107738⟩,⟨1409024,107738⟩,⟨1411072,107886⟩,⟨1413120,108040⟩,⟨1415168,108163⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block190 : Chunk ⟨1415168,108163⟩ ⟨1423360,108720⟩ :=
  chunk [⟨1417215,108293⟩,⟨1417216,108293⟩,⟨1419264,108435⟩,⟨1421312,108580⟩,⟨1423360,108720⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block191 : Chunk ⟨1423360,108720⟩ ⟨1431552,109316⟩ :=
  chunk [⟨1425407,108870⟩,⟨1425408,108870⟩,⟨1425524,108880⟩,⟨1427456,109026⟩,⟨1428035,109067⟩,⟨1428036,109067⟩,⟨1429504,109162⟩,⟨1431552,109316⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block192 : Chunk ⟨1431552,109316⟩ ⟨1439744,109913⟩ :=
  chunk [⟨1433599,109464⟩,⟨1433600,109464⟩,⟨1435648,109623⟩,⟨1437696,109764⟩,⟨1439744,109913⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block193 : Chunk ⟨1439744,109913⟩ ⟨1447936,110489⟩ :=
  chunk [⟨1441791,110056⟩,⟨1441792,110056⟩,⟨1443840,110195⟩,⟨1445888,110337⟩,⟨1447936,110489⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block194 : Chunk ⟨1447936,110489⟩ ⟨1456128,111078⟩ :=
  chunk [⟨1449983,110630⟩,⟨1449984,110630⟩,⟨1452032,110769⟩,⟨1454080,110918⟩,⟨1456128,111078⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block195 : Chunk ⟨1456128,111078⟩ ⟨1464320,111652⟩ :=
  chunk [⟨1458175,111213⟩,⟨1458176,111213⟩,⟨1460224,111353⟩,⟨1461162,111414⟩,⟨1462272,111505⟩,⟨1463735,111607⟩,⟨1463736,111607⟩,⟨1464320,111652⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block196 : Chunk ⟨1464320,111652⟩ ⟨1472512,112216⟩ :=
  chunk [⟨1466367,111800⟩,⟨1466368,111800⟩,⟨1468416,111928⟩,⟨1470464,112075⟩,⟨1472512,112216⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block197 : Chunk ⟨1472512,112216⟩ ⟨1480704,112802⟩ :=
  chunk [⟨1474559,112363⟩,⟨1474560,112363⟩,⟨1476608,112491⟩,⟨1478656,112648⟩,⟨1480704,112802⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block198 : Chunk ⟨1480704,112802⟩ ⟨1488896,113371⟩ :=
  chunk [⟨1482751,112944⟩,⟨1482752,112944⟩,⟨1484800,113094⟩,⟨1486848,113231⟩,⟨1488896,113371⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block199 : Chunk ⟨1488896,113371⟩ ⟨1497088,113967⟩ :=
  chunk [⟨1490943,113528⟩,⟨1490944,113528⟩,⟨1492992,113674⟩,⟨1495040,113827⟩,⟨1497088,113967⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block200 : Chunk ⟨1497088,113967⟩ ⟨1505280,114552⟩ :=
  chunk [⟨1497691,114009⟩,⟨1499135,114100⟩,⟨1499136,114100⟩,⟨1500328,114178⟩,⟨1500329,114178⟩,⟨1501184,114246⟩,⟨1503232,114390⟩,⟨1505280,114552⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block201 : Chunk ⟨1505280,114552⟩ ⟨1513472,115136⟩ :=
  chunk [⟨1507327,114700⟩,⟨1507328,114700⟩,⟨1509376,114843⟩,⟨1511424,114992⟩,⟨1513472,115136⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block202 : Chunk ⟨1513472,115136⟩ ⟨1521664,115700⟩ :=
  chunk [⟨1515519,115273⟩,⟨1515520,115273⟩,⟨1517568,115420⟩,⟨1519616,115562⟩,⟨1521664,115700⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block203 : Chunk ⟨1521664,115700⟩ ⟨1529856,116267⟩ :=
  chunk [⟨1523711,115842⟩,⟨1523712,115842⟩,⟨1525760,115990⟩,⟨1527808,116124⟩,⟨1529856,116267⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block204 : Chunk ⟨1529856,116267⟩ ⟨1538048,116830⟩ :=
  chunk [⟨1531903,116400⟩,⟨1531904,116400⟩,⟨1533952,116537⟩,⟨1535133,116617⟩,⟨1536000,116684⟩,⟨1537836,116812⟩,⟨1537837,116812⟩,⟨1538048,116830⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block205 : Chunk ⟨1538048,116830⟩ ⟨1546240,117393⟩ :=
  chunk [⟨1540095,116973⟩,⟨1540096,116973⟩,⟨1542144,117120⟩,⟨1544192,117251⟩,⟨1546240,117393⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block206 : Chunk ⟨1546240,117393⟩ ⟨1554432,117972⟩ :=
  chunk [⟨1548287,117542⟩,⟨1548288,117542⟩,⟨1550336,117689⟩,⟨1552384,117826⟩,⟨1554432,117972⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block207 : Chunk ⟨1554432,117972⟩ ⟨1562624,118547⟩ :=
  chunk [⟨1556479,118120⟩,⟨1556480,118120⟩,⟨1558528,118263⟩,⟨1560576,118415⟩,⟨1562624,118547⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block208 : Chunk ⟨1562624,118547⟩ ⟨1570816,119113⟩ :=
  chunk [⟨1564671,118688⟩,⟨1564672,118688⟩,⟨1566720,118834⟩,⟨1568768,118973⟩,⟨1570816,119113⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block209 : Chunk ⟨1570816,119113⟩ ⟨1579008,119686⟩ :=
  chunk [⟨1572863,119268⟩,⟨1572864,119268⟩,⟨1573511,119308⟩,⟨1574912,119408⟩,⟨1576281,119503⟩,⟨1576282,119503⟩,⟨1576960,119553⟩,⟨1579008,119686⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block210 : Chunk ⟨1579008,119686⟩ ⟨1587200,120246⟩ :=
  chunk [⟨1581055,119833⟩,⟨1581056,119833⟩,⟨1583104,119968⟩,⟨1585152,120114⟩,⟨1587200,120246⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block211 : Chunk ⟨1587200,120246⟩ ⟨1595392,120819⟩ :=
  chunk [⟨1589247,120390⟩,⟨1589248,120390⟩,⟨1591296,120535⟩,⟨1593344,120669⟩,⟨1595392,120819⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block212 : Chunk ⟨1595392,120819⟩ ⟨1603584,121401⟩ :=
  chunk [⟨1597439,120955⟩,⟨1597440,120955⟩,⟨1599488,121097⟩,⟨1601536,121241⟩,⟨1603584,121401⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block213 : Chunk ⟨1603584,121401⟩ ⟨1611776,121979⟩ :=
  chunk [⟨1605631,121550⟩,⟨1605632,121550⟩,⟨1607680,121693⟩,⟨1609728,121827⟩,⟨1611776,121979⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block214 : Chunk ⟨1611776,121979⟩ ⟨1619968,122538⟩ :=
  chunk [⟨1612849,122046⟩,⟨1613823,122106⟩,⟨1613824,122106⟩,⟨1615688,122237⟩,⟨1615689,122237⟩,⟨1615872,122252⟩,⟨1617920,122387⟩,⟨1619968,122538⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block215 : Chunk ⟨1619968,122538⟩ ⟨1628160,123122⟩ :=
  chunk [⟨1622015,122682⟩,⟨1622016,122682⟩,⟨1624064,122822⟩,⟨1626112,122968⟩,⟨1628160,123122⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block216 : Chunk ⟨1628160,123122⟩ ⟨1636352,123710⟩ :=
  chunk [⟨1630207,123265⟩,⟨1630208,123265⟩,⟨1632256,123407⟩,⟨1634304,123563⟩,⟨1636352,123710⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block217 : Chunk ⟨1636352,123710⟩ ⟨1644544,124255⟩ :=
  chunk [⟨1638399,123841⟩,⟨1638400,123841⟩,⟨1640448,123971⟩,⟨1642496,124107⟩,⟨1644544,124255⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block218 : Chunk ⟨1644544,124255⟩ ⟨1652736,124818⟩ :=
  chunk [⟨1646591,124403⟩,⟨1646592,124403⟩,⟨1648640,124540⟩,⟨1650688,124690⟩,⟨1652736,124818⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block219 : Chunk ⟨1652736,124818⟩ ⟨1660928,125399⟩ :=
  chunk [⟨1653170,124859⟩,⟨1654783,124972⟩,⟨1654784,124972⟩,⟨1656080,125073⟩,⟨1656081,125073⟩,⟨1656832,125124⟩,⟨1658880,125261⟩,⟨1660928,125399⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block220 : Chunk ⟨1660928,125399⟩ ⟨1669120,125979⟩ :=
  chunk [⟨1662975,125545⟩,⟨1662976,125545⟩,⟨1665024,125672⟩,⟨1667072,125825⟩,⟨1669120,125979⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block221 : Chunk ⟨1669120,125979⟩ ⟨1677312,126556⟩ :=
  chunk [⟨1671167,126129⟩,⟨1671168,126129⟩,⟨1673216,126262⟩,⟨1675264,126411⟩,⟨1677312,126556⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block222 : Chunk ⟨1677312,126556⟩ ⟨1685504,127123⟩ :=
  chunk [⟨1679359,126711⟩,⟨1679360,126711⟩,⟨1681408,126853⟩,⟨1683456,126986⟩,⟨1685504,127123⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block223 : Chunk ⟨1685504,127123⟩ ⟨1693696,127692⟩ :=
  chunk [⟨1687551,127265⟩,⟨1687552,127265⟩,⟨1689600,127400⟩,⟨1691648,127546⟩,⟨1693696,127692⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block224 : Chunk ⟨1693696,127692⟩ ⟨1701888,128282⟩ :=
  chunk [⟨1694499,127747⟩,⟨1695743,127829⟩,⟨1695744,127829⟩,⟨1697482,127955⟩,⟨1697483,127955⟩,⟨1697792,127976⟩,⟨1699840,128130⟩,⟨1701888,128282⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block225 : Chunk ⟨1701888,128282⟩ ⟨1710080,128841⟩ :=
  chunk [⟨1703935,128413⟩,⟨1703936,128413⟩,⟨1705984,128554⟩,⟨1708032,128697⟩,⟨1710080,128841⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block226 : Chunk ⟨1710080,128841⟩ ⟨1718272,129399⟩ :=
  chunk [⟨1712127,128981⟩,⟨1712128,128981⟩,⟨1714176,129117⟩,⟨1716224,129262⟩,⟨1718272,129399⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block227 : Chunk ⟨1718272,129399⟩ ⟨1726464,129964⟩ :=
  chunk [⟨1720319,129549⟩,⟨1720320,129549⟩,⟨1722368,129689⟩,⟨1724416,129816⟩,⟨1726464,129964⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block228 : Chunk ⟨1726464,129964⟩ ⟨1734656,130527⟩ :=
  chunk [⟨1728511,130109⟩,⟨1728512,130109⟩,⟨1730560,130245⟩,⟨1732608,130386⟩,⟨1734656,130527⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block229 : Chunk ⟨1734656,130527⟩ ⟨1742848,131094⟩ :=
  chunk [⟨1736703,130666⟩,⟨1736704,130666⟩,⟨1736861,130677⟩,⟨1738752,130806⟩,⟨1739919,130897⟩,⟨1739920,130897⟩,⟨1740800,130960⟩,⟨1742848,131094⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block230 : Chunk ⟨1742848,131094⟩ ⟨1751040,131684⟩ :=
  chunk [⟨1744895,131235⟩,⟨1744896,131235⟩,⟨1746944,131380⟩,⟨1748992,131526⟩,⟨1751040,131684⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block231 : Chunk ⟨1751040,131684⟩ ⟨1759232,132245⟩ :=
  chunk [⟨1753087,131836⟩,⟨1753088,131836⟩,⟨1755136,131973⟩,⟨1757184,132109⟩,⟨1759232,132245⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block232 : Chunk ⟨1759232,132245⟩ ⟨1767424,132790⟩ :=
  chunk [⟨1761279,132369⟩,⟨1761280,132369⟩,⟨1763328,132503⟩,⟨1765376,132647⟩,⟨1767424,132790⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block233 : Chunk ⟨1767424,132790⟩ ⟨1775616,133364⟩ :=
  chunk [⟨1769471,132937⟩,⟨1769472,132937⟩,⟨1771520,133080⟩,⟨1773568,133210⟩,⟨1775616,133364⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block234 : Chunk ⟨1775616,133364⟩ ⟨1783808,133946⟩ :=
  chunk [⟨1777663,133500⟩,⟨1777664,133500⟩,⟨1779712,133655⟩,⟨1780282,133694⟩,⟨1781760,133800⟩,⟨1783417,133915⟩,⟨1783418,133915⟩,⟨1783808,133946⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block235 : Chunk ⟨1783808,133946⟩ ⟨1792000,134505⟩ :=
  chunk [⟨1785855,134085⟩,⟨1785856,134085⟩,⟨1787904,134228⟩,⟨1789952,134354⟩,⟨1792000,134505⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block236 : Chunk ⟨1792000,134505⟩ ⟨1800192,135086⟩ :=
  chunk [⟨1794047,134650⟩,⟨1794048,134650⟩,⟨1796096,134798⟩,⟨1798144,134930⟩,⟨1800192,135086⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block237 : Chunk ⟨1800192,135086⟩ ⟨1808384,135655⟩ :=
  chunk [⟨1802239,135227⟩,⟨1802240,135227⟩,⟨1804288,135358⟩,⟨1806336,135510⟩,⟨1808384,135655⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block238 : Chunk ⟨1808384,135655⟩ ⟨1816576,136231⟩ :=
  chunk [⟨1810431,135805⟩,⟨1810432,135805⟩,⟨1812480,135946⟩,⟨1814528,136082⟩,⟨1816576,136231⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block239 : Chunk ⟨1816576,136231⟩ ⟨1824768,136793⟩ :=
  chunk [⟨1818623,136361⟩,⟨1818624,136361⟩,⟨1820672,136500⟩,⟨1822720,136639⟩,⟨1824768,136793⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block240 : Chunk ⟨1824768,136793⟩ ⟨1832960,137378⟩ :=
  chunk [⟨1824789,136794⟩,⟨1826815,136942⟩,⟨1826816,136942⟩,⟨1828002,137024⟩,⟨1828003,137025⟩,⟨1828864,137090⟩,⟨1830912,137232⟩,⟨1832960,137378⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block241 : Chunk ⟨1832960,137378⟩ ⟨1841152,137916⟩ :=
  chunk [⟨1835007,137524⟩,⟨1835008,137524⟩,⟨1837056,137647⟩,⟨1839104,137778⟩,⟨1841152,137916⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block242 : Chunk ⟨1841152,137916⟩ ⟨1849344,138500⟩ :=
  chunk [⟨1843199,138069⟩,⟨1843200,138069⟩,⟨1845248,138212⟩,⟨1847296,138350⟩,⟨1849344,138500⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block243 : Chunk ⟨1849344,138500⟩ ⟨1857536,139076⟩ :=
  chunk [⟨1851391,138630⟩,⟨1851392,138630⟩,⟨1853440,138775⟩,⟨1855488,138931⟩,⟨1857536,139076⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block244 : Chunk ⟨1857536,139076⟩ ⟨1865728,139658⟩ :=
  chunk [⟨1859583,139223⟩,⟨1859584,139223⟩,⟨1861632,139363⟩,⟨1863680,139508⟩,⟨1865728,139658⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block245 : Chunk ⟨1865728,139658⟩ ⟨1873920,140221⟩ :=
  chunk [⟨1867775,139802⟩,⟨1867776,139802⟩,⟨1869824,139943⟩,⟨1870409,139983⟩,⟨1871872,140085⟩,⟨1873702,140211⟩,⟨1873703,140211⟩,⟨1873920,140221⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block246 : Chunk ⟨1873920,140221⟩ ⟨1882112,140797⟩ :=
  chunk [⟨1875967,140360⟩,⟨1875968,140360⟩,⟨1878016,140506⟩,⟨1880064,140644⟩,⟨1882112,140797⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block247 : Chunk ⟨1882112,140797⟩ ⟨1890304,141363⟩ :=
  chunk [⟨1884159,140930⟩,⟨1884160,140930⟩,⟨1886208,141075⟩,⟨1888256,141218⟩,⟨1890304,141363⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block248 : Chunk ⟨1890304,141363⟩ ⟨1898496,141931⟩ :=
  chunk [⟨1892351,141504⟩,⟨1892352,141504⟩,⟨1894400,141656⟩,⟨1896448,141794⟩,⟨1898496,141931⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block249 : Chunk ⟨1898496,141931⟩ ⟨1906688,142478⟩ :=
  chunk [⟨1900543,142071⟩,⟨1900544,142071⟩,⟨1902592,142203⟩,⟨1904640,142341⟩,⟨1906688,142478⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block250 : Chunk ⟨1906688,142478⟩ ⟨1914880,143062⟩ :=
  chunk [⟨1908735,142626⟩,⟨1908736,142626⟩,⟨1910784,142771⟩,⟨1912832,142919⟩,⟨1914880,143062⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block251 : Chunk ⟨1914880,143062⟩ ⟨1923072,143622⟩ :=
  chunk [⟨1916927,143210⟩,⟨1916928,143210⟩,⟨1917169,143226⟩,⟨1918976,143353⟩,⟨1920544,143452⟩,⟨1920545,143452⟩,⟨1921024,143489⟩,⟨1923072,143622⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block252 : Chunk ⟨1923072,143622⟩ ⟨1931264,144206⟩ :=
  chunk [⟨1925119,143764⟩,⟨1925120,143764⟩,⟨1927168,143918⟩,⟨1929216,144066⟩,⟨1931264,144206⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block253 : Chunk ⟨1931264,144206⟩ ⟨1939456,144767⟩ :=
  chunk [⟨1933311,144348⟩,⟨1933312,144348⟩,⟨1935360,144487⟩,⟨1937408,144622⟩,⟨1939456,144767⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block254 : Chunk ⟨1939456,144767⟩ ⟨1947648,145350⟩ :=
  chunk [⟨1941503,144917⟩,⟨1941504,144917⟩,⟨1943552,145059⟩,⟨1945600,145200⟩,⟨1947648,145350⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block255 : Chunk ⟨1947648,145350⟩ ⟨1955840,145914⟩ :=
  chunk [⟨1949695,145481⟩,⟨1949696,145481⟩,⟨1951744,145620⟩,⟨1953792,145760⟩,⟨1955840,145914⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block256 : Chunk ⟨1955840,145914⟩ ⟨1964032,146465⟩ :=
  chunk [⟨1957887,146045⟩,⟨1957888,146045⟩,⟨1959936,146180⟩,⟨1961984,146330⟩,⟨1964032,146465⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block257 : Chunk ⟨1964032,146465⟩ ⟨1972224,147001⟩ :=
  chunk [⟨1965098,146535⟩,⟨1966079,146605⟩,⟨1966080,146605⟩,⟨1968128,146737⟩,⟨1968557,146768⟩,⟨1968558,146768⟩,⟨1970176,146867⟩,⟨1972224,147001⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block258 : Chunk ⟨1972224,147001⟩ ⟨1980416,147566⟩ :=
  chunk [⟨1974271,147139⟩,⟨1974272,147139⟩,⟨1976320,147267⟩,⟨1978368,147415⟩,⟨1980416,147566⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block259 : Chunk ⟨1980416,147566⟩ ⟨1988608,148136⟩ :=
  chunk [⟨1982463,147705⟩,⟨1982464,147705⟩,⟨1984512,147857⟩,⟨1986560,147989⟩,⟨1988608,148136⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block260 : Chunk ⟨1988608,148136⟩ ⟨1996800,148707⟩ :=
  chunk [⟨1990655,148272⟩,⟨1990656,148272⟩,⟨1992704,148414⟩,⟨1994752,148557⟩,⟨1996800,148707⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block261 : Chunk ⟨1996800,148707⟩ ⟨2004992,149276⟩ :=
  chunk [⟨1998847,148858⟩,⟨1998848,148858⟩,⟨2000896,148993⟩,⟨2002944,149135⟩,⟨2004992,149276⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block262 : Chunk ⟨2004992,149276⟩ ⟨2013184,149849⟩ :=
  chunk [⟨2007039,149417⟩,⟨2007040,149417⟩,⟨2009088,149573⟩,⟨2011136,149712⟩,⟨2013184,149849⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block263 : Chunk ⟨2013184,149849⟩ ⟨2021376,150424⟩ :=
  chunk [⟨2014225,149930⟩,⟨2015231,150005⟩,⟨2015232,150005⟩,⟨2017280,150142⟩,⟨2017770,150177⟩,⟨2017771,150177⟩,⟨2019328,150284⟩,⟨2021376,150424⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block264 : Chunk ⟨2021376,150424⟩ ⟨2029568,150990⟩ :=
  chunk [⟨2023423,150571⟩,⟨2023424,150571⟩,⟨2025472,150698⟩,⟨2027520,150843⟩,⟨2029568,150990⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block265 : Chunk ⟨2029568,150990⟩ ⟨2037760,151561⟩ :=
  chunk [⟨2031615,151128⟩,⟨2031616,151128⟩,⟨2033664,151283⟩,⟨2035712,151423⟩,⟨2037760,151561⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block266 : Chunk ⟨2037760,151561⟩ ⟨2045952,152115⟩ :=
  chunk [⟨2039807,151693⟩,⟨2039808,151693⟩,⟨2041856,151831⟩,⟨2043904,151982⟩,⟨2045952,152115⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block267 : Chunk ⟨2045952,152115⟩ ⟨2054144,152666⟩ :=
  chunk [⟨2047999,152252⟩,⟨2048000,152252⟩,⟨2050048,152386⟩,⟨2052096,152526⟩,⟨2054144,152666⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block268 : Chunk ⟨2054144,152666⟩ ⟨2062336,153233⟩ :=
  chunk [⟨2056191,152798⟩,⟨2056192,152798⟩,⟨2058240,152954⟩,⟨2060288,153099⟩,⟨2062336,153233⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block269 : Chunk ⟨2062336,153233⟩ ⟨2070528,153807⟩ :=
  chunk [⟨2064383,153384⟩,⟨2064384,153384⟩,⟨2064580,153399⟩,⟨2066432,153520⟩,⟨2068214,153640⟩,⟨2068215,153640⟩,⟨2068480,153659⟩,⟨2070528,153807⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block270 : Chunk ⟨2070528,153807⟩ ⟨2078720,154350⟩ :=
  chunk [⟨2072575,153947⟩,⟨2072576,153947⟩,⟨2074624,154081⟩,⟨2076672,154214⟩,⟨2078720,154350⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block271 : Chunk ⟨2078720,154350⟩ ⟨2086912,154914⟩ :=
  chunk [⟨2080767,154499⟩,⟨2080768,154499⟩,⟨2082816,154628⟩,⟨2084864,154765⟩,⟨2086912,154914⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block272 : Chunk ⟨2086912,154914⟩ ⟨2095104,155472⟩ :=
  chunk [⟨2088959,155064⟩,⟨2088960,155064⟩,⟨2091008,155196⟩,⟨2093056,155341⟩,⟨2095104,155472⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block273 : Chunk ⟨2095104,155472⟩ ⟨2103296,156039⟩ :=
  chunk [⟨2097151,155611⟩,⟨2097152,155611⟩,⟨2099200,155750⟩,⟨2101248,155899⟩,⟨2103296,156039⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block274 : Chunk ⟨2103296,156039⟩ ⟨2111488,156607⟩ :=
  chunk [⟨2105344,156180⟩,⟨2107392,156329⟩,⟨2109440,156467⟩,⟨2111488,156607⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block275 : Chunk ⟨2111488,156607⟩ ⟨2119680,157168⟩ :=
  chunk [⟨2113536,156742⟩,⟨2115584,156888⟩,⟨2117632,157032⟩,⟨2119680,157168⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block276 : Chunk ⟨2119680,157168⟩ ⟨2127872,157725⟩ :=
  chunk [⟨2119919,157182⟩,⟨2119920,157182⟩,⟨2121728,157299⟩,⟨2123776,157442⟩,⟨2125824,157581⟩,⟨2127872,157725⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block277 : Chunk ⟨2127872,157725⟩ ⟨2136064,158283⟩ :=
  chunk [⟨2129920,157880⟩,⟨2131968,158009⟩,⟨2134016,158150⟩,⟨2136064,158283⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block278 : Chunk ⟨2136064,158283⟩ ⟨2144256,158859⟩ :=
  chunk [⟨2138112,158433⟩,⟨2140160,158570⟩,⟨2142208,158715⟩,⟨2144256,158859⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block279 : Chunk ⟨2144256,158859⟩ ⟨2152448,159417⟩ :=
  chunk [⟨2146304,159005⟩,⟨2148352,159139⟩,⟨2150400,159272⟩,⟨2152448,159417⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block280 : Chunk ⟨2152448,159417⟩ ⟨2160640,160005⟩ :=
  chunk [⟨2154496,159557⟩,⟨2156544,159705⟩,⟨2158592,159859⟩,⟨2160640,160005⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block281 : Chunk ⟨2160640,160005⟩ ⟨2168832,160555⟩ :=
  chunk [⟨2162688,160144⟩,⟨2164736,160280⟩,⟨2166784,160409⟩,⟨2168832,160555⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block282 : Chunk ⟨2168832,160555⟩ ⟨2177024,161119⟩ :=
  chunk [⟨2170880,160693⟩,⟨2172917,160839⟩,⟨2172918,160839⟩,⟨2172928,160839⟩,⟨2174976,160971⟩,⟨2177024,161119⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block283 : Chunk ⟨2177024,161119⟩ ⟨2185216,161670⟩ :=
  chunk [⟨2179072,161261⟩,⟨2181120,161394⟩,⟨2183168,161522⟩,⟨2185216,161670⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block284 : Chunk ⟨2185216,161670⟩ ⟨2193408,162233⟩ :=
  chunk [⟨2187264,161808⟩,⟨2189312,161953⟩,⟨2191360,162093⟩,⟨2193408,162233⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block285 : Chunk ⟨2193408,162233⟩ ⟨2201600,162776⟩ :=
  chunk [⟨2195456,162373⟩,⟨2197504,162513⟩,⟨2199552,162636⟩,⟨2201600,162776⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block286 : Chunk ⟨2201600,162776⟩ ⟨2209792,163345⟩ :=
  chunk [⟨2203648,162913⟩,⟨2205696,163056⟩,⟨2207744,163203⟩,⟨2209792,163345⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block287 : Chunk ⟨2209792,163345⟩ ⟨2217984,163892⟩ :=
  chunk [⟨2211840,163488⟩,⟨2213888,163623⟩,⟨2215936,163755⟩,⟨2217984,163892⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block288 : Chunk ⟨2217984,163892⟩ ⟨2226176,164440⟩ :=
  chunk [⟨2220032,164024⟩,⟨2222080,164156⟩,⟨2224128,164301⟩,⟨2226176,164440⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block289 : Chunk ⟨2226176,164440⟩ ⟨2234368,165017⟩ :=
  chunk [⟨2227239,164518⟩,⟨2227240,164518⟩,⟨2228224,164598⟩,⟨2230272,164738⟩,⟨2232320,164872⟩,⟨2234368,165017⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block290 : Chunk ⟨2234368,165017⟩ ⟨2242560,165569⟩ :=
  chunk [⟨2236416,165165⟩,⟨2238464,165297⟩,⟨2240512,165432⟩,⟨2242560,165569⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block291 : Chunk ⟨2242560,165569⟩ ⟨2250752,166121⟩ :=
  chunk [⟨2244608,165704⟩,⟨2246656,165855⟩,⟨2248704,165999⟩,⟨2250752,166121⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block292 : Chunk ⟨2250752,166121⟩ ⟨2258944,166703⟩ :=
  chunk [⟨2252800,166256⟩,⟨2254848,166402⟩,⟨2256896,166556⟩,⟨2258944,166703⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block293 : Chunk ⟨2258944,166703⟩ ⟨2267136,167269⟩ :=
  chunk [⟨2260992,166849⟩,⟨2263040,166976⟩,⟨2265088,167127⟩,⟨2267136,167269⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block294 : Chunk ⟨2267136,167269⟩ ⟨2275328,167858⟩ :=
  chunk [⟨2269184,167414⟩,⟨2271232,167560⟩,⟨2273280,167711⟩,⟨2275328,167858⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block295 : Chunk ⟨2275328,167858⟩ ⟨2283520,168384⟩ :=
  chunk [⟨2277376,167986⟩,⟨2279424,168130⟩,⟨2281472,168262⟩,⟨2282920,168351⟩,⟨2282921,168351⟩,⟨2283520,168384⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block296 : Chunk ⟨2283520,168384⟩ ⟨2291712,168944⟩ :=
  chunk [⟨2285568,168521⟩,⟨2287616,168665⟩,⟨2289664,168801⟩,⟨2291712,168944⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block297 : Chunk ⟨2291712,168944⟩ ⟨2299904,169503⟩ :=
  chunk [⟨2293760,169084⟩,⟨2295808,169223⟩,⟨2297856,169358⟩,⟨2299904,169503⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block298 : Chunk ⟨2299904,169503⟩ ⟨2308096,170061⟩ :=
  chunk [⟨2301952,169656⟩,⟨2304000,169789⟩,⟨2306048,169919⟩,⟨2308096,170061⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block299 : Chunk ⟨2308096,170061⟩ ⟨2316288,170612⟩ :=
  chunk [⟨2310144,170208⟩,⟨2312192,170349⟩,⟨2314240,170479⟩,⟨2316288,170612⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block300 : Chunk ⟨2316288,170612⟩ ⟨2324480,171158⟩ :=
  chunk [⟨2318336,170745⟩,⟨2320384,170883⟩,⟨2322432,171021⟩,⟨2324480,171158⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block301 : Chunk ⟨2324480,171158⟩ ⟨2332672,171706⟩ :=
  chunk [⟨2326528,171292⟩,⟨2328576,171443⟩,⟨2330624,171569⟩,⟨2332672,171706⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block302 : Chunk ⟨2332672,171706⟩ ⟨2340864,172270⟩ :=
  chunk [⟨2334720,171852⟩,⟨2336768,171993⟩,⟨2338816,172130⟩,⟨2339993,172206⟩,⟨2339994,172206⟩,⟨2340864,172270⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block303 : Chunk ⟨2340864,172270⟩ ⟨2349056,172817⟩ :=
  chunk [⟨2342912,172410⟩,⟨2344960,172546⟩,⟨2347008,172672⟩,⟨2349056,172817⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block304 : Chunk ⟨2349056,172817⟩ ⟨2357248,173364⟩ :=
  chunk [⟨2351104,172958⟩,⟨2353152,173089⟩,⟨2355200,173233⟩,⟨2357248,173364⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block305 : Chunk ⟨2357248,173364⟩ ⟨2365440,173943⟩ :=
  chunk [⟨2359296,173514⟩,⟨2361344,173649⟩,⟨2363392,173795⟩,⟨2365440,173943⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block306 : Chunk ⟨2365440,173943⟩ ⟨2373632,174501⟩ :=
  chunk [⟨2367488,174080⟩,⟨2369536,174222⟩,⟨2371584,174352⟩,⟨2373632,174501⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block307 : Chunk ⟨2373632,174501⟩ ⟨2381824,175051⟩ :=
  chunk [⟨2375680,174621⟩,⟨2377728,174765⟩,⟨2379776,174903⟩,⟨2381824,175051⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block308 : Chunk ⟨2381824,175051⟩ ⟨2390016,175622⟩ :=
  chunk [⟨2383872,175192⟩,⟨2385920,175320⟩,⟨2387968,175475⟩,⟨2390016,175622⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block309 : Chunk ⟨2390016,175622⟩ ⟨2398208,176173⟩ :=
  chunk [⟨2392064,175761⟩,⟨2394112,175894⟩,⟨2396160,176020⟩,⟨2398208,176173⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block310 : Chunk ⟨2398208,176173⟩ ⟨2406400,176726⟩ :=
  chunk [⟨2398492,176198⟩,⟨2398493,176199⟩,⟨2400256,176321⟩,⟨2402304,176445⟩,⟨2404352,176592⟩,⟨2406400,176726⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block311 : Chunk ⟨2406400,176726⟩ ⟨2414592,177280⟩ :=
  chunk [⟨2408448,176861⟩,⟨2410496,176989⟩,⟨2412544,177129⟩,⟨2414592,177280⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block312 : Chunk ⟨2414592,177280⟩ ⟨2422784,177851⟩ :=
  chunk [⟨2416640,177419⟩,⟨2418688,177565⟩,⟨2420736,177699⟩,⟨2422784,177851⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block313 : Chunk ⟨2422784,177851⟩ ⟨2430976,178389⟩ :=
  chunk [⟨2424832,177974⟩,⟨2426880,178119⟩,⟨2428928,178258⟩,⟨2430976,178389⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block314 : Chunk ⟨2430976,178389⟩ ⟨2439168,178931⟩ :=
  chunk [⟨2433024,178523⟩,⟨2435072,178666⟩,⟨2437120,178801⟩,⟨2439168,178931⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block315 : Chunk ⟨2439168,178931⟩ ⟨2447360,179495⟩ :=
  chunk [⟨2441216,179082⟩,⟨2443264,179212⟩,⟨2445312,179358⟩,⟨2447360,179495⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block316 : Chunk ⟨2447360,179495⟩ ⟨2455552,180063⟩ :=
  chunk [⟨2449408,179638⟩,⟨2451456,179774⟩,⟨2453504,179932⟩,⟨2455552,180063⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block317 : Chunk ⟨2455552,180063⟩ ⟨2463744,180619⟩ :=
  chunk [⟨2457600,180197⟩,⟨2458454,180259⟩,⟨2458455,180259⟩,⟨2459648,180342⟩,⟨2461696,180486⟩,⟨2463744,180619⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block318 : Chunk ⟨2463744,180619⟩ ⟨2471936,181173⟩ :=
  chunk [⟨2465792,180769⟩,⟨2467840,180898⟩,⟨2469888,181028⟩,⟨2471936,181173⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block319 : Chunk ⟨2471936,181173⟩ ⟨2480128,181720⟩ :=
  chunk [⟨2473984,181311⟩,⟨2476032,181442⟩,⟨2478080,181583⟩,⟨2480128,181720⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block320 : Chunk ⟨2480128,181720⟩ ⟨2488320,182289⟩ :=
  chunk [⟨2482176,181858⟩,⟨2484224,181991⟩,⟨2486272,182136⟩,⟨2488320,182289⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block321 : Chunk ⟨2488320,182289⟩ ⟨2496512,182830⟩ :=
  chunk [⟨2490368,182420⟩,⟨2492416,182554⟩,⟨2494464,182692⟩,⟨2496512,182830⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block322 : Chunk ⟨2496512,182830⟩ ⟨2504704,183395⟩ :=
  chunk [⟨2498560,182973⟩,⟨2500608,183105⟩,⟨2502656,183255⟩,⟨2504704,183395⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block323 : Chunk ⟨2504704,183395⟩ ⟨2512896,183952⟩ :=
  chunk [⟨2506752,183536⟩,⟨2508800,183672⟩,⟨2510848,183806⟩,⟨2512896,183952⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block324 : Chunk ⟨2512896,183952⟩ ⟨2521088,184496⟩ :=
  chunk [⟨2514944,184091⟩,⟨2516992,184222⟩,⟨2519040,184355⟩,⟨2519915,184415⟩,⟨2519916,184415⟩,⟨2521088,184496⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block325 : Chunk ⟨2521088,184496⟩ ⟨2529280,185067⟩ :=
  chunk [⟨2523136,184634⟩,⟨2525184,184794⟩,⟨2527232,184934⟩,⟨2529280,185067⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block326 : Chunk ⟨2529280,185067⟩ ⟨2537472,185619⟩ :=
  chunk [⟨2531328,185218⟩,⟨2533376,185358⟩,⟨2535424,185493⟩,⟨2537472,185619⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block327 : Chunk ⟨2537472,185619⟩ ⟨2545664,186170⟩ :=
  chunk [⟨2539520,185766⟩,⟨2541568,185893⟩,⟨2543616,186027⟩,⟨2545664,186170⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block328 : Chunk ⟨2545664,186170⟩ ⟨2553856,186720⟩ :=
  chunk [⟨2547712,186298⟩,⟨2549760,186448⟩,⟨2551808,186572⟩,⟨2553856,186720⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block329 : Chunk ⟨2553856,186720⟩ ⟨2562048,187284⟩ :=
  chunk [⟨2555904,186866⟩,⟨2557952,186995⟩,⟨2560000,187134⟩,⟨2562048,187284⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block330 : Chunk ⟨2562048,187284⟩ ⟨2570240,187827⟩ :=
  chunk [⟨2564096,187423⟩,⟨2566144,187548⟩,⟨2568192,187695⟩,⟨2570240,187827⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block331 : Chunk ⟨2570240,187827⟩ ⟨2578432,188409⟩ :=
  chunk [⟨2572288,187974⟩,⟨2574336,188110⟩,⟨2576384,188257⟩,⟨2578432,188409⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block332 : Chunk ⟨2578432,188409⟩ ⟨2586624,188969⟩ :=
  chunk [⟨2580480,188538⟩,⟨2582528,188695⟩,⟨2582912,188720⟩,⟨2582913,188720⟩,⟨2584576,188837⟩,⟨2586624,188969⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block333 : Chunk ⟨2586624,188969⟩ ⟨2594816,189521⟩ :=
  chunk [⟨2588672,189111⟩,⟨2590720,189250⟩,⟨2592768,189383⟩,⟨2594816,189521⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block334 : Chunk ⟨2594816,189521⟩ ⟨2603008,190074⟩ :=
  chunk [⟨2596864,189665⟩,⟨2598912,189804⟩,⟨2600960,189941⟩,⟨2603008,190074⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block335 : Chunk ⟨2603008,190074⟩ ⟨2611200,190616⟩ :=
  chunk [⟨2605056,190210⟩,⟨2607104,190340⟩,⟨2609152,190475⟩,⟨2611200,190616⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block336 : Chunk ⟨2611200,190616⟩ ⟨2619392,191182⟩ :=
  chunk [⟨2613248,190757⟩,⟨2615296,190900⟩,⟨2617344,191048⟩,⟨2619392,191182⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block337 : Chunk ⟨2619392,191182⟩ ⟨2627584,191722⟩ :=
  chunk [⟨2621440,191308⟩,⟨2623488,191452⟩,⟨2625536,191590⟩,⟨2627584,191722⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block338 : Chunk ⟨2627584,191722⟩ ⟨2635776,192286⟩ :=
  chunk [⟨2629632,191854⟩,⟨2631680,192010⟩,⟨2633728,192166⟩,⟨2635776,192286⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block339 : Chunk ⟨2635776,192286⟩ ⟨2643968,192841⟩ :=
  chunk [⟨2637824,192426⟩,⟨2639872,192554⟩,⟨2641920,192704⟩,⟨2643968,192841⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block340 : Chunk ⟨2643968,192841⟩ ⟨2652160,193411⟩ :=
  chunk [⟨2646016,192993⟩,⟨2647484,193085⟩,⟨2647485,193085⟩,⟨2648064,193125⟩,⟨2650112,193266⟩,⟨2652160,193411⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block341 : Chunk ⟨2652160,193411⟩ ⟨2660352,193971⟩ :=
  chunk [⟨2654208,193540⟩,⟨2656256,193686⟩,⟨2658304,193833⟩,⟨2660352,193971⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block342 : Chunk ⟨2660352,193971⟩ ⟨2668544,194520⟩ :=
  chunk [⟨2662400,194105⟩,⟨2664448,194244⟩,⟨2666496,194387⟩,⟨2668544,194520⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block343 : Chunk ⟨2668544,194520⟩ ⟨2676736,195063⟩ :=
  chunk [⟨2670592,194642⟩,⟨2672640,194779⟩,⟨2674688,194915⟩,⟨2676736,195063⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block344 : Chunk ⟨2676736,195063⟩ ⟨2684928,195607⟩ :=
  chunk [⟨2678784,195190⟩,⟨2680832,195335⟩,⟨2682880,195468⟩,⟨2684928,195607⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block345 : Chunk ⟨2684928,195607⟩ ⟨2693120,196170⟩ :=
  chunk [⟨2686976,195746⟩,⟨2689024,195889⟩,⟨2691072,196036⟩,⟨2693120,196170⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block346 : Chunk ⟨2693120,196170⟩ ⟨2701312,196734⟩ :=
  chunk [⟨2695168,196314⟩,⟨2697216,196452⟩,⟨2699264,196591⟩,⟨2701312,196734⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block347 : Chunk ⟨2701312,196734⟩ ⟨2709504,197291⟩ :=
  chunk [⟨2703360,196861⟩,⟨2705408,197011⟩,⟨2707456,197149⟩,⟨2709504,197291⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block348 : Chunk ⟨2709504,197291⟩ ⟨2717696,197852⟩ :=
  chunk [⟨2711552,197428⟩,⟨2713600,197568⟩,⟨2713671,197573⟩,⟨2713672,197573⟩,⟨2715648,197711⟩,⟨2717696,197852⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block349 : Chunk ⟨2717696,197852⟩ ⟨2725888,198395⟩ :=
  chunk [⟨2719744,198007⟩,⟨2721792,198125⟩,⟨2723840,198267⟩,⟨2725888,198395⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block350 : Chunk ⟨2725888,198395⟩ ⟨2734080,198935⟩ :=
  chunk [⟨2727936,198520⟩,⟨2729984,198664⟩,⟨2732032,198805⟩,⟨2734080,198935⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block351 : Chunk ⟨2734080,198935⟩ ⟨2742272,199481⟩ :=
  chunk [⟨2736128,199062⟩,⟨2738176,199192⟩,⟨2740224,199339⟩,⟨2742272,199481⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block352 : Chunk ⟨2742272,199481⟩ ⟨2750464,200024⟩ :=
  chunk [⟨2744320,199622⟩,⟨2746368,199754⟩,⟨2748416,199898⟩,⟨2750464,200024⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block353 : Chunk ⟨2750464,200024⟩ ⟨2758656,200571⟩ :=
  chunk [⟨2752512,200167⟩,⟨2754560,200298⟩,⟨2756608,200433⟩,⟨2758656,200571⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block354 : Chunk ⟨2758656,200571⟩ ⟨2766848,201135⟩ :=
  chunk [⟨2760704,200712⟩,⟨2762752,200859⟩,⟨2764800,200994⟩,⟨2766848,201135⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block355 : Chunk ⟨2766848,201135⟩ ⟨2775040,201689⟩ :=
  chunk [⟨2768896,201277⟩,⟨2770944,201405⟩,⟨2772992,201544⟩,⟨2775040,201689⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block356 : Chunk ⟨2775040,201689⟩ ⟨2783232,202229⟩ :=
  chunk [⟨2777088,201819⟩,⟨2779136,201956⟩,⟨2781184,202093⟩,⟨2781512,202119⟩,⟨2781513,202119⟩,⟨2783232,202229⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block357 : Chunk ⟨2783232,202229⟩ ⟨2791424,202769⟩ :=
  chunk [⟨2785280,202376⟩,⟨2787328,202515⟩,⟨2789376,202642⟩,⟨2791424,202769⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block358 : Chunk ⟨2791424,202769⟩ ⟨2799616,203330⟩ :=
  chunk [⟨2793472,202918⟩,⟨2795520,203054⟩,⟨2797568,203185⟩,⟨2799616,203330⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block359 : Chunk ⟨2799616,203330⟩ ⟨2807808,203887⟩ :=
  chunk [⟨2801664,203470⟩,⟨2803712,203615⟩,⟨2805760,203761⟩,⟨2807808,203887⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block360 : Chunk ⟨2807808,203887⟩ ⟨2816000,204471⟩ :=
  chunk [⟨2809856,204045⟩,⟨2811904,204190⟩,⟨2813952,204340⟩,⟨2816000,204471⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block361 : Chunk ⟨2816000,204471⟩ ⟨2824192,205042⟩ :=
  chunk [⟨2818048,204613⟩,⟨2820096,204754⟩,⟨2822144,204899⟩,⟨2824192,205042⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block362 : Chunk ⟨2824192,205042⟩ ⟨2832384,205577⟩ :=
  chunk [⟨2826240,205177⟩,⟨2828288,205293⟩,⟨2830336,205436⟩,⟨2832384,205577⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block363 : Chunk ⟨2832384,205577⟩ ⟨2840576,206156⟩ :=
  chunk [⟨2834432,205731⟩,⟨2836480,205870⟩,⟨2838528,206021⟩,⟨2840576,206156⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block364 : Chunk ⟨2840576,206156⟩ ⟨2848768,206704⟩ :=
  chunk [⟨2842624,206289⟩,⟨2844672,206430⟩,⟨2846720,206551⟩,⟨2848768,206704⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block365 : Chunk ⟨2848768,206704⟩ ⟨2856960,207241⟩ :=
  chunk [⟨2850816,206843⟩,⟨2851049,206858⟩,⟨2851050,206858⟩,⟨2852864,206976⟩,⟨2854912,207114⟩,⟨2856960,207241⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block366 : Chunk ⟨2856960,207241⟩ ⟨2865152,207787⟩ :=
  chunk [⟨2859008,207381⟩,⟨2861056,207513⟩,⟨2863104,207653⟩,⟨2865152,207787⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block367 : Chunk ⟨2865152,207787⟩ ⟨2873344,208340⟩ :=
  chunk [⟨2867200,207937⟩,⟨2869248,208072⟩,⟨2871296,208203⟩,⟨2873344,208340⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block368 : Chunk ⟨2873344,208340⟩ ⟨2881536,208878⟩ :=
  chunk [⟨2875392,208476⟩,⟨2877440,208608⟩,⟨2879488,208736⟩,⟨2881536,208878⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block369 : Chunk ⟨2881536,208878⟩ ⟨2889728,209429⟩ :=
  chunk [⟨2883584,209014⟩,⟨2885632,209153⟩,⟨2887680,209288⟩,⟨2889728,209429⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block370 : Chunk ⟨2889728,209429⟩ ⟨2897920,209964⟩ :=
  chunk [⟨2891776,209568⟩,⟨2893824,209700⟩,⟨2895872,209830⟩,⟨2897920,209964⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block371 : Chunk ⟨2897920,209964⟩ ⟨2906112,210520⟩ :=
  chunk [⟨2899968,210106⟩,⟨2902016,210244⟩,⟨2904064,210377⟩,⟨2906112,210520⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block372 : Chunk ⟨2906112,210520⟩ ⟨2914304,211071⟩ :=
  chunk [⟨2908160,210661⟩,⟨2910208,210805⟩,⟨2912256,210931⟩,⟨2914304,211071⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block373 : Chunk ⟨2914304,211071⟩ ⟨2922496,211623⟩ :=
  chunk [⟨2916352,211205⟩,⟨2918400,211340⟩,⟨2920448,211491⟩,⟨2922325,211611⟩,⟨2922326,211611⟩,⟨2922496,211623⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block374 : Chunk ⟨2922496,211623⟩ ⟨2930688,212170⟩ :=
  chunk [⟨2924544,211765⟩,⟨2926592,211905⟩,⟨2928640,212031⟩,⟨2930688,212170⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block375 : Chunk ⟨2930688,212170⟩ ⟨2938880,212728⟩ :=
  chunk [⟨2932736,212305⟩,⟨2934784,212435⟩,⟨2936832,212581⟩,⟨2938880,212728⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block376 : Chunk ⟨2938880,212728⟩ ⟨2947072,213254⟩ :=
  chunk [⟨2940928,212863⟩,⟨2942976,212982⟩,⟨2945024,213123⟩,⟨2947072,213254⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block377 : Chunk ⟨2947072,213254⟩ ⟨2955264,213805⟩ :=
  chunk [⟨2949120,213390⟩,⟨2951168,213536⟩,⟨2953216,213677⟩,⟨2955264,213805⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block378 : Chunk ⟨2955264,213805⟩ ⟨2963456,214351⟩ :=
  chunk [⟨2957312,213929⟩,⟨2959360,214059⟩,⟨2961408,214202⟩,⟨2963456,214351⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block379 : Chunk ⟨2963456,214351⟩ ⟨2971648,214908⟩ :=
  chunk [⟨2965504,214492⟩,⟨2967552,214635⟩,⟨2969600,214770⟩,⟨2971648,214908⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block380 : Chunk ⟨2971648,214908⟩ ⟨2979840,215447⟩ :=
  chunk [⟨2973696,215042⟩,⟨2975744,215176⟩,⟨2977792,215309⟩,⟨2979840,215447⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block381 : Chunk ⟨2979840,215447⟩ ⟨2988032,216011⟩ :=
  chunk [⟨2981888,215594⟩,⟨2983936,215735⟩,⟨2985984,215880⟩,⟨2988032,216011⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block382 : Chunk ⟨2988032,216011⟩ ⟨2996224,216554⟩ :=
  chunk [⟨2990080,216137⟩,⟨2992128,216276⟩,⟨2994176,216419⟩,⟨2995383,216494⟩,⟨2995384,216494⟩,⟨2996224,216554⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block383 : Chunk ⟨2996224,216554⟩ ⟨3004416,217122⟩ :=
  chunk [⟨2998272,216703⟩,⟨3000320,216836⟩,⟨3002368,216968⟩,⟨3004416,217122⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block384 : Chunk ⟨3004416,217122⟩ ⟨3012608,217676⟩ :=
  chunk [⟨3006464,217250⟩,⟨3008512,217389⟩,⟨3010560,217522⟩,⟨3012608,217676⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block385 : Chunk ⟨3012608,217676⟩ ⟨3020800,218202⟩ :=
  chunk [⟨3014656,217807⟩,⟨3016704,217934⟩,⟨3018752,218072⟩,⟨3020800,218202⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block386 : Chunk ⟨3020800,218202⟩ ⟨3028992,218753⟩ :=
  chunk [⟨3022848,218336⟩,⟨3024896,218469⟩,⟨3026944,218611⟩,⟨3028992,218753⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block387 : Chunk ⟨3028992,218753⟩ ⟨3037184,219276⟩ :=
  chunk [⟨3031040,218882⟩,⟨3033088,219019⟩,⟨3035136,219157⟩,⟨3037184,219276⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block388 : Chunk ⟨3037184,219276⟩ ⟨3045376,219835⟩ :=
  chunk [⟨3039232,219420⟩,⟨3041280,219551⟩,⟨3043328,219698⟩,⟨3045376,219835⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block389 : Chunk ⟨3045376,219835⟩ ⟨3053568,220376⟩ :=
  chunk [⟨3047424,219973⟩,⟨3049472,220101⟩,⟨3051520,220232⟩,⟨3053568,220376⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block390 : Chunk ⟨3053568,220376⟩ ⟨3061760,220917⟩ :=
  chunk [⟨3055616,220508⟩,⟨3057664,220640⟩,⟨3059712,220781⟩,⟨3061760,220917⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block391 : Chunk ⟨3061760,220917⟩ ⟨3069952,221455⟩ :=
  chunk [⟨3063808,221051⟩,⟨3065856,221175⟩,⟨3067904,221312⟩,⟨3069952,221455⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block392 : Chunk ⟨3069952,221455⟩ ⟨3078144,222026⟩ :=
  chunk [⟨3070267,221476⟩,⟨3070268,221476⟩,⟨3072000,221603⟩,⟨3074048,221741⟩,⟨3076096,221886⟩,⟨3078144,222026⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block393 : Chunk ⟨3078144,222026⟩ ⟨3086336,222578⟩ :=
  chunk [⟨3080192,222165⟩,⟨3082240,222306⟩,⟨3084288,222435⟩,⟨3086336,222578⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block394 : Chunk ⟨3086336,222578⟩ ⟨3094528,223144⟩ :=
  chunk [⟨3088384,222722⟩,⟨3090432,222868⟩,⟨3092480,223006⟩,⟨3094528,223144⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block395 : Chunk ⟨3094528,223144⟩ ⟨3102720,223664⟩ :=
  chunk [⟨3096576,223284⟩,⟨3098624,223405⟩,⟨3100672,223529⟩,⟨3102720,223664⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block396 : Chunk ⟨3102720,223664⟩ ⟨3110912,224230⟩ :=
  chunk [⟨3104768,223811⟩,⟨3106816,223949⟩,⟨3108864,224093⟩,⟨3110912,224230⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block397 : Chunk ⟨3110912,224230⟩ ⟨3119104,224791⟩ :=
  chunk [⟨3112960,224358⟩,⟨3115008,224497⟩,⟨3117056,224641⟩,⟨3119104,224791⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block398 : Chunk ⟨3119104,224791⟩ ⟨3127296,225323⟩ :=
  chunk [⟨3121152,224923⟩,⟨3123200,225060⟩,⟨3125248,225193⟩,⟨3127296,225323⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block399 : Chunk ⟨3127296,225323⟩ ⟨3135488,225879⟩ :=
  chunk [⟨3129344,225464⟩,⟨3131392,225614⟩,⟨3133440,225740⟩,⟨3135488,225879⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block400 : Chunk ⟨3135488,225879⟩ ⟨3143680,226412⟩ :=
  chunk [⟨3137536,226007⟩,⟨3139584,226144⟩,⟨3141632,226278⟩,⟨3143680,226412⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block401 : Chunk ⟨3143680,226412⟩ ⟨3151872,226965⟩ :=
  chunk [⟨3145728,226549⟩,⟨3147023,226633⟩,⟨3147024,226633⟩,⟨3147776,226682⟩,⟨3149824,226820⟩,⟨3151872,226965⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block402 : Chunk ⟨3151872,226965⟩ ⟨3160064,227519⟩ :=
  chunk [⟨3153920,227110⟩,⟨3155968,227245⟩,⟨3158016,227392⟩,⟨3160064,227519⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block403 : Chunk ⟨3160064,227519⟩ ⟨3168256,228067⟩ :=
  chunk [⟨3162112,227641⟩,⟨3164160,227780⟩,⟨3166208,227929⟩,⟨3168256,228067⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block404 : Chunk ⟨3168256,228067⟩ ⟨3176448,228617⟩ :=
  chunk [⟨3170304,228199⟩,⟨3172352,228349⟩,⟨3174400,228487⟩,⟨3176448,228617⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block405 : Chunk ⟨3176448,228617⟩ ⟨3184640,229170⟩ :=
  chunk [⟨3178496,228754⟩,⟨3180544,228874⟩,⟨3182592,229022⟩,⟨3184640,229170⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block406 : Chunk ⟨3184640,229170⟩ ⟨3192832,229722⟩ :=
  chunk [⟨3186688,229301⟩,⟨3188736,229440⟩,⟨3190784,229583⟩,⟨3192832,229722⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block407 : Chunk ⟨3192832,229722⟩ ⟨3201024,230286⟩ :=
  chunk [⟨3194880,229861⟩,⟨3196928,229999⟩,⟨3198976,230139⟩,⟨3201024,230286⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block408 : Chunk ⟨3201024,230286⟩ ⟨3209216,230844⟩ :=
  chunk [⟨3203072,230435⟩,⟨3205120,230566⟩,⟨3207168,230705⟩,⟨3209216,230844⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block409 : Chunk ⟨3209216,230844⟩ ⟨3217408,231402⟩ :=
  chunk [⟨3211264,230984⟩,⟨3213312,231122⟩,⟨3215360,231260⟩,⟨3217408,231402⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block410 : Chunk ⟨3217408,231402⟩ ⟨3225600,231947⟩ :=
  chunk [⟨3219456,231538⟩,⟨3221504,231674⟩,⟨3223552,231809⟩,⟨3225600,231947⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block411 : Chunk ⟨3225600,231947⟩ ⟨3233792,232498⟩ :=
  chunk [⟨3225698,231952⟩,⟨3225699,231952⟩,⟨3227648,232077⟩,⟨3229696,232225⟩,⟨3231744,232354⟩,⟨3233792,232498⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block412 : Chunk ⟨3233792,232498⟩ ⟨3241984,233053⟩ :=
  chunk [⟨3235840,232640⟩,⟨3237888,232783⟩,⟨3239936,232922⟩,⟨3241984,233053⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block413 : Chunk ⟨3241984,233053⟩ ⟨3250176,233589⟩ :=
  chunk [⟨3244032,233182⟩,⟨3246080,233315⟩,⟨3248128,233459⟩,⟨3250176,233589⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block414 : Chunk ⟨3250176,233589⟩ ⟨3258368,234129⟩ :=
  chunk [⟨3252224,233725⟩,⟨3254272,233858⟩,⟨3256320,233992⟩,⟨3258368,234129⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block415 : Chunk ⟨3258368,234129⟩ ⟨3266560,234689⟩ :=
  chunk [⟨3260416,234274⟩,⟨3262464,234413⟩,⟨3264512,234543⟩,⟨3266560,234689⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block416 : Chunk ⟨3266560,234689⟩ ⟨3274752,235224⟩ :=
  chunk [⟨3268608,234825⟩,⟨3270656,234959⟩,⟨3272704,235088⟩,⟨3274752,235224⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block417 : Chunk ⟨3274752,235224⟩ ⟨3282944,235774⟩ :=
  chunk [⟨3276800,235370⟩,⟨3278848,235526⟩,⟨3280896,235645⟩,⟨3282944,235774⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block418 : Chunk ⟨3282944,235774⟩ ⟨3291136,236329⟩ :=
  chunk [⟨3284992,235916⟩,⟨3287040,236052⟩,⟨3289088,236190⟩,⟨3291136,236329⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block419 : Chunk ⟨3291136,236329⟩ ⟨3299328,236869⟩ :=
  chunk [⟨3293184,236466⟩,⟨3295232,236591⟩,⟨3297280,236731⟩,⟨3299328,236869⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block420 : Chunk ⟨3299328,236869⟩ ⟨3307520,237398⟩ :=
  chunk [⟨3301376,236986⟩,⟨3303424,237121⟩,⟨3305472,237258⟩,⟨3306340,237316⟩,⟨3306341,237317⟩,⟨3307520,237398⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block421 : Chunk ⟨3307520,237398⟩ ⟨3315712,237956⟩ :=
  chunk [⟨3309568,237544⟩,⟨3311616,237677⟩,⟨3313664,237817⟩,⟨3315712,237956⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block422 : Chunk ⟨3315712,237956⟩ ⟨3323904,238484⟩ :=
  chunk [⟨3317760,238090⟩,⟨3319808,238220⟩,⟨3321856,238351⟩,⟨3323904,238484⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block423 : Chunk ⟨3323904,238484⟩ ⟨3332096,239039⟩ :=
  chunk [⟨3325952,238636⟩,⟨3328000,238769⟩,⟨3330048,238911⟩,⟨3332096,239039⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block424 : Chunk ⟨3332096,239039⟩ ⟨3340288,239573⟩ :=
  chunk [⟨3334144,239171⟩,⟨3336192,239298⟩,⟨3338240,239437⟩,⟨3340288,239573⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block425 : Chunk ⟨3340288,239573⟩ ⟨3348480,240124⟩ :=
  chunk [⟨3342336,239725⟩,⟨3344384,239856⟩,⟨3346432,239986⟩,⟨3348480,240124⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block426 : Chunk ⟨3348480,240124⟩ ⟨3356672,240653⟩ :=
  chunk [⟨3350528,240262⟩,⟨3352576,240391⟩,⟨3354624,240525⟩,⟨3356672,240653⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block427 : Chunk ⟨3356672,240653⟩ ⟨3364864,241173⟩ :=
  chunk [⟨3358720,240777⟩,⟨3360768,240908⟩,⟨3362816,241034⟩,⟨3364864,241173⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block428 : Chunk ⟨3364864,241173⟩ ⟨3373056,241740⟩ :=
  chunk [⟨3366912,241325⟩,⟨3368960,241467⟩,⟨3371008,241614⟩,⟨3373056,241740⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block429 : Chunk ⟨3373056,241740⟩ ⟨3381248,242290⟩ :=
  chunk [⟨3375104,241873⟩,⟨3377152,242012⟩,⟨3379200,242159⟩,⟨3381248,242290⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block430 : Chunk ⟨3381248,242290⟩ ⟨3389440,242841⟩ :=
  chunk [⟨3383296,242422⟩,⟨3385344,242564⟩,⟨3387392,242701⟩,⟨3388998,242812⟩,⟨3388999,242813⟩,⟨3389440,242841⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block431 : Chunk ⟨3389440,242841⟩ ⟨3397632,243390⟩ :=
  chunk [⟨3391488,242977⟩,⟨3393536,243106⟩,⟨3395584,243243⟩,⟨3397632,243390⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block432 : Chunk ⟨3397632,243390⟩ ⟨3405824,243938⟩ :=
  chunk [⟨3399680,243517⟩,⟨3401728,243653⟩,⟨3403776,243801⟩,⟨3405824,243938⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block433 : Chunk ⟨3405824,243938⟩ ⟨3414016,244496⟩ :=
  chunk [⟨3407872,244069⟩,⟨3409920,244212⟩,⟨3411968,244359⟩,⟨3414016,244496⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block434 : Chunk ⟨3414016,244496⟩ ⟨3422208,245034⟩ :=
  chunk [⟨3416064,244630⟩,⟨3418112,244768⟩,⟨3420160,244894⟩,⟨3422208,245034⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block435 : Chunk ⟨3422208,245034⟩ ⟨3430400,245575⟩ :=
  chunk [⟨3424256,245167⟩,⟨3426304,245304⟩,⟨3428352,245447⟩,⟨3430400,245575⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block436 : Chunk ⟨3430400,245575⟩ ⟨3438592,246142⟩ :=
  chunk [⟨3432448,245718⟩,⟨3434496,245862⟩,⟨3436544,245997⟩,⟨3438592,246142⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block437 : Chunk ⟨3438592,246142⟩ ⟨3446784,246695⟩ :=
  chunk [⟨3440640,246282⟩,⟨3442688,246415⟩,⟨3444736,246560⟩,⟨3446784,246695⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block438 : Chunk ⟨3446784,246695⟩ ⟨3454976,247233⟩ :=
  chunk [⟨3448832,246827⟩,⟨3450880,246976⟩,⟨3452928,247093⟩,⟨3454976,247233⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block439 : Chunk ⟨3454976,247233⟩ ⟨3463168,247757⟩ :=
  chunk [⟨3457024,247365⟩,⟨3459072,247500⟩,⟨3461120,247625⟩,⟨3463168,247757⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block440 : Chunk ⟨3463168,247757⟩ ⟨3471360,248288⟩ :=
  chunk [⟨3465216,247887⟩,⟨3467264,248022⟩,⟨3469312,248163⟩,⟨3471360,248288⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block441 : Chunk ⟨3471360,248288⟩ ⟨3479552,248814⟩ :=
  chunk [⟨3473408,248429⟩,⟨3473722,248451⟩,⟨3473723,248451⟩,⟨3475456,248563⟩,⟨3477504,248684⟩,⟨3479552,248814⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block442 : Chunk ⟨3479552,248814⟩ ⟨3487744,249338⟩ :=
  chunk [⟨3481600,248956⟩,⟨3483648,249077⟩,⟨3485696,249205⟩,⟨3487744,249338⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block443 : Chunk ⟨3487744,249338⟩ ⟨3495936,249883⟩ :=
  chunk [⟨3489792,249467⟩,⟨3491840,249608⟩,⟨3493888,249748⟩,⟨3495936,249883⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block444 : Chunk ⟨3495936,249883⟩ ⟨3504128,250421⟩ :=
  chunk [⟨3497984,250007⟩,⟨3500032,250152⟩,⟨3502080,250270⟩,⟨3504128,250421⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block445 : Chunk ⟨3504128,250421⟩ ⟨3512320,250963⟩ :=
  chunk [⟨3506176,250562⟩,⟨3508224,250682⟩,⟨3510272,250814⟩,⟨3512320,250963⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block446 : Chunk ⟨3512320,250963⟩ ⟨3520512,251495⟩ :=
  chunk [⟨3514368,251099⟩,⟨3516416,251234⟩,⟨3518464,251356⟩,⟨3520512,251495⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block447 : Chunk ⟨3520512,251495⟩ ⟨3528704,252017⟩ :=
  chunk [⟨3522560,251628⟩,⟨3524608,251758⟩,⟨3526656,251882⟩,⟨3528704,252017⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block448 : Chunk ⟨3528704,252017⟩ ⟨3536896,252564⟩ :=
  chunk [⟨3530752,252144⟩,⟨3532800,252290⟩,⟨3534848,252425⟩,⟨3536896,252564⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block449 : Chunk ⟨3536896,252564⟩ ⟨3545088,253083⟩ :=
  chunk [⟨3538944,252687⟩,⟨3540992,252816⟩,⟨3543040,252952⟩,⟨3545088,253083⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block450 : Chunk ⟨3545088,253083⟩ ⟨3553280,253627⟩ :=
  chunk [⟨3547136,253226⟩,⟨3549184,253365⟩,⟨3551232,253491⟩,⟨3553280,253627⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block451 : Chunk ⟨3553280,253627⟩ ⟨3561472,254172⟩ :=
  chunk [⟨3555328,253764⟩,⟨3557376,253900⟩,⟨3559424,254039⟩,⟨3560565,254118⟩,⟨3560566,254118⟩,⟨3561472,254172⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block452 : Chunk ⟨3561472,254172⟩ ⟨3569664,254726⟩ :=
  chunk [⟨3563520,254309⟩,⟨3565568,254450⟩,⟨3567616,254585⟩,⟨3569664,254726⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block453 : Chunk ⟨3569664,254726⟩ ⟨3577856,255253⟩ :=
  chunk [⟨3571712,254867⟩,⟨3573760,254992⟩,⟨3575808,255117⟩,⟨3577856,255253⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block454 : Chunk ⟨3577856,255253⟩ ⟨3586048,255791⟩ :=
  chunk [⟨3579904,255387⟩,⟨3581952,255524⟩,⟨3584000,255659⟩,⟨3586048,255791⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block455 : Chunk ⟨3586048,255791⟩ ⟨3594240,256329⟩ :=
  chunk [⟨3588096,255943⟩,⟨3590144,256072⟩,⟨3592192,256195⟩,⟨3594240,256329⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block456 : Chunk ⟨3594240,256329⟩ ⟨3602432,256891⟩ :=
  chunk [⟨3596288,256473⟩,⟨3598336,256615⟩,⟨3600384,256748⟩,⟨3602432,256891⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block457 : Chunk ⟨3602432,256891⟩ ⟨3610624,257460⟩ :=
  chunk [⟨3604480,257024⟩,⟨3606528,257165⟩,⟨3608576,257313⟩,⟨3610624,257460⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block458 : Chunk ⟨3610624,257460⟩ ⟨3618816,258017⟩ :=
  chunk [⟨3612672,257597⟩,⟨3614720,257741⟩,⟨3616768,257875⟩,⟨3618816,258017⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block459 : Chunk ⟨3618816,258017⟩ ⟨3627008,258573⟩ :=
  chunk [⟨3620864,258142⟩,⟨3622912,258300⟩,⟨3624960,258438⟩,⟨3627008,258573⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block460 : Chunk ⟨3627008,258573⟩ ⟨3635200,259115⟩ :=
  chunk [⟨3629056,258708⟩,⟨3631104,258850⟩,⟨3633152,258987⟩,⟨3635200,259115⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block461 : Chunk ⟨3635200,259115⟩ ⟨3643392,259642⟩ :=
  chunk [⟨3637248,259244⟩,⟨3639296,259375⟩,⟨3641344,259510⟩,⟨3643392,259642⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block462 : Chunk ⟨3643392,259642⟩ ⟨3651584,260158⟩ :=
  chunk [⟨3645440,259776⟩,⟨3647488,259911⟩,⟨3649536,260037⟩,⟨3649579,260041⟩,⟨3649580,260041⟩,⟨3651584,260158⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block463 : Chunk ⟨3651584,260158⟩ ⟨3659776,260700⟩ :=
  chunk [⟨3653632,260285⟩,⟨3655680,260417⟩,⟨3657728,260569⟩,⟨3659776,260700⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block464 : Chunk ⟨3659776,260700⟩ ⟨3667968,261234⟩ :=
  chunk [⟨3661824,260825⟩,⟨3663872,260967⟩,⟨3665920,261108⟩,⟨3667968,261234⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block465 : Chunk ⟨3667968,261234⟩ ⟨3676160,261795⟩ :=
  chunk [⟨3670016,261378⟩,⟨3672064,261515⟩,⟨3674112,261655⟩,⟨3676160,261795⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block466 : Chunk ⟨3676160,261795⟩ ⟨3684352,262344⟩ :=
  chunk [⟨3678208,261947⟩,⟨3680256,262091⟩,⟨3682304,262214⟩,⟨3684352,262344⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block467 : Chunk ⟨3684352,262344⟩ ⟨3692544,262894⟩ :=
  chunk [⟨3686400,262479⟩,⟨3688448,262613⟩,⟨3690496,262744⟩,⟨3692544,262894⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block468 : Chunk ⟨3692544,262894⟩ ⟨3700736,263441⟩ :=
  chunk [⟨3694592,263024⟩,⟨3696640,263172⟩,⟨3698688,263304⟩,⟨3700736,263441⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block469 : Chunk ⟨3700736,263441⟩ ⟨3708928,263986⟩ :=
  chunk [⟨3702784,263582⟩,⟨3704832,263721⟩,⟨3706880,263844⟩,⟨3708928,263986⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block470 : Chunk ⟨3708928,263986⟩ ⟨3717120,264522⟩ :=
  chunk [⟨3710976,264106⟩,⟨3713024,264251⟩,⟨3715072,264388⟩,⟨3717120,264522⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block471 : Chunk ⟨3717120,264522⟩ ⟨3725312,265078⟩ :=
  chunk [⟨3719168,264661⟩,⟨3721216,264803⟩,⟨3723264,264932⟩,⟨3725312,265078⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block472 : Chunk ⟨3725312,265078⟩ ⟨3733504,265645⟩ :=
  chunk [⟨3727360,265224⟩,⟨3729408,265364⟩,⟨3731456,265505⟩,⟨3733504,265645⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block473 : Chunk ⟨3733504,265645⟩ ⟨3741696,266169⟩ :=
  chunk [⟨3735552,265772⟩,⟨3737600,265914⟩,⟨3739648,266046⟩,⟨3740818,266114⟩,⟨3740819,266114⟩,⟨3741696,266169⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block474 : Chunk ⟨3741696,266169⟩ ⟨3749888,266709⟩ :=
  chunk [⟨3743744,266309⟩,⟨3745792,266433⟩,⟨3747840,266565⟩,⟨3749888,266709⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block475 : Chunk ⟨3749888,266709⟩ ⟨3758080,267261⟩ :=
  chunk [⟨3751936,266856⟩,⟨3753984,266996⟩,⟨3756032,267122⟩,⟨3758080,267261⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block476 : Chunk ⟨3758080,267261⟩ ⟨3766272,267769⟩ :=
  chunk [⟨3760128,267396⟩,⟨3762176,267510⟩,⟨3764224,267633⟩,⟨3766272,267769⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block477 : Chunk ⟨3766272,267769⟩ ⟨3774464,268300⟩ :=
  chunk [⟨3768320,267908⟩,⟨3770368,268042⟩,⟨3772416,268164⟩,⟨3774464,268300⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block478 : Chunk ⟨3774464,268300⟩ ⟨3782656,268853⟩ :=
  chunk [⟨3776512,268433⟩,⟨3778560,268576⟩,⟨3780608,268714⟩,⟨3782656,268853⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block479 : Chunk ⟨3782656,268853⟩ ⟨3790848,269380⟩ :=
  chunk [⟨3784704,268984⟩,⟨3786752,269128⟩,⟨3788800,269254⟩,⟨3790848,269380⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block480 : Chunk ⟨3790848,269380⟩ ⟨3799040,269923⟩ :=
  chunk [⟨3792896,269521⟩,⟨3794944,269639⟩,⟨3796992,269778⟩,⟨3799040,269923⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block481 : Chunk ⟨3799040,269923⟩ ⟨3807232,270465⟩ :=
  chunk [⟨3801088,270055⟩,⟨3803136,270189⟩,⟨3805184,270338⟩,⟨3807232,270465⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block482 : Chunk ⟨3807232,270465⟩ ⟨3815424,271015⟩ :=
  chunk [⟨3809280,270587⟩,⟨3811328,270743⟩,⟨3813376,270870⟩,⟨3815424,271015⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block483 : Chunk ⟨3815424,271015⟩ ⟨3823616,271579⟩ :=
  chunk [⟨3817472,271158⟩,⟨3819520,271296⟩,⟨3821568,271433⟩,⟨3823616,271579⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block484 : Chunk ⟨3823616,271579⟩ ⟨3831808,272117⟩ :=
  chunk [⟨3825664,271715⟩,⟨3827712,271834⟩,⟨3829760,271978⟩,⟨3831808,272117⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block485 : Chunk ⟨3831808,272117⟩ ⟨3840000,272645⟩ :=
  chunk [⟨3833856,272244⟩,⟨3834338,272275⟩,⟨3834339,272275⟩,⟨3835904,272376⟩,⟨3837952,272513⟩,⟨3840000,272645⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block486 : Chunk ⟨3840000,272645⟩ ⟨3848192,273193⟩ :=
  chunk [⟨3842048,272793⟩,⟨3844096,272924⟩,⟨3846144,273059⟩,⟨3848192,273193⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block487 : Chunk ⟨3848192,273193⟩ ⟨3856384,273729⟩ :=
  chunk [⟨3850240,273336⟩,⟨3852288,273464⟩,⟨3854336,273601⟩,⟨3856384,273729⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block488 : Chunk ⟨3856384,273729⟩ ⟨3864576,274269⟩ :=
  chunk [⟨3858432,273865⟩,⟨3860480,274007⟩,⟨3862528,274141⟩,⟨3864576,274269⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block489 : Chunk ⟨3864576,274269⟩ ⟨3872768,274789⟩ :=
  chunk [⟨3866624,274394⟩,⟨3868672,274537⟩,⟨3870720,274666⟩,⟨3872768,274789⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block490 : Chunk ⟨3872768,274789⟩ ⟨3880960,275335⟩ :=
  chunk [⟨3874816,274932⟩,⟨3876864,275061⟩,⟨3878912,275195⟩,⟨3880960,275335⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block491 : Chunk ⟨3880960,275335⟩ ⟨3889152,275869⟩ :=
  chunk [⟨3883008,275467⟩,⟨3885056,275597⟩,⟨3887104,275741⟩,⟨3889152,275869⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block492 : Chunk ⟨3889152,275869⟩ ⟨3897344,276436⟩ :=
  chunk [⟨3891200,276012⟩,⟨3893248,276159⟩,⟨3895296,276301⟩,⟨3897344,276436⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block493 : Chunk ⟨3897344,276436⟩ ⟨3905536,276957⟩ :=
  chunk [⟨3899392,276570⟩,⟨3901440,276697⟩,⟨3903488,276824⟩,⟨3905536,276957⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block494 : Chunk ⟨3905536,276957⟩ ⟨3913728,277506⟩ :=
  chunk [⟨3907584,277095⟩,⟨3909632,277237⟩,⟨3911680,277380⟩,⟨3913728,277506⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block495 : Chunk ⟨3913728,277506⟩ ⟨3921920,278038⟩ :=
  chunk [⟨3915776,277639⟩,⟨3917824,277769⟩,⟨3919872,277912⟩,⟨3921920,278038⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block496 : Chunk ⟨3921920,278038⟩ ⟨3930112,278599⟩ :=
  chunk [⟨3923968,278174⟩,⟨3926016,278318⟩,⟨3928064,278458⟩,⟨3930112,278599⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block497 : Chunk ⟨3930112,278599⟩ ⟨3938304,279134⟩ :=
  chunk [⟨3930196,278601⟩,⟨3930197,278602⟩,⟨3932160,278737⟩,⟨3934208,278866⟩,⟨3936256,278997⟩,⟨3938304,279134⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block498 : Chunk ⟨3938304,279134⟩ ⟨3946496,279682⟩ :=
  chunk [⟨3940352,279272⟩,⟨3942400,279403⟩,⟨3944448,279547⟩,⟨3946496,279682⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block499 : Chunk ⟨3946496,279682⟩ ⟨3954688,280215⟩ :=
  chunk [⟨3948544,279821⟩,⟨3950592,279962⟩,⟨3952640,280098⟩,⟨3954688,280215⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block500 : Chunk ⟨3954688,280215⟩ ⟨3962880,280746⟩ :=
  chunk [⟨3956736,280351⟩,⟨3958784,280484⟩,⟨3960832,280614⟩,⟨3962880,280746⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block501 : Chunk ⟨3962880,280746⟩ ⟨3971072,281272⟩ :=
  chunk [⟨3964928,280882⟩,⟨3966976,280998⟩,⟨3969024,281133⟩,⟨3971072,281272⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block502 : Chunk ⟨3971072,281272⟩ ⟨3979264,281831⟩ :=
  chunk [⟨3973120,281406⟩,⟨3975168,281550⟩,⟨3977216,281689⟩,⟨3979264,281831⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block503 : Chunk ⟨3979264,281831⟩ ⟨3987456,282345⟩ :=
  chunk [⟨3981312,281955⟩,⟨3983360,282086⟩,⟨3985408,282209⟩,⟨3987456,282345⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block504 : Chunk ⟨3987456,282345⟩ ⟨3995648,282873⟩ :=
  chunk [⟨3989504,282474⟩,⟨3991552,282594⟩,⟨3993600,282743⟩,⟨3995648,282873⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block505 : Chunk ⟨3995648,282873⟩ ⟨4003840,283400⟩ :=
  chunk [⟨3997696,282992⟩,⟨3999744,283131⟩,⟨4001792,283272⟩,⟨4003840,283400⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block506 : Chunk ⟨4003840,283400⟩ ⟨4012032,283946⟩ :=
  chunk [⟨4005888,283520⟩,⟨4007936,283675⟩,⟨4009984,283805⟩,⟨4012032,283946⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block507 : Chunk ⟨4012032,283946⟩ ⟨4020224,284476⟩ :=
  chunk [⟨4014080,284073⟩,⟨4016128,284218⟩,⟨4018176,284349⟩,⟨4020224,284476⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block508 : Chunk ⟨4020224,284476⟩ ⟨4028416,285029⟩ :=
  chunk [⟨4022272,284617⟩,⟨4024320,284760⟩,⟨4026368,284897⟩,⟨4028416,285029⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block509 : Chunk ⟨4028416,285029⟩ ⟨4036608,285582⟩ :=
  chunk [⟨4028450,285031⟩,⟨4028451,285031⟩,⟨4030464,285162⟩,⟨4032512,285298⟩,⟨4034560,285435⟩,⟨4036608,285582⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block510 : Chunk ⟨4036608,285582⟩ ⟨4044800,286142⟩ :=
  chunk [⟨4038656,285721⟩,⟨4040704,285861⟩,⟨4042752,286000⟩,⟨4044800,286142⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block511 : Chunk ⟨4044800,286142⟩ ⟨4052992,286682⟩ :=
  chunk [⟨4046848,286283⟩,⟨4048896,286421⟩,⟨4050944,286555⟩,⟨4052992,286682⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block512 : Chunk ⟨4052992,286682⟩ ⟨4061184,287212⟩ :=
  chunk [⟨4055040,286809⟩,⟨4057088,286934⟩,⟨4059136,287083⟩,⟨4061184,287212⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block513 : Chunk ⟨4061184,287212⟩ ⟨4069376,287748⟩ :=
  chunk [⟨4063232,287346⟩,⟨4065280,287473⟩,⟨4067328,287610⟩,⟨4069376,287748⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block514 : Chunk ⟨4069376,287748⟩ ⟨4077568,288293⟩ :=
  chunk [⟨4071424,287877⟩,⟨4073472,288015⟩,⟨4075520,288158⟩,⟨4077568,288293⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block515 : Chunk ⟨4077568,288293⟩ ⟨4085760,288825⟩ :=
  chunk [⟨4079616,288429⟩,⟨4081664,288568⟩,⟨4083712,288689⟩,⟨4085760,288825⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block516 : Chunk ⟨4085760,288825⟩ ⟨4093952,289376⟩ :=
  chunk [⟨4087808,288969⟩,⟨4089856,289101⟩,⟨4091904,289232⟩,⟨4093952,289376⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block517 : Chunk ⟨4093952,289376⟩ ⟨4102144,289904⟩ :=
  chunk [⟨4096000,289511⟩,⟨4098048,289643⟩,⟨4100096,289778⟩,⟨4102144,289904⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block518 : Chunk ⟨4102144,289904⟩ ⟨4110336,290460⟩ :=
  chunk [⟨4104192,290035⟩,⟨4106240,290177⟩,⟨4108288,290315⟩,⟨4110336,290460⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block519 : Chunk ⟨4110336,290460⟩ ⟨4118528,290975⟩ :=
  chunk [⟨4112384,290594⟩,⟨4114432,290715⟩,⟨4116480,290853⟩,⟨4118528,290975⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block520 : Chunk ⟨4118528,290975⟩ ⟨4126720,291502⟩ :=
  chunk [⟨4120576,291100⟩,⟨4122624,291231⟩,⟨4124672,291369⟩,⟨4126720,291502⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block521 : Chunk ⟨4126720,291502⟩ ⟨4134912,292023⟩ :=
  chunk [⟨4128768,291640⟩,⟨4129161,291666⟩,⟨4129162,291666⟩,⟨4130816,291768⟩,⟨4132864,291888⟩,⟨4134912,292023⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block522 : Chunk ⟨4134912,292023⟩ ⟨4143104,292552⟩ :=
  chunk [⟨4136960,292147⟩,⟨4139008,292283⟩,⟨4141056,292414⟩,⟨4143104,292552⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block523 : Chunk ⟨4143104,292552⟩ ⟨4151296,293101⟩ :=
  chunk [⟨4145152,292690⟩,⟨4147200,292813⟩,⟨4149248,292954⟩,⟨4151296,293101⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block524 : Chunk ⟨4151296,293101⟩ ⟨4159488,293639⟩ :=
  chunk [⟨4153344,293228⟩,⟨4155392,293363⟩,⟨4157440,293503⟩,⟨4159488,293639⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block525 : Chunk ⟨4159488,293639⟩ ⟨4167680,294201⟩ :=
  chunk [⟨4161536,293777⟩,⟨4163584,293926⟩,⟨4165632,294068⟩,⟨4167680,294201⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block526 : Chunk ⟨4167680,294201⟩ ⟨4175872,294720⟩ :=
  chunk [⟨4169728,294329⟩,⟨4171776,294454⟩,⟨4173824,294589⟩,⟨4175872,294720⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block527 : Chunk ⟨4175872,294720⟩ ⟨4184064,295263⟩ :=
  chunk [⟨4177920,294847⟩,⟨4179968,294992⟩,⟨4182016,295122⟩,⟨4184064,295263⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block528 : Chunk ⟨4184064,295263⟩ ⟨4192256,295818⟩ :=
  chunk [⟨4186112,295410⟩,⟨4188160,295540⟩,⟨4190208,295685⟩,⟨4192256,295818⟩] (by decide +kernel) (by decide +kernel)
set_option maxRecDepth 8192 in
private def block529 : Chunk ⟨4192256,295818⟩ ⟨4194303,295947⟩ :=
  chunk [⟨4194303,295947⟩] (by decide +kernel) (by decide +kernel)
private def part0_1 := joinChunk block0 block1
private def part0_2 := joinChunk part0_1 block2
private def part3_4 := joinChunk block3 block4
private def part0_4 := joinChunk part0_2 part3_4
private def part5_6 := joinChunk block5 block6
private def part7_8 := joinChunk block7 block8
private def part5_8 := joinChunk part5_6 part7_8
private def part0_8 := joinChunk part0_4 part5_8
private def part9_10 := joinChunk block9 block10
private def part11_12 := joinChunk block11 block12
private def part9_12 := joinChunk part9_10 part11_12
private def part13_14 := joinChunk block13 block14
private def part15_16 := joinChunk block15 block16
private def part13_16 := joinChunk part13_14 part15_16
private def part9_16 := joinChunk part9_12 part13_16
private def part0_16 := joinChunk part0_8 part9_16
private def part17_18 := joinChunk block17 block18
private def part17_19 := joinChunk part17_18 block19
private def part20_21 := joinChunk block20 block21
private def part17_21 := joinChunk part17_19 part20_21
private def part22_23 := joinChunk block22 block23
private def part24_25 := joinChunk block24 block25
private def part22_25 := joinChunk part22_23 part24_25
private def part17_25 := joinChunk part17_21 part22_25
private def part26_27 := joinChunk block26 block27
private def part28_29 := joinChunk block28 block29
private def part26_29 := joinChunk part26_27 part28_29
private def part30_31 := joinChunk block30 block31
private def part32_33 := joinChunk block32 block33
private def part30_33 := joinChunk part30_31 part32_33
private def part26_33 := joinChunk part26_29 part30_33
private def part17_33 := joinChunk part17_25 part26_33
private def part0_33 := joinChunk part0_16 part17_33
private def part34_35 := joinChunk block34 block35
private def part34_36 := joinChunk part34_35 block36
private def part37_38 := joinChunk block37 block38
private def part34_38 := joinChunk part34_36 part37_38
private def part39_40 := joinChunk block39 block40
private def part41_42 := joinChunk block41 block42
private def part39_42 := joinChunk part39_40 part41_42
private def part34_42 := joinChunk part34_38 part39_42
private def part43_44 := joinChunk block43 block44
private def part45_46 := joinChunk block45 block46
private def part43_46 := joinChunk part43_44 part45_46
private def part47_48 := joinChunk block47 block48
private def part49_50 := joinChunk block49 block50
private def part47_50 := joinChunk part47_48 part49_50
private def part43_50 := joinChunk part43_46 part47_50
private def part34_50 := joinChunk part34_42 part43_50
private def part51_52 := joinChunk block51 block52
private def part53_54 := joinChunk block53 block54
private def part51_54 := joinChunk part51_52 part53_54
private def part55_56 := joinChunk block55 block56
private def part57_58 := joinChunk block57 block58
private def part55_58 := joinChunk part55_56 part57_58
private def part51_58 := joinChunk part51_54 part55_58
private def part59_60 := joinChunk block59 block60
private def part61_62 := joinChunk block61 block62
private def part59_62 := joinChunk part59_60 part61_62
private def part63_64 := joinChunk block63 block64
private def part65_66 := joinChunk block65 block66
private def part63_66 := joinChunk part63_64 part65_66
private def part59_66 := joinChunk part59_62 part63_66
private def part51_66 := joinChunk part51_58 part59_66
private def part34_66 := joinChunk part34_50 part51_66
private def part0_66 := joinChunk part0_33 part34_66
private def part67_68 := joinChunk block67 block68
private def part67_69 := joinChunk part67_68 block69
private def part70_71 := joinChunk block70 block71
private def part67_71 := joinChunk part67_69 part70_71
private def part72_73 := joinChunk block72 block73
private def part74_75 := joinChunk block74 block75
private def part72_75 := joinChunk part72_73 part74_75
private def part67_75 := joinChunk part67_71 part72_75
private def part76_77 := joinChunk block76 block77
private def part78_79 := joinChunk block78 block79
private def part76_79 := joinChunk part76_77 part78_79
private def part80_81 := joinChunk block80 block81
private def part82_83 := joinChunk block82 block83
private def part80_83 := joinChunk part80_81 part82_83
private def part76_83 := joinChunk part76_79 part80_83
private def part67_83 := joinChunk part67_75 part76_83
private def part84_85 := joinChunk block84 block85
private def part86_87 := joinChunk block86 block87
private def part84_87 := joinChunk part84_85 part86_87
private def part88_89 := joinChunk block88 block89
private def part90_91 := joinChunk block90 block91
private def part88_91 := joinChunk part88_89 part90_91
private def part84_91 := joinChunk part84_87 part88_91
private def part92_93 := joinChunk block92 block93
private def part94_95 := joinChunk block94 block95
private def part92_95 := joinChunk part92_93 part94_95
private def part96_97 := joinChunk block96 block97
private def part98_99 := joinChunk block98 block99
private def part96_99 := joinChunk part96_97 part98_99
private def part92_99 := joinChunk part92_95 part96_99
private def part84_99 := joinChunk part84_91 part92_99
private def part67_99 := joinChunk part67_83 part84_99
private def part100_101 := joinChunk block100 block101
private def part100_102 := joinChunk part100_101 block102
private def part103_104 := joinChunk block103 block104
private def part100_104 := joinChunk part100_102 part103_104
private def part105_106 := joinChunk block105 block106
private def part107_108 := joinChunk block107 block108
private def part105_108 := joinChunk part105_106 part107_108
private def part100_108 := joinChunk part100_104 part105_108
private def part109_110 := joinChunk block109 block110
private def part111_112 := joinChunk block111 block112
private def part109_112 := joinChunk part109_110 part111_112
private def part113_114 := joinChunk block113 block114
private def part115_116 := joinChunk block115 block116
private def part113_116 := joinChunk part113_114 part115_116
private def part109_116 := joinChunk part109_112 part113_116
private def part100_116 := joinChunk part100_108 part109_116
private def part117_118 := joinChunk block117 block118
private def part119_120 := joinChunk block119 block120
private def part117_120 := joinChunk part117_118 part119_120
private def part121_122 := joinChunk block121 block122
private def part123_124 := joinChunk block123 block124
private def part121_124 := joinChunk part121_122 part123_124
private def part117_124 := joinChunk part117_120 part121_124
private def part125_126 := joinChunk block125 block126
private def part127_128 := joinChunk block127 block128
private def part125_128 := joinChunk part125_126 part127_128
private def part129_130 := joinChunk block129 block130
private def part131_132 := joinChunk block131 block132
private def part129_132 := joinChunk part129_130 part131_132
private def part125_132 := joinChunk part125_128 part129_132
private def part117_132 := joinChunk part117_124 part125_132
private def part100_132 := joinChunk part100_116 part117_132
private def part67_132 := joinChunk part67_99 part100_132
private def part0_132 := joinChunk part0_66 part67_132
private def part133_134 := joinChunk block133 block134
private def part133_135 := joinChunk part133_134 block135
private def part136_137 := joinChunk block136 block137
private def part133_137 := joinChunk part133_135 part136_137
private def part138_139 := joinChunk block138 block139
private def part140_141 := joinChunk block140 block141
private def part138_141 := joinChunk part138_139 part140_141
private def part133_141 := joinChunk part133_137 part138_141
private def part142_143 := joinChunk block142 block143
private def part144_145 := joinChunk block144 block145
private def part142_145 := joinChunk part142_143 part144_145
private def part146_147 := joinChunk block146 block147
private def part148_149 := joinChunk block148 block149
private def part146_149 := joinChunk part146_147 part148_149
private def part142_149 := joinChunk part142_145 part146_149
private def part133_149 := joinChunk part133_141 part142_149
private def part150_151 := joinChunk block150 block151
private def part152_153 := joinChunk block152 block153
private def part150_153 := joinChunk part150_151 part152_153
private def part154_155 := joinChunk block154 block155
private def part156_157 := joinChunk block156 block157
private def part154_157 := joinChunk part154_155 part156_157
private def part150_157 := joinChunk part150_153 part154_157
private def part158_159 := joinChunk block158 block159
private def part160_161 := joinChunk block160 block161
private def part158_161 := joinChunk part158_159 part160_161
private def part162_163 := joinChunk block162 block163
private def part164_165 := joinChunk block164 block165
private def part162_165 := joinChunk part162_163 part164_165
private def part158_165 := joinChunk part158_161 part162_165
private def part150_165 := joinChunk part150_157 part158_165
private def part133_165 := joinChunk part133_149 part150_165
private def part166_167 := joinChunk block166 block167
private def part166_168 := joinChunk part166_167 block168
private def part169_170 := joinChunk block169 block170
private def part166_170 := joinChunk part166_168 part169_170
private def part171_172 := joinChunk block171 block172
private def part173_174 := joinChunk block173 block174
private def part171_174 := joinChunk part171_172 part173_174
private def part166_174 := joinChunk part166_170 part171_174
private def part175_176 := joinChunk block175 block176
private def part177_178 := joinChunk block177 block178
private def part175_178 := joinChunk part175_176 part177_178
private def part179_180 := joinChunk block179 block180
private def part181_182 := joinChunk block181 block182
private def part179_182 := joinChunk part179_180 part181_182
private def part175_182 := joinChunk part175_178 part179_182
private def part166_182 := joinChunk part166_174 part175_182
private def part183_184 := joinChunk block183 block184
private def part185_186 := joinChunk block185 block186
private def part183_186 := joinChunk part183_184 part185_186
private def part187_188 := joinChunk block187 block188
private def part189_190 := joinChunk block189 block190
private def part187_190 := joinChunk part187_188 part189_190
private def part183_190 := joinChunk part183_186 part187_190
private def part191_192 := joinChunk block191 block192
private def part193_194 := joinChunk block193 block194
private def part191_194 := joinChunk part191_192 part193_194
private def part195_196 := joinChunk block195 block196
private def part197_198 := joinChunk block197 block198
private def part195_198 := joinChunk part195_196 part197_198
private def part191_198 := joinChunk part191_194 part195_198
private def part183_198 := joinChunk part183_190 part191_198
private def part166_198 := joinChunk part166_182 part183_198
private def part133_198 := joinChunk part133_165 part166_198
private def part199_200 := joinChunk block199 block200
private def part199_201 := joinChunk part199_200 block201
private def part202_203 := joinChunk block202 block203
private def part199_203 := joinChunk part199_201 part202_203
private def part204_205 := joinChunk block204 block205
private def part206_207 := joinChunk block206 block207
private def part204_207 := joinChunk part204_205 part206_207
private def part199_207 := joinChunk part199_203 part204_207
private def part208_209 := joinChunk block208 block209
private def part210_211 := joinChunk block210 block211
private def part208_211 := joinChunk part208_209 part210_211
private def part212_213 := joinChunk block212 block213
private def part214_215 := joinChunk block214 block215
private def part212_215 := joinChunk part212_213 part214_215
private def part208_215 := joinChunk part208_211 part212_215
private def part199_215 := joinChunk part199_207 part208_215
private def part216_217 := joinChunk block216 block217
private def part218_219 := joinChunk block218 block219
private def part216_219 := joinChunk part216_217 part218_219
private def part220_221 := joinChunk block220 block221
private def part222_223 := joinChunk block222 block223
private def part220_223 := joinChunk part220_221 part222_223
private def part216_223 := joinChunk part216_219 part220_223
private def part224_225 := joinChunk block224 block225
private def part226_227 := joinChunk block226 block227
private def part224_227 := joinChunk part224_225 part226_227
private def part228_229 := joinChunk block228 block229
private def part230_231 := joinChunk block230 block231
private def part228_231 := joinChunk part228_229 part230_231
private def part224_231 := joinChunk part224_227 part228_231
private def part216_231 := joinChunk part216_223 part224_231
private def part199_231 := joinChunk part199_215 part216_231
private def part232_233 := joinChunk block232 block233
private def part232_234 := joinChunk part232_233 block234
private def part235_236 := joinChunk block235 block236
private def part232_236 := joinChunk part232_234 part235_236
private def part237_238 := joinChunk block237 block238
private def part239_240 := joinChunk block239 block240
private def part237_240 := joinChunk part237_238 part239_240
private def part232_240 := joinChunk part232_236 part237_240
private def part241_242 := joinChunk block241 block242
private def part243_244 := joinChunk block243 block244
private def part241_244 := joinChunk part241_242 part243_244
private def part245_246 := joinChunk block245 block246
private def part247_248 := joinChunk block247 block248
private def part245_248 := joinChunk part245_246 part247_248
private def part241_248 := joinChunk part241_244 part245_248
private def part232_248 := joinChunk part232_240 part241_248
private def part249_250 := joinChunk block249 block250
private def part251_252 := joinChunk block251 block252
private def part249_252 := joinChunk part249_250 part251_252
private def part253_254 := joinChunk block253 block254
private def part255_256 := joinChunk block255 block256
private def part253_256 := joinChunk part253_254 part255_256
private def part249_256 := joinChunk part249_252 part253_256
private def part257_258 := joinChunk block257 block258
private def part259_260 := joinChunk block259 block260
private def part257_260 := joinChunk part257_258 part259_260
private def part261_262 := joinChunk block261 block262
private def part263_264 := joinChunk block263 block264
private def part261_264 := joinChunk part261_262 part263_264
private def part257_264 := joinChunk part257_260 part261_264
private def part249_264 := joinChunk part249_256 part257_264
private def part232_264 := joinChunk part232_248 part249_264
private def part199_264 := joinChunk part199_231 part232_264
private def part133_264 := joinChunk part133_198 part199_264
private def part0_264 := joinChunk part0_132 part133_264
private def part265_266 := joinChunk block265 block266
private def part265_267 := joinChunk part265_266 block267
private def part268_269 := joinChunk block268 block269
private def part265_269 := joinChunk part265_267 part268_269
private def part270_271 := joinChunk block270 block271
private def part272_273 := joinChunk block272 block273
private def part270_273 := joinChunk part270_271 part272_273
private def part265_273 := joinChunk part265_269 part270_273
private def part274_275 := joinChunk block274 block275
private def part276_277 := joinChunk block276 block277
private def part274_277 := joinChunk part274_275 part276_277
private def part278_279 := joinChunk block278 block279
private def part280_281 := joinChunk block280 block281
private def part278_281 := joinChunk part278_279 part280_281
private def part274_281 := joinChunk part274_277 part278_281
private def part265_281 := joinChunk part265_273 part274_281
private def part282_283 := joinChunk block282 block283
private def part282_284 := joinChunk part282_283 block284
private def part285_286 := joinChunk block285 block286
private def part282_286 := joinChunk part282_284 part285_286
private def part287_288 := joinChunk block287 block288
private def part289_290 := joinChunk block289 block290
private def part287_290 := joinChunk part287_288 part289_290
private def part282_290 := joinChunk part282_286 part287_290
private def part291_292 := joinChunk block291 block292
private def part293_294 := joinChunk block293 block294
private def part291_294 := joinChunk part291_292 part293_294
private def part295_296 := joinChunk block295 block296
private def part297_298 := joinChunk block297 block298
private def part295_298 := joinChunk part295_296 part297_298
private def part291_298 := joinChunk part291_294 part295_298
private def part282_298 := joinChunk part282_290 part291_298
private def part265_298 := joinChunk part265_281 part282_298
private def part299_300 := joinChunk block299 block300
private def part299_301 := joinChunk part299_300 block301
private def part302_303 := joinChunk block302 block303
private def part299_303 := joinChunk part299_301 part302_303
private def part304_305 := joinChunk block304 block305
private def part306_307 := joinChunk block306 block307
private def part304_307 := joinChunk part304_305 part306_307
private def part299_307 := joinChunk part299_303 part304_307
private def part308_309 := joinChunk block308 block309
private def part310_311 := joinChunk block310 block311
private def part308_311 := joinChunk part308_309 part310_311
private def part312_313 := joinChunk block312 block313
private def part314_315 := joinChunk block314 block315
private def part312_315 := joinChunk part312_313 part314_315
private def part308_315 := joinChunk part308_311 part312_315
private def part299_315 := joinChunk part299_307 part308_315
private def part316_317 := joinChunk block316 block317
private def part318_319 := joinChunk block318 block319
private def part316_319 := joinChunk part316_317 part318_319
private def part320_321 := joinChunk block320 block321
private def part322_323 := joinChunk block322 block323
private def part320_323 := joinChunk part320_321 part322_323
private def part316_323 := joinChunk part316_319 part320_323
private def part324_325 := joinChunk block324 block325
private def part326_327 := joinChunk block326 block327
private def part324_327 := joinChunk part324_325 part326_327
private def part328_329 := joinChunk block328 block329
private def part330_331 := joinChunk block330 block331
private def part328_331 := joinChunk part328_329 part330_331
private def part324_331 := joinChunk part324_327 part328_331
private def part316_331 := joinChunk part316_323 part324_331
private def part299_331 := joinChunk part299_315 part316_331
private def part265_331 := joinChunk part265_298 part299_331
private def part332_333 := joinChunk block332 block333
private def part332_334 := joinChunk part332_333 block334
private def part335_336 := joinChunk block335 block336
private def part332_336 := joinChunk part332_334 part335_336
private def part337_338 := joinChunk block337 block338
private def part339_340 := joinChunk block339 block340
private def part337_340 := joinChunk part337_338 part339_340
private def part332_340 := joinChunk part332_336 part337_340
private def part341_342 := joinChunk block341 block342
private def part343_344 := joinChunk block343 block344
private def part341_344 := joinChunk part341_342 part343_344
private def part345_346 := joinChunk block345 block346
private def part347_348 := joinChunk block347 block348
private def part345_348 := joinChunk part345_346 part347_348
private def part341_348 := joinChunk part341_344 part345_348
private def part332_348 := joinChunk part332_340 part341_348
private def part349_350 := joinChunk block349 block350
private def part351_352 := joinChunk block351 block352
private def part349_352 := joinChunk part349_350 part351_352
private def part353_354 := joinChunk block353 block354
private def part355_356 := joinChunk block355 block356
private def part353_356 := joinChunk part353_354 part355_356
private def part349_356 := joinChunk part349_352 part353_356
private def part357_358 := joinChunk block357 block358
private def part359_360 := joinChunk block359 block360
private def part357_360 := joinChunk part357_358 part359_360
private def part361_362 := joinChunk block361 block362
private def part363_364 := joinChunk block363 block364
private def part361_364 := joinChunk part361_362 part363_364
private def part357_364 := joinChunk part357_360 part361_364
private def part349_364 := joinChunk part349_356 part357_364
private def part332_364 := joinChunk part332_348 part349_364
private def part365_366 := joinChunk block365 block366
private def part365_367 := joinChunk part365_366 block367
private def part368_369 := joinChunk block368 block369
private def part365_369 := joinChunk part365_367 part368_369
private def part370_371 := joinChunk block370 block371
private def part372_373 := joinChunk block372 block373
private def part370_373 := joinChunk part370_371 part372_373
private def part365_373 := joinChunk part365_369 part370_373
private def part374_375 := joinChunk block374 block375
private def part376_377 := joinChunk block376 block377
private def part374_377 := joinChunk part374_375 part376_377
private def part378_379 := joinChunk block378 block379
private def part380_381 := joinChunk block380 block381
private def part378_381 := joinChunk part378_379 part380_381
private def part374_381 := joinChunk part374_377 part378_381
private def part365_381 := joinChunk part365_373 part374_381
private def part382_383 := joinChunk block382 block383
private def part384_385 := joinChunk block384 block385
private def part382_385 := joinChunk part382_383 part384_385
private def part386_387 := joinChunk block386 block387
private def part388_389 := joinChunk block388 block389
private def part386_389 := joinChunk part386_387 part388_389
private def part382_389 := joinChunk part382_385 part386_389
private def part390_391 := joinChunk block390 block391
private def part392_393 := joinChunk block392 block393
private def part390_393 := joinChunk part390_391 part392_393
private def part394_395 := joinChunk block394 block395
private def part396_397 := joinChunk block396 block397
private def part394_397 := joinChunk part394_395 part396_397
private def part390_397 := joinChunk part390_393 part394_397
private def part382_397 := joinChunk part382_389 part390_397
private def part365_397 := joinChunk part365_381 part382_397
private def part332_397 := joinChunk part332_364 part365_397
private def part265_397 := joinChunk part265_331 part332_397
private def part398_399 := joinChunk block398 block399
private def part398_400 := joinChunk part398_399 block400
private def part401_402 := joinChunk block401 block402
private def part398_402 := joinChunk part398_400 part401_402
private def part403_404 := joinChunk block403 block404
private def part405_406 := joinChunk block405 block406
private def part403_406 := joinChunk part403_404 part405_406
private def part398_406 := joinChunk part398_402 part403_406
private def part407_408 := joinChunk block407 block408
private def part409_410 := joinChunk block409 block410
private def part407_410 := joinChunk part407_408 part409_410
private def part411_412 := joinChunk block411 block412
private def part413_414 := joinChunk block413 block414
private def part411_414 := joinChunk part411_412 part413_414
private def part407_414 := joinChunk part407_410 part411_414
private def part398_414 := joinChunk part398_406 part407_414
private def part415_416 := joinChunk block415 block416
private def part417_418 := joinChunk block417 block418
private def part415_418 := joinChunk part415_416 part417_418
private def part419_420 := joinChunk block419 block420
private def part421_422 := joinChunk block421 block422
private def part419_422 := joinChunk part419_420 part421_422
private def part415_422 := joinChunk part415_418 part419_422
private def part423_424 := joinChunk block423 block424
private def part425_426 := joinChunk block425 block426
private def part423_426 := joinChunk part423_424 part425_426
private def part427_428 := joinChunk block427 block428
private def part429_430 := joinChunk block429 block430
private def part427_430 := joinChunk part427_428 part429_430
private def part423_430 := joinChunk part423_426 part427_430
private def part415_430 := joinChunk part415_422 part423_430
private def part398_430 := joinChunk part398_414 part415_430
private def part431_432 := joinChunk block431 block432
private def part431_433 := joinChunk part431_432 block433
private def part434_435 := joinChunk block434 block435
private def part431_435 := joinChunk part431_433 part434_435
private def part436_437 := joinChunk block436 block437
private def part438_439 := joinChunk block438 block439
private def part436_439 := joinChunk part436_437 part438_439
private def part431_439 := joinChunk part431_435 part436_439
private def part440_441 := joinChunk block440 block441
private def part442_443 := joinChunk block442 block443
private def part440_443 := joinChunk part440_441 part442_443
private def part444_445 := joinChunk block444 block445
private def part446_447 := joinChunk block446 block447
private def part444_447 := joinChunk part444_445 part446_447
private def part440_447 := joinChunk part440_443 part444_447
private def part431_447 := joinChunk part431_439 part440_447
private def part448_449 := joinChunk block448 block449
private def part450_451 := joinChunk block450 block451
private def part448_451 := joinChunk part448_449 part450_451
private def part452_453 := joinChunk block452 block453
private def part454_455 := joinChunk block454 block455
private def part452_455 := joinChunk part452_453 part454_455
private def part448_455 := joinChunk part448_451 part452_455
private def part456_457 := joinChunk block456 block457
private def part458_459 := joinChunk block458 block459
private def part456_459 := joinChunk part456_457 part458_459
private def part460_461 := joinChunk block460 block461
private def part462_463 := joinChunk block462 block463
private def part460_463 := joinChunk part460_461 part462_463
private def part456_463 := joinChunk part456_459 part460_463
private def part448_463 := joinChunk part448_455 part456_463
private def part431_463 := joinChunk part431_447 part448_463
private def part398_463 := joinChunk part398_430 part431_463
private def part464_465 := joinChunk block464 block465
private def part464_466 := joinChunk part464_465 block466
private def part467_468 := joinChunk block467 block468
private def part464_468 := joinChunk part464_466 part467_468
private def part469_470 := joinChunk block469 block470
private def part471_472 := joinChunk block471 block472
private def part469_472 := joinChunk part469_470 part471_472
private def part464_472 := joinChunk part464_468 part469_472
private def part473_474 := joinChunk block473 block474
private def part475_476 := joinChunk block475 block476
private def part473_476 := joinChunk part473_474 part475_476
private def part477_478 := joinChunk block477 block478
private def part479_480 := joinChunk block479 block480
private def part477_480 := joinChunk part477_478 part479_480
private def part473_480 := joinChunk part473_476 part477_480
private def part464_480 := joinChunk part464_472 part473_480
private def part481_482 := joinChunk block481 block482
private def part483_484 := joinChunk block483 block484
private def part481_484 := joinChunk part481_482 part483_484
private def part485_486 := joinChunk block485 block486
private def part487_488 := joinChunk block487 block488
private def part485_488 := joinChunk part485_486 part487_488
private def part481_488 := joinChunk part481_484 part485_488
private def part489_490 := joinChunk block489 block490
private def part491_492 := joinChunk block491 block492
private def part489_492 := joinChunk part489_490 part491_492
private def part493_494 := joinChunk block493 block494
private def part495_496 := joinChunk block495 block496
private def part493_496 := joinChunk part493_494 part495_496
private def part489_496 := joinChunk part489_492 part493_496
private def part481_496 := joinChunk part481_488 part489_496
private def part464_496 := joinChunk part464_480 part481_496
private def part497_498 := joinChunk block497 block498
private def part497_499 := joinChunk part497_498 block499
private def part500_501 := joinChunk block500 block501
private def part497_501 := joinChunk part497_499 part500_501
private def part502_503 := joinChunk block502 block503
private def part504_505 := joinChunk block504 block505
private def part502_505 := joinChunk part502_503 part504_505
private def part497_505 := joinChunk part497_501 part502_505
private def part506_507 := joinChunk block506 block507
private def part508_509 := joinChunk block508 block509
private def part506_509 := joinChunk part506_507 part508_509
private def part510_511 := joinChunk block510 block511
private def part512_513 := joinChunk block512 block513
private def part510_513 := joinChunk part510_511 part512_513
private def part506_513 := joinChunk part506_509 part510_513
private def part497_513 := joinChunk part497_505 part506_513
private def part514_515 := joinChunk block514 block515
private def part516_517 := joinChunk block516 block517
private def part514_517 := joinChunk part514_515 part516_517
private def part518_519 := joinChunk block518 block519
private def part520_521 := joinChunk block520 block521
private def part518_521 := joinChunk part518_519 part520_521
private def part514_521 := joinChunk part514_517 part518_521
private def part522_523 := joinChunk block522 block523
private def part524_525 := joinChunk block524 block525
private def part522_525 := joinChunk part522_523 part524_525
private def part526_527 := joinChunk block526 block527
private def part528_529 := joinChunk block528 block529
private def part526_529 := joinChunk part526_527 part528_529
private def part522_529 := joinChunk part522_525 part526_529
private def part514_529 := joinChunk part514_521 part522_529
private def part497_529 := joinChunk part497_513 part514_529
private def part464_529 := joinChunk part464_496 part497_529
private def part398_529 := joinChunk part398_463 part464_529
private def part265_529 := joinChunk part265_397 part398_529
private def part0_529 := joinChunk part0_264 part265_529
def tab := part0_529.accepts
theorem table_sound : ∀ r, tab r → r.sound := (part0_529.sound (by simp [Px.sound])).1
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
