import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits960 : ℕ := eval% primeBits 8192 7864320 sieveRows flagsBase
def tab960 : ℕ := eval% bytePrefixes bits960 0 1024
theorem raw960 : primeBits 8192 7864320 sieveRows flagsBase=bits960 := by decide +kernel
theorem tabs960 : tab960=bytePrefixes bits960 0 1024 := by decide +kernel
def leaf960 : CountRange 7864320 7872512 531252 531757 := by
  apply makeRange (bytes:=1024) (mask:=bits960) (tab:=tab960) _ tabs960 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7864320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw960
def bits961 : ℕ := eval% primeBits 8192 7872512 sieveRows flagsBase
def tab961 : ℕ := eval% bytePrefixes bits961 0 1024
theorem raw961 : primeBits 8192 7872512 sieveRows flagsBase=bits961 := by decide +kernel
theorem tabs961 : tab961=bytePrefixes bits961 0 1024 := by decide +kernel
def leaf961 : CountRange 7872512 7880704 531757 532286 := by
  apply makeRange (bytes:=1024) (mask:=bits961) (tab:=tab961) _ tabs961 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7872512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw961
def bits962 : ℕ := eval% primeBits 8192 7880704 sieveRows flagsBase
def tab962 : ℕ := eval% bytePrefixes bits962 0 1024
theorem raw962 : primeBits 8192 7880704 sieveRows flagsBase=bits962 := by decide +kernel
theorem tabs962 : tab962=bytePrefixes bits962 0 1024 := by decide +kernel
def leaf962 : CountRange 7880704 7888896 532286 532811 := by
  apply makeRange (bytes:=1024) (mask:=bits962) (tab:=tab962) _ tabs962 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7880704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw962
def bits963 : ℕ := eval% primeBits 8192 7888896 sieveRows flagsBase
def tab963 : ℕ := eval% bytePrefixes bits963 0 1024
theorem raw963 : primeBits 8192 7888896 sieveRows flagsBase=bits963 := by decide +kernel
theorem tabs963 : tab963=bytePrefixes bits963 0 1024 := by decide +kernel
def leaf963 : CountRange 7888896 7897088 532811 533328 := by
  apply makeRange (bytes:=1024) (mask:=bits963) (tab:=tab963) _ tabs963 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7888896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw963
def bits964 : ℕ := eval% primeBits 8192 7897088 sieveRows flagsBase
def tab964 : ℕ := eval% bytePrefixes bits964 0 1024
theorem raw964 : primeBits 8192 7897088 sieveRows flagsBase=bits964 := by decide +kernel
theorem tabs964 : tab964=bytePrefixes bits964 0 1024 := by decide +kernel
def leaf964 : CountRange 7897088 7905280 533328 533816 := by
  apply makeRange (bytes:=1024) (mask:=bits964) (tab:=tab964) _ tabs964 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7897088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw964
def bits965 : ℕ := eval% primeBits 8192 7905280 sieveRows flagsBase
def tab965 : ℕ := eval% bytePrefixes bits965 0 1024
theorem raw965 : primeBits 8192 7905280 sieveRows flagsBase=bits965 := by decide +kernel
theorem tabs965 : tab965=bytePrefixes bits965 0 1024 := by decide +kernel
def leaf965 : CountRange 7905280 7913472 533816 534348 := by
  apply makeRange (bytes:=1024) (mask:=bits965) (tab:=tab965) _ tabs965 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7905280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw965
def bits966 : ℕ := eval% primeBits 8192 7913472 sieveRows flagsBase
def tab966 : ℕ := eval% bytePrefixes bits966 0 1024
theorem raw966 : primeBits 8192 7913472 sieveRows flagsBase=bits966 := by decide +kernel
theorem tabs966 : tab966=bytePrefixes bits966 0 1024 := by decide +kernel
def leaf966 : CountRange 7913472 7921664 534348 534853 := by
  apply makeRange (bytes:=1024) (mask:=bits966) (tab:=tab966) _ tabs966 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7913472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw966
def bits967 : ℕ := eval% primeBits 8192 7921664 sieveRows flagsBase
def tab967 : ℕ := eval% bytePrefixes bits967 0 1024
theorem raw967 : primeBits 8192 7921664 sieveRows flagsBase=bits967 := by decide +kernel
theorem tabs967 : tab967=bytePrefixes bits967 0 1024 := by decide +kernel
def leaf967 : CountRange 7921664 7929856 534853 535375 := by
  apply makeRange (bytes:=1024) (mask:=bits967) (tab:=tab967) _ tabs967 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7921664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw967
