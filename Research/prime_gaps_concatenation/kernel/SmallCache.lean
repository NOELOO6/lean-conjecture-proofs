import RoughTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Small
def ps11 : List ℕ := [11, 7, 5, 3, 2]
def bits11 : ℕ := eval% RoughRank.roughBits 8192 0 (ps11.map (rowOf 8192))
def table11 : ℕ := eval% bytePrefixes bits11 0 1024
def row11 : RoughRow 11 8192 :=
  ⟨bits11,table11,roughTableEntry (bytes:=1024) (ps:=ps11) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps13 : List ℕ := [13, 11, 7, 5, 3, 2]
def bits13 : ℕ := eval% RoughRank.roughBits 8192 0 (ps13.map (rowOf 8192))
def table13 : ℕ := eval% bytePrefixes bits13 0 1024
def row13 : RoughRow 13 8192 :=
  ⟨bits13,table13,roughTableEntry (bytes:=1024) (ps:=ps13) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps17 : List ℕ := [17, 13, 11, 7, 5, 3, 2]
def bits17 : ℕ := eval% RoughRank.roughBits 8192 0 (ps17.map (rowOf 8192))
def table17 : ℕ := eval% bytePrefixes bits17 0 1024
def row17 : RoughRow 17 8192 :=
  ⟨bits17,table17,roughTableEntry (bytes:=1024) (ps:=ps17) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps19 : List ℕ := [19, 17, 13, 11, 7, 5, 3, 2]
