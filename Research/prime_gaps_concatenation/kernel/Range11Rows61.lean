import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1952 : ℕ := eval% primeBits 8192 15990784 sieveRows flagsBase
def tab1952 : ℕ := eval% bytePrefixes bits1952 0 1024
theorem raw1952 : primeBits 8192 15990784 sieveRows flagsBase=bits1952 := by decide +kernel
theorem tabs1952 : tab1952=bytePrefixes bits1952 0 1024 := by decide +kernel
def leaf1952 : CountRange 15990784 15998976 1030567 1031060 := by
  apply makeRange (bytes:=1024) (mask:=bits1952) (tab:=tab1952) _ tabs1952 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15990784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1952
def bits1953 : ℕ := eval% primeBits 8192 15998976 sieveRows flagsBase
def tab1953 : ℕ := eval% bytePrefixes bits1953 0 1024
theorem raw1953 : primeBits 8192 15998976 sieveRows flagsBase=bits1953 := by decide +kernel
theorem tabs1953 : tab1953=bytePrefixes bits1953 0 1024 := by decide +kernel
def leaf1953 : CountRange 15998976 16007168 1031060 1031546 := by
  apply makeRange (bytes:=1024) (mask:=bits1953) (tab:=tab1953) _ tabs1953 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15998976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1953
def bits1954 : ℕ := eval% primeBits 8192 16007168 sieveRows flagsBase
def tab1954 : ℕ := eval% bytePrefixes bits1954 0 1024
theorem raw1954 : primeBits 8192 16007168 sieveRows flagsBase=bits1954 := by decide +kernel
theorem tabs1954 : tab1954=bytePrefixes bits1954 0 1024 := by decide +kernel
def leaf1954 : CountRange 16007168 16015360 1031546 1032039 := by
  apply makeRange (bytes:=1024) (mask:=bits1954) (tab:=tab1954) _ tabs1954 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16007168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1954
def bits1955 : ℕ := eval% primeBits 8192 16015360 sieveRows flagsBase
def tab1955 : ℕ := eval% bytePrefixes bits1955 0 1024
theorem raw1955 : primeBits 8192 16015360 sieveRows flagsBase=bits1955 := by decide +kernel
theorem tabs1955 : tab1955=bytePrefixes bits1955 0 1024 := by decide +kernel
def leaf1955 : CountRange 16015360 16023552 1032039 1032530 := by
  apply makeRange (bytes:=1024) (mask:=bits1955) (tab:=tab1955) _ tabs1955 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16015360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1955
def bits1956 : ℕ := eval% primeBits 8192 16023552 sieveRows flagsBase
def tab1956 : ℕ := eval% bytePrefixes bits1956 0 1024
theorem raw1956 : primeBits 8192 16023552 sieveRows flagsBase=bits1956 := by decide +kernel
theorem tabs1956 : tab1956=bytePrefixes bits1956 0 1024 := by decide +kernel
def leaf1956 : CountRange 16023552 16031744 1032530 1033041 := by
  apply makeRange (bytes:=1024) (mask:=bits1956) (tab:=tab1956) _ tabs1956 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16023552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1956
def bits1957 : ℕ := eval% primeBits 8192 16031744 sieveRows flagsBase
def tab1957 : ℕ := eval% bytePrefixes bits1957 0 1024
theorem raw1957 : primeBits 8192 16031744 sieveRows flagsBase=bits1957 := by decide +kernel
theorem tabs1957 : tab1957=bytePrefixes bits1957 0 1024 := by decide +kernel
def leaf1957 : CountRange 16031744 16039936 1033041 1033517 := by
  apply makeRange (bytes:=1024) (mask:=bits1957) (tab:=tab1957) _ tabs1957 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16031744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1957
def bits1958 : ℕ := eval% primeBits 8192 16039936 sieveRows flagsBase
def tab1958 : ℕ := eval% bytePrefixes bits1958 0 1024
theorem raw1958 : primeBits 8192 16039936 sieveRows flagsBase=bits1958 := by decide +kernel
theorem tabs1958 : tab1958=bytePrefixes bits1958 0 1024 := by decide +kernel
def leaf1958 : CountRange 16039936 16048128 1033517 1034004 := by
  apply makeRange (bytes:=1024) (mask:=bits1958) (tab:=tab1958) _ tabs1958 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16039936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1958