def bits968 : ℕ := eval% primeBits 8192 7929856 sieveRows flagsBase
def tab968 : ℕ := eval% bytePrefixes bits968 0 1024
theorem raw968 : primeBits 8192 7929856 sieveRows flagsBase=bits968 := by decide +kernel
theorem tabs968 : tab968=bytePrefixes bits968 0 1024 := by decide +kernel
def leaf968 : CountRange 7929856 7938048 535375 535889 := by
  apply makeRange (bytes:=1024) (mask:=bits968) (tab:=tab968) _ tabs968 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7929856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw968
def bits969 : ℕ := eval% primeBits 8192 7938048 sieveRows flagsBase
def tab969 : ℕ := eval% bytePrefixes bits969 0 1024
theorem raw969 : primeBits 8192 7938048 sieveRows flagsBase=bits969 := by decide +kernel
theorem tabs969 : tab969=bytePrefixes bits969 0 1024 := by decide +kernel
def leaf969 : CountRange 7938048 7946240 535889 536417 := by
  apply makeRange (bytes:=1024) (mask:=bits969) (tab:=tab969) _ tabs969 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7938048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw969
def bits970 : ℕ := eval% primeBits 8192 7946240 sieveRows flagsBase
def tab970 : ℕ := eval% bytePrefixes bits970 0 1024
theorem raw970 : primeBits 8192 7946240 sieveRows flagsBase=bits970 := by decide +kernel
theorem tabs970 : tab970=bytePrefixes bits970 0 1024 := by decide +kernel
def leaf970 : CountRange 7946240 7954432 536417 536925 := by
  apply makeRange (bytes:=1024) (mask:=bits970) (tab:=tab970) _ tabs970 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7946240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw970
def bits971 : ℕ := eval% primeBits 8192 7954432 sieveRows flagsBase
def tab971 : ℕ := eval% bytePrefixes bits971 0 1024
theorem raw971 : primeBits 8192 7954432 sieveRows flagsBase=bits971 := by decide +kernel
theorem tabs971 : tab971=bytePrefixes bits971 0 1024 := by decide +kernel
def leaf971 : CountRange 7954432 7962624 536925 537431 := by
  apply makeRange (bytes:=1024) (mask:=bits971) (tab:=tab971) _ tabs971 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7954432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw971
def bits972 : ℕ := eval% primeBits 8192 7962624 sieveRows flagsBase
def tab972 : ℕ := eval% bytePrefixes bits972 0 1024
theorem raw972 : primeBits 8192 7962624 sieveRows flagsBase=bits972 := by decide +kernel
theorem tabs972 : tab972=bytePrefixes bits972 0 1024 := by decide +kernel
def leaf972 : CountRange 7962624 7970816 537431 537943 := by
  apply makeRange (bytes:=1024) (mask:=bits972) (tab:=tab972) _ tabs972 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7962624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw972
def bits973 : ℕ := eval% primeBits 8192 7970816 sieveRows flagsBase
def tab973 : ℕ := eval% bytePrefixes bits973 0 1024
theorem raw973 : primeBits 8192 7970816 sieveRows flagsBase=bits973 := by decide +kernel
theorem tabs973 : tab973=bytePrefixes bits973 0 1024 := by decide +kernel
def leaf973 : CountRange 7970816 7979008 537943 538473 := by
  apply makeRange (bytes:=1024) (mask:=bits973) (tab:=tab973) _ tabs973 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7970816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw973
def bits974 : ℕ := eval% primeBits 8192 7979008 sieveRows flagsBase
def tab974 : ℕ := eval% bytePrefixes bits974 0 1024
theorem raw974 : primeBits 8192 7979008 sieveRows flagsBase=bits974 := by decide +kernel
theorem tabs974 : tab974=bytePrefixes bits974 0 1024 := by decide +kernel
def leaf974 : CountRange 7979008 7987200 538473 538993 := by
  apply makeRange (bytes:=1024) (mask:=bits974) (tab:=tab974) _ tabs974 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7979008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw974
def bits975 : ℕ := eval% primeBits 8192 7987200 sieveRows flagsBase
def tab975 : ℕ := eval% bytePrefixes bits975 0 1024
theorem raw975 : primeBits 8192 7987200 sieveRows flagsBase=bits975 := by decide +kernel
theorem tabs975 : tab975=bytePrefixes bits975 0 1024 := by decide +kernel
def leaf975 : CountRange 7987200 7995392 538993 539493 := by
  apply makeRange (bytes:=1024) (mask:=bits975) (tab:=tab975) _ tabs975 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7987200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw975
def bits976 : ℕ := eval% primeBits 8192 7995392 sieveRows flagsBase
def tab976 : ℕ := eval% bytePrefixes bits976 0 1024
theorem raw976 : primeBits 8192 7995392 sieveRows flagsBase=bits976 := by decide +kernel
theorem tabs976 : tab976=bytePrefixes bits976 0 1024 := by decide +kernel
def leaf976 : CountRange 7995392 8003584 539493 540003 := by
  apply makeRange (bytes:=1024) (mask:=bits976) (tab:=tab976) _ tabs976 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7995392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw976