def bits19 : ℕ := eval% RoughRank.roughBits 8192 0 (ps19.map (rowOf 8192))
def table19 : ℕ := eval% bytePrefixes bits19 0 1024
def row19 : RoughRow 19 8192 :=
  ⟨bits19,table19,roughTableEntry (bytes:=1024) (ps:=ps19) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps23 : List ℕ := [23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits23 : ℕ := eval% RoughRank.roughBits 8192 0 (ps23.map (rowOf 8192))
def table23 : ℕ := eval% bytePrefixes bits23 0 1024
def row23 : RoughRow 23 8192 :=
  ⟨bits23,table23,roughTableEntry (bytes:=1024) (ps:=ps23) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps29 : List ℕ := [29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits29 : ℕ := eval% RoughRank.roughBits 8192 0 (ps29.map (rowOf 8192))
def table29 : ℕ := eval% bytePrefixes bits29 0 1024
def row29 : RoughRow 29 8192 :=
  ⟨bits29,table29,roughTableEntry (bytes:=1024) (ps:=ps29) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps31 : List ℕ := [31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits31 : ℕ := eval% RoughRank.roughBits 8192 0 (ps31.map (rowOf 8192))
def table31 : ℕ := eval% bytePrefixes bits31 0 1024
def row31 : RoughRow 31 8192 :=
  ⟨bits31,table31,roughTableEntry (bytes:=1024) (ps:=ps31) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps37 : List ℕ := [37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits37 : ℕ := eval% RoughRank.roughBits 8192 0 (ps37.map (rowOf 8192))
def table37 : ℕ := eval% bytePrefixes bits37 0 1024
def row37 : RoughRow 37 8192 :=
  ⟨bits37,table37,roughTableEntry (bytes:=1024) (ps:=ps37) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps41 : List ℕ := [41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits41 : ℕ := eval% RoughRank.roughBits 8192 0 (ps41.map (rowOf 8192))
def table41 : ℕ := eval% bytePrefixes bits41 0 1024
def row41 : RoughRow 41 8192 :=
  ⟨bits41,table41,roughTableEntry (bytes:=1024) (ps:=ps41) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps43 : List ℕ := [43, 41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits43 : ℕ := eval% RoughRank.roughBits 8192 0 (ps43.map (rowOf 8192))
def table43 : ℕ := eval% bytePrefixes bits43 0 1024
def row43 : RoughRow 43 8192 :=
  ⟨bits43,table43,roughTableEntry (bytes:=1024) (ps:=ps43) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps47 : List ℕ := [47, 43, 41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits47 : ℕ := eval% RoughRank.roughBits 8192 0 (ps47.map (rowOf 8192))
def table47 : ℕ := eval% bytePrefixes bits47 0 1024
def row47 : RoughRow 47 8192 :=
  ⟨bits47,table47,roughTableEntry (bytes:=1024) (ps:=ps47) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps53 : List ℕ := [53, 47, 43, 41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits53 : ℕ := eval% RoughRank.roughBits 8192 0 (ps53.map (rowOf 8192))
def table53 : ℕ := eval% bytePrefixes bits53 0 1024
def row53 : RoughRow 53 8192 :=
  ⟨bits53,table53,roughTableEntry (bytes:=1024) (ps:=ps53) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps59 : List ℕ := [59, 53, 47, 43, 41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits59 : ℕ := eval% RoughRank.roughBits 8192 0 (ps59.map (rowOf 8192))
def table59 : ℕ := eval% bytePrefixes bits59 0 1024
def row59 : RoughRow 59 8192 :=
  ⟨bits59,table59,roughTableEntry (bytes:=1024) (ps:=ps59) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps61 : List ℕ := [61, 59, 53, 47, 43, 41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits61 : ℕ := eval% RoughRank.roughBits 8192 0 (ps61.map (rowOf 8192))
def table61 : ℕ := eval% bytePrefixes bits61 0 1024
def row61 : RoughRow 61 8192 :=
  ⟨bits61,table61,roughTableEntry (bytes:=1024) (ps:=ps61) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps67 : List ℕ := [67, 61, 59, 53, 47, 43, 41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits67 : ℕ := eval% RoughRank.roughBits 8192 0 (ps67.map (rowOf 8192))
def table67 : ℕ := eval% bytePrefixes bits67 0 1024
def row67 : RoughRow 67 8192 :=
  ⟨bits67,table67,roughTableEntry (bytes:=1024) (ps:=ps67) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps71 : List ℕ := [71, 67, 61, 59, 53, 47, 43, 41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits71 : ℕ := eval% RoughRank.roughBits 8192 0 (ps71.map (rowOf 8192))
def table71 : ℕ := eval% bytePrefixes bits71 0 1024
def row71 : RoughRow 71 8192 :=
  ⟨bits71,table71,roughTableEntry (bytes:=1024) (ps:=ps71) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps73 : List ℕ := [73, 71, 67, 61, 59, 53, 47, 43, 41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits73 : ℕ := eval% RoughRank.roughBits 8192 0 (ps73.map (rowOf 8192))
def table73 : ℕ := eval% bytePrefixes bits73 0 1024
def row73 : RoughRow 73 8192 :=
  ⟨bits73,table73,roughTableEntry (bytes:=1024) (ps:=ps73) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps79 : List ℕ := [79, 73, 71, 67, 61, 59, 53, 47, 43, 41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits79 : ℕ := eval% RoughRank.roughBits 8192 0 (ps79.map (rowOf 8192))
def table79 : ℕ := eval% bytePrefixes bits79 0 1024
def row79 : RoughRow 79 8192 :=
  ⟨bits79,table79,roughTableEntry (bytes:=1024) (ps:=ps79) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps83 : List ℕ := [83, 79, 73, 71, 67, 61, 59, 53, 47, 43, 41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits83 : ℕ := eval% RoughRank.roughBits 8192 0 (ps83.map (rowOf 8192))
def table83 : ℕ := eval% bytePrefixes bits83 0 1024
def row83 : RoughRow 83 8192 :=
  ⟨bits83,table83,roughTableEntry (bytes:=1024) (ps:=ps83) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps89 : List ℕ := [89, 83, 79, 73, 71, 67, 61, 59, 53, 47, 43, 41, 37, 31, 29, 23, 19, 17, 13, 11, 7, 5, 3, 2]
def bits89 : ℕ := eval% RoughRank.roughBits 8192 0 (ps89.map (rowOf 8192))
def table89 : ℕ := eval% bytePrefixes bits89 0 1024
def row89 : RoughRow 89 8192 :=
  ⟨bits89,table89,roughTableEntry (bytes:=1024) (ps:=ps89) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def get : (p : ℕ) → Option (RoughRow p 8192)
  | 11 => some row11
  | 13 => some row13
  | 17 => some row17
  | 19 => some row19
  | 23 => some row23
  | 29 => some row29
  | 31 => some row31
  | 37 => some row37
  | 41 => some row41
  | 43 => some row43
  | 47 => some row47
  | 53 => some row53
  | 59 => some row59
  | 61 => some row61
  | 67 => some row67
  | 71 => some row71
  | 73 => some row73
  | 79 => some row79
  | 83 => some row83
  | 89 => some row89
  | _ => none
def cache := localCache get
theorem valid : CacheSound cache := localCache_sound get
end FiroozCount.Small
#print axioms FiroozCount.Small.valid