def bits1959 : ℕ := eval% primeBits 8192 16048128 sieveRows flagsBase
def tab1959 : ℕ := eval% bytePrefixes bits1959 0 1024
theorem raw1959 : primeBits 8192 16048128 sieveRows flagsBase=bits1959 := by decide +kernel
theorem tabs1959 : tab1959=bytePrefixes bits1959 0 1024 := by decide +kernel
def leaf1959 : CountRange 16048128 16056320 1034004 1034473 := by
  apply makeRange (bytes:=1024) (mask:=bits1959) (tab:=tab1959) _ tabs1959 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16048128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1959
def bits1960 : ℕ := eval% primeBits 8192 16056320 sieveRows flagsBase
def tab1960 : ℕ := eval% bytePrefixes bits1960 0 1024
theorem raw1960 : primeBits 8192 16056320 sieveRows flagsBase=bits1960 := by decide +kernel
theorem tabs1960 : tab1960=bytePrefixes bits1960 0 1024 := by decide +kernel
def leaf1960 : CountRange 16056320 16064512 1034473 1034962 := by
  apply makeRange (bytes:=1024) (mask:=bits1960) (tab:=tab1960) _ tabs1960 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16056320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1960
def bits1961 : ℕ := eval% primeBits 8192 16064512 sieveRows flagsBase
def tab1961 : ℕ := eval% bytePrefixes bits1961 0 1024
theorem raw1961 : primeBits 8192 16064512 sieveRows flagsBase=bits1961 := by decide +kernel
theorem tabs1961 : tab1961=bytePrefixes bits1961 0 1024 := by decide +kernel
def leaf1961 : CountRange 16064512 16072704 1034962 1035477 := by
  apply makeRange (bytes:=1024) (mask:=bits1961) (tab:=tab1961) _ tabs1961 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16064512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1961
def bits1962 : ℕ := eval% primeBits 8192 16072704 sieveRows flagsBase
def tab1962 : ℕ := eval% bytePrefixes bits1962 0 1024
theorem raw1962 : primeBits 8192 16072704 sieveRows flagsBase=bits1962 := by decide +kernel
theorem tabs1962 : tab1962=bytePrefixes bits1962 0 1024 := by decide +kernel
def leaf1962 : CountRange 16072704 16080896 1035477 1035981 := by
  apply makeRange (bytes:=1024) (mask:=bits1962) (tab:=tab1962) _ tabs1962 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16072704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1962
def bits1963 : ℕ := eval% primeBits 8192 16080896 sieveRows flagsBase
def tab1963 : ℕ := eval% bytePrefixes bits1963 0 1024
theorem raw1963 : primeBits 8192 16080896 sieveRows flagsBase=bits1963 := by decide +kernel
theorem tabs1963 : tab1963=bytePrefixes bits1963 0 1024 := by decide +kernel
def leaf1963 : CountRange 16080896 16089088 1035981 1036469 := by
  apply makeRange (bytes:=1024) (mask:=bits1963) (tab:=tab1963) _ tabs1963 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16080896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1963
def bits1964 : ℕ := eval% primeBits 8192 16089088 sieveRows flagsBase
def tab1964 : ℕ := eval% bytePrefixes bits1964 0 1024
theorem raw1964 : primeBits 8192 16089088 sieveRows flagsBase=bits1964 := by decide +kernel
theorem tabs1964 : tab1964=bytePrefixes bits1964 0 1024 := by decide +kernel
def leaf1964 : CountRange 16089088 16097280 1036469 1036947 := by
  apply makeRange (bytes:=1024) (mask:=bits1964) (tab:=tab1964) _ tabs1964 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16089088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1964
