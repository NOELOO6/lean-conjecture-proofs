import Init
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace BatchTest
def term (j : Nat) :=
  let x := 210*j
  let v := x*(x+210)
  (((((v+209)*((v+2189)*(v+2561)))*((v+3281)*((v+3629)*(v+4301))))*(((v+5249)*((v+5549)*(v+6401)))*((v+6929)*((v+7181)*(v+7661)))))*((((v+8321)*((v+8909)*(v+9089)))*((v+9581)*((v+9869)*(v+10001))))*(((v+10349)*((v+10541)*(v+10769)))*((v+10961)*((v+11009)*(v+11021))))))
-- Each bottom block is an exact product. Reductions at higher levels bound allocation.
def small : Nat → Nat → Nat
  | 0,j => term j
  | d+1,j => small d (2*j) * small d (2*j+1)
def big (M : Nat) : Nat → Nat → Nat
  | 0,j => small 10 j % M
  | d+1,j => big M d (2*j) * big M d (2*j+1) % M
end BatchTest
