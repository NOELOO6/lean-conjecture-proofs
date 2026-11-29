module

public import Conjectures.BalancePartitions

/-! # The large values predicted from Irwin's sum

For G(d,x) = nested(d,x+1), increasing x by one adds three terms.
Factorial-scaled integer polynomials satisfy this difference equation and
its value at zero. All certificate identities are polynomial identities
in an arbitrary integer x.
-/

@[expose] public section
namespace Conjectures.Balance
open Finset

def evalList : List ℤ → ℤ → ℤ
  | [],_ => 0
  | c::rest,x => c+x*evalList rest x

def coefficients (d : Fin 13) : List ℤ :=
  match d.val with
  | 0 => [1]
  | 1 => [2, 3]
  | 2 => [14, 39, 27]
  | 3 => [282, 1179, 1620, 729]
  | 4 => [16368, 92970, 193995, 176418, 59049]
  | 5 => [2775840, 20094408, 56930850, 78998085, 53734590, 14348907]
  | 6 => [1377951120, 12206765232, 44111958642, 83237712075, 86544281115, 47050066053, 10460353203]
  | 7 => [2004569269920, 21137150289888, 93589315548750, 225391969822509, 318872676131730, 265145503158522, 120084854770440, 22876792454961]
  | 8 => [8568859205733120, 105282192591821520, 555095803870966140, 1638336609419779836, 2958865183870904889, 3348456383750874480, 2319972761714997690, 900522058197084804, 150094635296999121]
  | 9 => [107943870124124052480, 1518420754397484883296, 9327704334232585675320, 32785212242856985458156, 72569901271799683476522, 104845871748606900029811, 98871933865243152140100, 58714938945276050855214, 19941273056288709217818, 2954312706550833698643]
  | 10 => [4017454566655006335398400, 63752572922646264414806880, 448352736238781815530831912, 1836135858617953546073060700, 4840197642825187789674769770, 8570884202666389675930882275, 10318900670724805478469444231, 8340706117829326286395266750, 4333922733458400469685562780, 1308361696786634965949532195, 174449211009120179071170507]
  | 11 => [442680681874338121322527372800, 7828829990814709873473589510560, 62117139120815545670491697708280, 291232683977128974154165213611324, 894508002186719066063969032597770, 1886385413228543758420456573880775, 2783618522841714269052938085165600, 2872558050218333443994699301483447, 2031629051579821692085540284843330, 938357808534880189094899196475165, 254950543921388776905352849160220, 30903154382632612361920641803529]
  | _ => [144659694736158500567046618251827200, 2822968572031957675892400046230341760, 24963740093269270624329764568427196160, 132048125340132526544768206916981260584, 464324332984763553520182801202775301684, 1140919062719453266916901092026949333190, 2005021801472013284166283932560980791495, 2536009825489318719618081225963654904002, 2289904873494225108365117100792337737327, 1439593596418144158678920387182528257450, 598419704236695371530097323037798876445, 147808736704882775418246124444457887014, 16423203268260658146231467800709255289]

private theorem difference_cert (d : Fin 12) (x : ℤ) :
    evalList (coefficients d.succ) (x+1)=evalList (coefficients d.succ) x+
      ((d.val:ℤ)+1)*(evalList (coefficients d.castSucc) (3*x+2)+
        evalList (coefficients d.castSucc) (3*x+3)+evalList (coefficients d.castSucc) (3*x+4)) := by
  fin_cases d <;> norm_num [coefficients,evalList,Fin.succ,Fin.castSucc] <;> ring

private theorem initial_cert : ∀ d : Fin 12,
    evalList (coefficients d.succ) 0=
      ((d.val:ℤ)+1)*(evalList (coefficients d.castSucc) 0+evalList (coefficients d.castSucc) 1) := by
  decide +kernel

private theorem as_range (r z : ℕ) : nested (r+1) (z+1)=∑ j∈range (3*z+2),nested r (j+1) := by
  rw [nested]
  have h : Icc 1 (3*(z+1)-1)=Ico 1 (3*z+3) := by ext j; simp; omega
  rw [h,sum_Ico_eq_sum_range,show 3*z+3-1=3*z+2 by omega]
  apply sum_congr rfl
  intro j _
  rw [Nat.add_comm 1 j]

private theorem initial_sum (r : ℕ) : nested (r+1) 1=nested r 1+nested r 2 := by
  simpa [sum_range_succ] using as_range r 0

private theorem difference_sum (d z : ℕ) :
    nested (d+1) (z+1+1)=nested (d+1) (z+1)+
      (nested d (3*z+2+1)+nested d (3*z+3+1)+nested d (3*z+4+1)) := by
  rw [as_range,as_range,show 3*(z+1)+2=3*z+2+1+1+1 by omega]
  rw [sum_range_succ,sum_range_succ,sum_range_succ]
  omega

theorem evaluation (d : ℕ) (hd : d<13) (x : ℕ) :
    evalList (coefficients ⟨d,hd⟩) (x:ℤ)=(d.factorial:ℤ)*(nested d (x+1):ℤ) := by
  induction d generalizing x with
  | zero => simp [coefficients,evalList,nested]
  | succ d ih =>
    let k : Fin 12 := ⟨d,by omega⟩
    have prev (y : ℕ) : evalList (coefficients k.castSucc) (y:ℤ)=
        (d.factorial:ℤ)*(nested d (y+1):ℤ) := ih (by omega) y
    change evalList (coefficients k.succ) (x:ℤ)=_
    induction x with
    | zero =>
      rw [Nat.cast_zero,initial_cert,show (1:ℤ)=(1:ℕ) by simp,← Nat.cast_zero (R:=ℤ),prev,prev]
      simp only [zero_add,initial_sum,Nat.factorial_succ,Nat.cast_mul,Nat.cast_add,Nat.cast_one]
      dsimp only [k]
      ring
    | succ x hx =>
      rw [Nat.cast_succ,difference_cert,hx]
      have e (j : ℕ) : (3:ℤ)*x+j=((3*x+j:ℕ):ℤ) := by push_cast; rfl
      have e₂ := e 2
      have e₃ := e 3
      have e₄ := e 4
      norm_num only [Nat.cast_ofNat] at e₂ e₃ e₄
      rw [e₂,e₃,e₄,prev,prev,prev,difference_sum,Nat.factorial_succ]
      push_cast
      dsimp only [k]
      ring

theorem predictions :
    Nat.card (Partition (3^11))=1107102779611719118 ∧
    Nat.card (Partition (3^12))=11090084422457163934046 ∧
    Nat.card (Partition (3^13))=302002529294596303158583642 := by
  rw [partition_count 10,partition_count 11,partition_count 12]
  have term (d v : ℕ) (hd : d<13)
      (h : evalList (coefficients ⟨d,hd⟩) 0=(d.factorial:ℤ)*v) : nested d 1=v := by
    have e:=evaluation d hd 0
    simp only [Nat.cast_zero,zero_add] at e
    have eq := mul_left_cancel₀ (by exact_mod_cast Nat.factorial_ne_zero d : (d.factorial:ℤ)≠0) (e.symm.trans h)
    exact_mod_cast eq
  exact ⟨term 10 _ (by decide) (by decide +kernel),term 11 _ (by decide) (by decide +kernel),
    term 12 _ (by decide) (by decide +kernel)⟩

end Conjectures.Balance