def bits1965 : ℕ := eval% primeBits 8192 16097280 sieveRows flagsBase
def tab1965 : ℕ := eval% bytePrefixes bits1965 0 1024
theorem raw1965 : primeBits 8192 16097280 sieveRows flagsBase=bits1965 := by decide +kernel
theorem tabs1965 : tab1965=bytePrefixes bits1965 0 1024 := by decide +kernel
def leaf1965 : CountRange 16097280 16105472 1036947 1037450 := by
  apply makeRange (bytes:=1024) (mask:=bits1965) (tab:=tab1965) _ tabs1965 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16097280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1965
def bits1966 : ℕ := eval% primeBits 8192 16105472 sieveRows flagsBase
def tab1966 : ℕ := eval% bytePrefixes bits1966 0 1024
theorem raw1966 : primeBits 8192 16105472 sieveRows flagsBase=bits1966 := by decide +kernel
theorem tabs1966 : tab1966=bytePrefixes bits1966 0 1024 := by decide +kernel
def leaf1966 : CountRange 16105472 16113664 1037450 1037941 := by
  apply makeRange (bytes:=1024) (mask:=bits1966) (tab:=tab1966) _ tabs1966 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16105472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1966
def bits1967 : ℕ := eval% primeBits 8192 16113664 sieveRows flagsBase
def tab1967 : ℕ := eval% bytePrefixes bits1967 0 1024
theorem raw1967 : primeBits 8192 16113664 sieveRows flagsBase=bits1967 := by decide +kernel
theorem tabs1967 : tab1967=bytePrefixes bits1967 0 1024 := by decide +kernel
def leaf1967 : CountRange 16113664 16121856 1037941 1038438 := by
  apply makeRange (bytes:=1024) (mask:=bits1967) (tab:=tab1967) _ tabs1967 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16113664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1967
def bits1968 : ℕ := eval% primeBits 8192 16121856 sieveRows flagsBase
def tab1968 : ℕ := eval% bytePrefixes bits1968 0 1024
theorem raw1968 : primeBits 8192 16121856 sieveRows flagsBase=bits1968 := by decide +kernel
theorem tabs1968 : tab1968=bytePrefixes bits1968 0 1024 := by decide +kernel
def leaf1968 : CountRange 16121856 16130048 1038438 1038921 := by
  apply makeRange (bytes:=1024) (mask:=bits1968) (tab:=tab1968) _ tabs1968 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16121856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1968
def bits1969 : ℕ := eval% primeBits 8192 16130048 sieveRows flagsBase
def tab1969 : ℕ := eval% bytePrefixes bits1969 0 1024
theorem raw1969 : primeBits 8192 16130048 sieveRows flagsBase=bits1969 := by decide +kernel
theorem tabs1969 : tab1969=bytePrefixes bits1969 0 1024 := by decide +kernel
def leaf1969 : CountRange 16130048 16138240 1038921 1039412 := by
  apply makeRange (bytes:=1024) (mask:=bits1969) (tab:=tab1969) _ tabs1969 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16130048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1969
def bits1970 : ℕ := eval% primeBits 8192 16138240 sieveRows flagsBase
def tab1970 : ℕ := eval% bytePrefixes bits1970 0 1024
theorem raw1970 : primeBits 8192 16138240 sieveRows flagsBase=bits1970 := by decide +kernel
theorem tabs1970 : tab1970=bytePrefixes bits1970 0 1024 := by decide +kernel
def leaf1970 : CountRange 16138240 16146432 1039412 1039928 := by
  apply makeRange (bytes:=1024) (mask:=bits1970) (tab:=tab1970) _ tabs1970 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16138240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1970
def bits1971 : ℕ := eval% primeBits 8192 16146432 sieveRows flagsBase
def tab1971 : ℕ := eval% bytePrefixes bits1971 0 1024
theorem raw1971 : primeBits 8192 16146432 sieveRows flagsBase=bits1971 := by decide +kernel
theorem tabs1971 : tab1971=bytePrefixes bits1971 0 1024 := by decide +kernel
def leaf1971 : CountRange 16146432 16154624 1039928 1040406 := by
  apply makeRange (bytes:=1024) (mask:=bits1971) (tab:=tab1971) _ tabs1971 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16146432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1971
