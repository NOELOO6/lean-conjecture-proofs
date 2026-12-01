import MeisselCounter
namespace FiroozCount

theorem factorial_test {n k : ℕ} (above : k<n) (big : 2≤n) (cap : n<(k+1)^2) :
    n.Coprime k.factorial ↔ n.Prime := by
  constructor
  · intro h
    by_contra hn
    have low := minFac_gt (by omega : 1<n) h
    have sq := Nat.minFac_sq_le_self (by omega : 0<n) hn
    exact cap.not_ge ((Nat.pow_le_pow_left low 2).trans sq)
  · intro hp
    exact hp.coprime_iff_not_dvd.mpr (fun d => above.not_ge (hp.dvd_factorial.mp d))

def thirtyOne : ℕ := 0x1956ad0aae33a4560c5cd2c000000
def thousand : ℕ := 0x2a2a773338969b740de6e2b291fd8dd6ee62a2b41525ab61cbe52489b6cf344c23231711b6d9f34e0f13ab50eaf1ad3dd92771ec26b4b9ea80411c866b1ccbd855f8326edab10832755e1682d3e7a91335e3670329bc1571b5208d72f7d6be81483a6e6708abf913b789f41838e9a73c1ba82e3a956570405a660a17e1125838bc810c8d2c63915481914ea202867a563a41b6aefef5feac300a78803a30eb995208842ebeba8729397a8cd9087e28fb155a3de0f18dd90e64a9293af6487a5aabdab855fa254fcbdc9f1116060bc2e2b4410e55e7368b844d9bf0aeca92deb017def69af777e8d4edb1f1b926ae01df3366abb9e4568fc08fe255b68bca0e48382a8e6df1c7b0ba33bc2225cc512b39176a26b13098e733e51417224be36fbd933a8a7d98a08f356cf010f0fc59b9f1e32d3fb43209a82fa0e7f69e302fcb0f20362b86cbbeb08b81b1ba07f08ab119ce5e092d09996b710588779327d91ee80eb679a99f0fdca7eb4a50ef174295e94d590e3cf8bf37d23e5b22dcd79a4ac2c1ea7d1d55170789fcd2fcbb3ea52ead4f7116f862578f5e22421c90cd0a7ee095903150631f27305191429a54cace66dd076c51a94034b31bebec406ee460181225e03a9a22c51e6a2a8db4a94fd352605115caf251b14df0cec523c48b79b58b0fc0676792d38a0d61523eb75f5cbc33ebda1b19933878ce7050356bd228ce9327a9916f9ff3bb5b6beedfe5382b861d6c4da52a9754b6feec8a99372b43afa7808836d281c5b2cdf791cf76d6c737aad32c5ed7475855fc15c3f45c4705dd0d6b4078656d027cfee6f37772e03c35c0dcbbdaa25ea64d6865c87cac0a9a999eb88d7a16515811a77192071189c353c1e72242a4f3106cef2bad1075549b4efd6885690f3f58c1f4686951cc543118428ec653e3c6fbdb427930f624680672c1e70c25db7e7b67016a95b30dba56d0083759eac93a8e4d0c54853aa43f197b96fd70696ae5750d7d1f0427b8dbcfafc8b9924d51340fbf71bc22780fba76525f5e5b91a2461983b60bf087dfdd89dcbc6f7892d9e4c5d55d106d45f77e4fc1c44a376d693bfb8b160f12ed1bdf5f4f1127e61d9dec2dc1bba43a6ff47d294de7a67cdf3ef90937667092517e985642d195031c6f5339c1cea607a699c55e75c5479cbd30ddaccab307472aa67a6a9a547d7e1eba123144193e6d2933556ddeb516151eacf0b48ce08892236abfb74bf0cee3a0e45997301027f2a53990697694f14de4fac0c908eeaeedf3dbb45c4ce9f744fef88ec1068c52056b16da099e1fb620bd90de25534b5e820b367a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
set_option maxRecDepth 8192 in
theorem constants : thirtyOne = (31:ℕ).factorial ∧ thousand = (1000:ℕ).factorial := by decide +kernel

/-- Beyond the fast ranges this remains the ordinary mathematical primality test. -/
def fastPrime (n : ℕ) : Bool :=
  if n≤31 then decide n.Prime else if n≤1000 then n.gcd thirtyOne == 1
  else if n≤1000000 then n.gcd thousand == 1 else decide n.Prime

theorem fastPrime_spec (n : ℕ) : fastPrime n ↔ n.Prime := by
  unfold fastPrime
  by_cases a : n≤31
  · simp [a]
  rw [if_neg a]
  by_cases b : n≤1000
  · rw [if_pos b,beq_iff_eq,constants.1]
    exact factorial_test (by omega) (by omega) (by omega)
  rw [if_neg b]
  by_cases c : n≤1000000
  · rw [if_pos c,beq_iff_eq,constants.2]
    exact factorial_test (by omega) (by omega) (by omega)
  simp [c]

/-- Boolean enumeration avoids invoking trial division separately at every integer. -/
def fastLevels : ℕ → List ℕ
  | 0 => []
  | a+1 => if 7<a+1 && fastPrime (a+1) then (a+1)::fastLevels a else fastLevels a

theorem fastLevels_spec (a : ℕ) : fastLevels a = levels a := by
  induction a with
  | zero => rfl
  | succ a ih =>
    rw [fastLevels,levels,ih]
    simp only [Bool.and_eq_true,decide_eq_true_eq,fastPrime_spec]

def fastList (y : ℕ) := fastLevels y ++ [7,5,3,2]
theorem fastList_spec (y : ℕ) : fastList y = listPrimes y := by rw [fastList,listPrimes,fastLevels_spec]

def readyTable (w d y : ℕ) :=
  let ps := fastList y
  let rows := ps.map (rowOf w)
  let small := flags ps
  build (fun j => primeBits w (j*w) rows small) w d 0

def fastCount (w d tableY limit x y : ℕ) :=
  let tree := readyTable w d tableY
  let pc := lookup w d tree
  let ps := fastLevels y
  let k := ps.length+4
  let outer := (fastList x.sqrt).filter (fun p => y<p)
  evalFast pc limit ps k x + k - 1 - sumValues (fun p => pc (x/p) - pc (p-1)) outer

theorem fastCount_eq (w d tableY limit x y : ℕ) :
    fastCount w d tableY limit x y = tableMeissel w d tableY limit x y := by
  simp only [fastCount,tableMeissel,readyTable,primeTable,rowsOf,fastList_spec,fastLevels_spec,
    meisselWith,semiprimeSum,outerList]

end FiroozCount
#print axioms FiroozCount.fastCount_eq