def bits977 : ℕ := eval% primeBits 8192 8003584 sieveRows flagsBase
def tab977 : ℕ := eval% bytePrefixes bits977 0 1024
theorem raw977 : primeBits 8192 8003584 sieveRows flagsBase=bits977 := by decide +kernel
theorem tabs977 : tab977=bytePrefixes bits977 0 1024 := by decide +kernel
def leaf977 : CountRange 8003584 8011776 540003 540516 := by
  apply makeRange (bytes:=1024) (mask:=bits977) (tab:=tab977) _ tabs977 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8003584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw977
def bits978 : ℕ := eval% primeBits 8192 8011776 sieveRows flagsBase
def tab978 : ℕ := eval% bytePrefixes bits978 0 1024
theorem raw978 : primeBits 8192 8011776 sieveRows flagsBase=bits978 := by decide +kernel
theorem tabs978 : tab978=bytePrefixes bits978 0 1024 := by decide +kernel
def leaf978 : CountRange 8011776 8019968 540516 541020 := by
  apply makeRange (bytes:=1024) (mask:=bits978) (tab:=tab978) _ tabs978 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8011776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw978
def bits979 : ℕ := eval% primeBits 8192 8019968 sieveRows flagsBase
def tab979 : ℕ := eval% bytePrefixes bits979 0 1024
theorem raw979 : primeBits 8192 8019968 sieveRows flagsBase=bits979 := by decide +kernel
theorem tabs979 : tab979=bytePrefixes bits979 0 1024 := by decide +kernel
def leaf979 : CountRange 8019968 8028160 541020 541542 := by
  apply makeRange (bytes:=1024) (mask:=bits979) (tab:=tab979) _ tabs979 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8019968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw979
def bits980 : ℕ := eval% primeBits 8192 8028160 sieveRows flagsBase
def tab980 : ℕ := eval% bytePrefixes bits980 0 1024
theorem raw980 : primeBits 8192 8028160 sieveRows flagsBase=bits980 := by decide +kernel
theorem tabs980 : tab980=bytePrefixes bits980 0 1024 := by decide +kernel
def leaf980 : CountRange 8028160 8036352 541542 542037 := by
  apply makeRange (bytes:=1024) (mask:=bits980) (tab:=tab980) _ tabs980 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8028160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw980
def bits981 : ℕ := eval% primeBits 8192 8036352 sieveRows flagsBase
def tab981 : ℕ := eval% bytePrefixes bits981 0 1024
theorem raw981 : primeBits 8192 8036352 sieveRows flagsBase=bits981 := by decide +kernel
theorem tabs981 : tab981=bytePrefixes bits981 0 1024 := by decide +kernel
def leaf981 : CountRange 8036352 8044544 542037 542558 := by
  apply makeRange (bytes:=1024) (mask:=bits981) (tab:=tab981) _ tabs981 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8036352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw981
def bits982 : ℕ := eval% primeBits 8192 8044544 sieveRows flagsBase
def tab982 : ℕ := eval% bytePrefixes bits982 0 1024
theorem raw982 : primeBits 8192 8044544 sieveRows flagsBase=bits982 := by decide +kernel
theorem tabs982 : tab982=bytePrefixes bits982 0 1024 := by decide +kernel
def leaf982 : CountRange 8044544 8052736 542558 543064 := by
  apply makeRange (bytes:=1024) (mask:=bits982) (tab:=tab982) _ tabs982 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8044544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw982
def bits983 : ℕ := eval% primeBits 8192 8052736 sieveRows flagsBase
def tab983 : ℕ := eval% bytePrefixes bits983 0 1024
theorem raw983 : primeBits 8192 8052736 sieveRows flagsBase=bits983 := by decide +kernel
theorem tabs983 : tab983=bytePrefixes bits983 0 1024 := by decide +kernel
def leaf983 : CountRange 8052736 8060928 543064 543605 := by
  apply makeRange (bytes:=1024) (mask:=bits983) (tab:=tab983) _ tabs983 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8052736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw983
def bits984 : ℕ := eval% primeBits 8192 8060928 sieveRows flagsBase
def tab984 : ℕ := eval% bytePrefixes bits984 0 1024
theorem raw984 : primeBits 8192 8060928 sieveRows flagsBase=bits984 := by decide +kernel
theorem tabs984 : tab984=bytePrefixes bits984 0 1024 := by decide +kernel
def leaf984 : CountRange 8060928 8069120 543605 544125 := by
  apply makeRange (bytes:=1024) (mask:=bits984) (tab:=tab984) _ tabs984 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8060928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw984