def bits1972 : ℕ := eval% primeBits 8192 16154624 sieveRows flagsBase
def tab1972 : ℕ := eval% bytePrefixes bits1972 0 1024
theorem raw1972 : primeBits 8192 16154624 sieveRows flagsBase=bits1972 := by decide +kernel
theorem tabs1972 : tab1972=bytePrefixes bits1972 0 1024 := by decide +kernel
def leaf1972 : CountRange 16154624 16162816 1040406 1040880 := by
  apply makeRange (bytes:=1024) (mask:=bits1972) (tab:=tab1972) _ tabs1972 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16154624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1972
def bits1973 : ℕ := eval% primeBits 8192 16162816 sieveRows flagsBase
def tab1973 : ℕ := eval% bytePrefixes bits1973 0 1024
theorem raw1973 : primeBits 8192 16162816 sieveRows flagsBase=bits1973 := by decide +kernel
theorem tabs1973 : tab1973=bytePrefixes bits1973 0 1024 := by decide +kernel
def leaf1973 : CountRange 16162816 16171008 1040880 1041382 := by
  apply makeRange (bytes:=1024) (mask:=bits1973) (tab:=tab1973) _ tabs1973 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16162816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1973
def bits1974 : ℕ := eval% primeBits 8192 16171008 sieveRows flagsBase
def tab1974 : ℕ := eval% bytePrefixes bits1974 0 1024
theorem raw1974 : primeBits 8192 16171008 sieveRows flagsBase=bits1974 := by decide +kernel
theorem tabs1974 : tab1974=bytePrefixes bits1974 0 1024 := by decide +kernel
def leaf1974 : CountRange 16171008 16179200 1041382 1041848 := by
  apply makeRange (bytes:=1024) (mask:=bits1974) (tab:=tab1974) _ tabs1974 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16171008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1974
def bits1975 : ℕ := eval% primeBits 8192 16179200 sieveRows flagsBase
def tab1975 : ℕ := eval% bytePrefixes bits1975 0 1024
theorem raw1975 : primeBits 8192 16179200 sieveRows flagsBase=bits1975 := by decide +kernel
theorem tabs1975 : tab1975=bytePrefixes bits1975 0 1024 := by decide +kernel
def leaf1975 : CountRange 16179200 16187392 1041848 1042341 := by
  apply makeRange (bytes:=1024) (mask:=bits1975) (tab:=tab1975) _ tabs1975 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16179200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1975
def bits1976 : ℕ := eval% primeBits 8192 16187392 sieveRows flagsBase
def tab1976 : ℕ := eval% bytePrefixes bits1976 0 1024
theorem raw1976 : primeBits 8192 16187392 sieveRows flagsBase=bits1976 := by decide +kernel
theorem tabs1976 : tab1976=bytePrefixes bits1976 0 1024 := by decide +kernel
def leaf1976 : CountRange 16187392 16195584 1042341 1042857 := by
  apply makeRange (bytes:=1024) (mask:=bits1976) (tab:=tab1976) _ tabs1976 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16187392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1976
def bits1977 : ℕ := eval% primeBits 8192 16195584 sieveRows flagsBase
def tab1977 : ℕ := eval% bytePrefixes bits1977 0 1024
theorem raw1977 : primeBits 8192 16195584 sieveRows flagsBase=bits1977 := by decide +kernel
theorem tabs1977 : tab1977=bytePrefixes bits1977 0 1024 := by decide +kernel
def leaf1977 : CountRange 16195584 16203776 1042857 1043344 := by
  apply makeRange (bytes:=1024) (mask:=bits1977) (tab:=tab1977) _ tabs1977 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16195584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1977
def bits1978 : ℕ := eval% primeBits 8192 16203776 sieveRows flagsBase
def tab1978 : ℕ := eval% bytePrefixes bits1978 0 1024
theorem raw1978 : primeBits 8192 16203776 sieveRows flagsBase=bits1978 := by decide +kernel
theorem tabs1978 : tab1978=bytePrefixes bits1978 0 1024 := by decide +kernel
def leaf1978 : CountRange 16203776 16211968 1043344 1043855 := by
  apply makeRange (bytes:=1024) (mask:=bits1978) (tab:=tab1978) _ tabs1978 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16203776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1978
