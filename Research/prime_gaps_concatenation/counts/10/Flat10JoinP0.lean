import AssembleCount
import Flat10P0
import Flat10P1
import Flat10P2
import Flat10P3
import Flat10P4
import Flat10P5
import Flat10P6
import Flat10P7
import Flat10P8
import Flat10P9
import Flat10P10
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def pvSum81 : ℕ := 0
theorem pdone81 : cachedLosses Small.cache pc 4640371 9999999999 p81 k81=pvSum81 := end_cached Small.cache pc 4640371 9999999999 p81 k81 (by decide +kernel)
def pvSum80 := pval80+pvSum81
theorem pdone80 : cachedLosses Small.cache pc 4640371 9999999999 p80 k80=pvSum80 :=
  join_cached Small.cache pc 4640371 9999999999 4 p80 k80 pval80 pvSum81 pcheck80 pdone81
def pvSum79 := pval79+pvSum80
theorem pdone79 : cachedLosses Small.cache pc 4640371 9999999999 p79 k79=pvSum79 :=
  join_cached Small.cache pc 4640371 9999999999 4 p79 k79 pval79 pvSum80 pcheck79 pdone80
def pvSum78 := pval78+pvSum79
theorem pdone78 : cachedLosses Small.cache pc 4640371 9999999999 p78 k78=pvSum78 :=
  join_cached Small.cache pc 4640371 9999999999 4 p78 k78 pval78 pvSum79 pcheck78 pdone79
def pvSum77 := pval77+pvSum78
theorem pdone77 : cachedLosses Small.cache pc 4640371 9999999999 p77 k77=pvSum77 :=
  join_cached Small.cache pc 4640371 9999999999 4 p77 k77 pval77 pvSum78 pcheck77 pdone78
def pvSum76 := pval76+pvSum77
theorem pdone76 : cachedLosses Small.cache pc 4640371 9999999999 p76 k76=pvSum76 :=
  join_cached Small.cache pc 4640371 9999999999 4 p76 k76 pval76 pvSum77 pcheck76 pdone77
def pvSum75 := pval75+pvSum76
theorem pdone75 : cachedLosses Small.cache pc 4640371 9999999999 p75 k75=pvSum75 :=
  join_cached Small.cache pc 4640371 9999999999 4 p75 k75 pval75 pvSum76 pcheck75 pdone76
def pvSum74 := pval74+pvSum75
theorem pdone74 : cachedLosses Small.cache pc 4640371 9999999999 p74 k74=pvSum74 :=
  join_cached Small.cache pc 4640371 9999999999 4 p74 k74 pval74 pvSum75 pcheck74 pdone75
def pvSum73 := pval73+pvSum74
theorem pdone73 : cachedLosses Small.cache pc 4640371 9999999999 p73 k73=pvSum73 :=
  join_cached Small.cache pc 4640371 9999999999 4 p73 k73 pval73 pvSum74 pcheck73 pdone74
def pvSum72 := pval72+pvSum73
theorem pdone72 : cachedLosses Small.cache pc 4640371 9999999999 p72 k72=pvSum72 :=
  join_cached Small.cache pc 4640371 9999999999 4 p72 k72 pval72 pvSum73 pcheck72 pdone73
def pvSum71 := pval71+pvSum72
theorem pdone71 : cachedLosses Small.cache pc 4640371 9999999999 p71 k71=pvSum71 :=
  join_cached Small.cache pc 4640371 9999999999 4 p71 k71 pval71 pvSum72 pcheck71 pdone72
def pvSum70 := pval70+pvSum71
theorem pdone70 : cachedLosses Small.cache pc 4640371 9999999999 p70 k70=pvSum70 :=
  join_cached Small.cache pc 4640371 9999999999 4 p70 k70 pval70 pvSum71 pcheck70 pdone71
def pvSum69 := pval69+pvSum70
theorem pdone69 : cachedLosses Small.cache pc 4640371 9999999999 p69 k69=pvSum69 :=
  join_cached Small.cache pc 4640371 9999999999 4 p69 k69 pval69 pvSum70 pcheck69 pdone70
def pvSum68 := pval68+pvSum69
theorem pdone68 : cachedLosses Small.cache pc 4640371 9999999999 p68 k68=pvSum68 :=
  join_cached Small.cache pc 4640371 9999999999 4 p68 k68 pval68 pvSum69 pcheck68 pdone69
def pvSum67 := pval67+pvSum68
theorem pdone67 : cachedLosses Small.cache pc 4640371 9999999999 p67 k67=pvSum67 :=
  join_cached Small.cache pc 4640371 9999999999 4 p67 k67 pval67 pvSum68 pcheck67 pdone68
def pvSum66 := pval66+pvSum67
theorem pdone66 : cachedLosses Small.cache pc 4640371 9999999999 p66 k66=pvSum66 :=
  join_cached Small.cache pc 4640371 9999999999 4 p66 k66 pval66 pvSum67 pcheck66 pdone67
def pvSum65 := pval65+pvSum66
theorem pdone65 : cachedLosses Small.cache pc 4640371 9999999999 p65 k65=pvSum65 :=
  join_cached Small.cache pc 4640371 9999999999 4 p65 k65 pval65 pvSum66 pcheck65 pdone66
end FiroozCount.Flat10