def bits985 : ℕ := eval% primeBits 8192 8069120 sieveRows flagsBase
def tab985 : ℕ := eval% bytePrefixes bits985 0 1024
theorem raw985 : primeBits 8192 8069120 sieveRows flagsBase=bits985 := by decide +kernel
theorem tabs985 : tab985=bytePrefixes bits985 0 1024 := by decide +kernel
def leaf985 : CountRange 8069120 8077312 544125 544630 := by
  apply makeRange (bytes:=1024) (mask:=bits985) (tab:=tab985) _ tabs985 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8069120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw985
def bits986 : ℕ := eval% primeBits 8192 8077312 sieveRows flagsBase
def tab986 : ℕ := eval% bytePrefixes bits986 0 1024
theorem raw986 : primeBits 8192 8077312 sieveRows flagsBase=bits986 := by decide +kernel
theorem tabs986 : tab986=bytePrefixes bits986 0 1024 := by decide +kernel
def leaf986 : CountRange 8077312 8085504 544630 545134 := by
  apply makeRange (bytes:=1024) (mask:=bits986) (tab:=tab986) _ tabs986 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8077312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw986
def bits987 : ℕ := eval% primeBits 8192 8085504 sieveRows flagsBase
def tab987 : ℕ := eval% bytePrefixes bits987 0 1024
theorem raw987 : primeBits 8192 8085504 sieveRows flagsBase=bits987 := by decide +kernel
theorem tabs987 : tab987=bytePrefixes bits987 0 1024 := by decide +kernel
def leaf987 : CountRange 8085504 8093696 545134 545637 := by
  apply makeRange (bytes:=1024) (mask:=bits987) (tab:=tab987) _ tabs987 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8085504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw987
def bits988 : ℕ := eval% primeBits 8192 8093696 sieveRows flagsBase
def tab988 : ℕ := eval% bytePrefixes bits988 0 1024
theorem raw988 : primeBits 8192 8093696 sieveRows flagsBase=bits988 := by decide +kernel
theorem tabs988 : tab988=bytePrefixes bits988 0 1024 := by decide +kernel
def leaf988 : CountRange 8093696 8101888 545637 546140 := by
  apply makeRange (bytes:=1024) (mask:=bits988) (tab:=tab988) _ tabs988 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8093696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw988
def bits989 : ℕ := eval% primeBits 8192 8101888 sieveRows flagsBase
def tab989 : ℕ := eval% bytePrefixes bits989 0 1024
theorem raw989 : primeBits 8192 8101888 sieveRows flagsBase=bits989 := by decide +kernel
theorem tabs989 : tab989=bytePrefixes bits989 0 1024 := by decide +kernel
def leaf989 : CountRange 8101888 8110080 546140 546646 := by
  apply makeRange (bytes:=1024) (mask:=bits989) (tab:=tab989) _ tabs989 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8101888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw989
def bits990 : ℕ := eval% primeBits 8192 8110080 sieveRows flagsBase
def tab990 : ℕ := eval% bytePrefixes bits990 0 1024
theorem raw990 : primeBits 8192 8110080 sieveRows flagsBase=bits990 := by decide +kernel
theorem tabs990 : tab990=bytePrefixes bits990 0 1024 := by decide +kernel
def leaf990 : CountRange 8110080 8118272 546646 547171 := by
  apply makeRange (bytes:=1024) (mask:=bits990) (tab:=tab990) _ tabs990 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8110080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw990
def bits991 : ℕ := eval% primeBits 8192 8118272 sieveRows flagsBase
def tab991 : ℕ := eval% bytePrefixes bits991 0 1024
theorem raw991 : primeBits 8192 8118272 sieveRows flagsBase=bits991 := by decide +kernel
theorem tabs991 : tab991=bytePrefixes bits991 0 1024 := by decide +kernel
def leaf991 : CountRange 8118272 8126464 547171 547712 := by
  apply makeRange (bytes:=1024) (mask:=bits991) (tab:=tab991) _ tabs991 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8118272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw991
def group30 : CountRange 7864320 8126464 531252 547712 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf960 leaf961) (joinRange leaf962 leaf963)) (joinRange (joinRange leaf964 leaf965) (joinRange leaf966 leaf967))) (joinRange (joinRange (joinRange leaf968 leaf969) (joinRange leaf970 leaf971)) (joinRange (joinRange leaf972 leaf973) (joinRange leaf974 leaf975)))) (joinRange (joinRange (joinRange (joinRange leaf976 leaf977) (joinRange leaf978 leaf979)) (joinRange (joinRange leaf980 leaf981) (joinRange leaf982 leaf983))) (joinRange (joinRange (joinRange leaf984 leaf985) (joinRange leaf986 leaf987)) (joinRange (joinRange leaf988 leaf989) (joinRange leaf990 leaf991)))))
end FiroozCount.R11