def bits1979 : ℕ := eval% primeBits 8192 16211968 sieveRows flagsBase
def tab1979 : ℕ := eval% bytePrefixes bits1979 0 1024
theorem raw1979 : primeBits 8192 16211968 sieveRows flagsBase=bits1979 := by decide +kernel
theorem tabs1979 : tab1979=bytePrefixes bits1979 0 1024 := by decide +kernel
def leaf1979 : CountRange 16211968 16220160 1043855 1044361 := by
  apply makeRange (bytes:=1024) (mask:=bits1979) (tab:=tab1979) _ tabs1979 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16211968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1979
def bits1980 : ℕ := eval% primeBits 8192 16220160 sieveRows flagsBase
def tab1980 : ℕ := eval% bytePrefixes bits1980 0 1024
theorem raw1980 : primeBits 8192 16220160 sieveRows flagsBase=bits1980 := by decide +kernel
theorem tabs1980 : tab1980=bytePrefixes bits1980 0 1024 := by decide +kernel
def leaf1980 : CountRange 16220160 16228352 1044361 1044847 := by
  apply makeRange (bytes:=1024) (mask:=bits1980) (tab:=tab1980) _ tabs1980 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16220160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1980
def bits1981 : ℕ := eval% primeBits 8192 16228352 sieveRows flagsBase
def tab1981 : ℕ := eval% bytePrefixes bits1981 0 1024
theorem raw1981 : primeBits 8192 16228352 sieveRows flagsBase=bits1981 := by decide +kernel
theorem tabs1981 : tab1981=bytePrefixes bits1981 0 1024 := by decide +kernel
def leaf1981 : CountRange 16228352 16236544 1044847 1045342 := by
  apply makeRange (bytes:=1024) (mask:=bits1981) (tab:=tab1981) _ tabs1981 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16228352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1981
def bits1982 : ℕ := eval% primeBits 8192 16236544 sieveRows flagsBase
def tab1982 : ℕ := eval% bytePrefixes bits1982 0 1024
theorem raw1982 : primeBits 8192 16236544 sieveRows flagsBase=bits1982 := by decide +kernel
theorem tabs1982 : tab1982=bytePrefixes bits1982 0 1024 := by decide +kernel
def leaf1982 : CountRange 16236544 16244736 1045342 1045842 := by
  apply makeRange (bytes:=1024) (mask:=bits1982) (tab:=tab1982) _ tabs1982 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16236544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1982
def bits1983 : ℕ := eval% primeBits 8192 16244736 sieveRows flagsBase
def tab1983 : ℕ := eval% bytePrefixes bits1983 0 1024
theorem raw1983 : primeBits 8192 16244736 sieveRows flagsBase=bits1983 := by decide +kernel
theorem tabs1983 : tab1983=bytePrefixes bits1983 0 1024 := by decide +kernel
def leaf1983 : CountRange 16244736 16252928 1045842 1046324 := by
  apply makeRange (bytes:=1024) (mask:=bits1983) (tab:=tab1983) _ tabs1983 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16244736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1983
def group61 : CountRange 15990784 16252928 1030567 1046324 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1952 leaf1953) (joinRange leaf1954 leaf1955)) (joinRange (joinRange leaf1956 leaf1957) (joinRange leaf1958 leaf1959))) (joinRange (joinRange (joinRange leaf1960 leaf1961) (joinRange leaf1962 leaf1963)) (joinRange (joinRange leaf1964 leaf1965) (joinRange leaf1966 leaf1967)))) (joinRange (joinRange (joinRange (joinRange leaf1968 leaf1969) (joinRange leaf1970 leaf1971)) (joinRange (joinRange leaf1972 leaf1973) (joinRange leaf1974 leaf1975))) (joinRange (joinRange (joinRange leaf1976 leaf1977) (joinRange leaf1978 leaf1979)) (joinRange (joinRange leaf1980 leaf1981) (joinRange leaf1982 leaf1983)))))
end FiroozCount.R11
