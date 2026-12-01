import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits896 : ℕ := eval% primeBits 8192 7340032 sieveRows flagsBase
def tab896 : ℕ := eval% bytePrefixes bits896 0 1024
theorem raw896 : primeBits 8192 7340032 sieveRows flagsBase=bits896 := by decide +kernel
theorem tabs896 : tab896=bytePrefixes bits896 0 1024 := by decide +kernel
def leaf896 : CountRange 7340032 7348224 498177 498681 := by
  apply makeRange (bytes:=1024) (mask:=bits896) (tab:=tab896) _ tabs896 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7340032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw896
def bits897 : ℕ := eval% primeBits 8192 7348224 sieveRows flagsBase
def tab897 : ℕ := eval% bytePrefixes bits897 0 1024
theorem raw897 : primeBits 8192 7348224 sieveRows flagsBase=bits897 := by decide +kernel
theorem tabs897 : tab897=bytePrefixes bits897 0 1024 := by decide +kernel
def leaf897 : CountRange 7348224 7356416 498681 499213 := by
  apply makeRange (bytes:=1024) (mask:=bits897) (tab:=tab897) _ tabs897 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7348224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw897
def bits898 : ℕ := eval% primeBits 8192 7356416 sieveRows flagsBase
def tab898 : ℕ := eval% bytePrefixes bits898 0 1024
theorem raw898 : primeBits 8192 7356416 sieveRows flagsBase=bits898 := by decide +kernel
theorem tabs898 : tab898=bytePrefixes bits898 0 1024 := by decide +kernel
def leaf898 : CountRange 7356416 7364608 499213 499730 := by
  apply makeRange (bytes:=1024) (mask:=bits898) (tab:=tab898) _ tabs898 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7356416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw898
def bits899 : ℕ := eval% primeBits 8192 7364608 sieveRows flagsBase
def tab899 : ℕ := eval% bytePrefixes bits899 0 1024
theorem raw899 : primeBits 8192 7364608 sieveRows flagsBase=bits899 := by decide +kernel
theorem tabs899 : tab899=bytePrefixes bits899 0 1024 := by decide +kernel
def leaf899 : CountRange 7364608 7372800 499730 500242 := by
  apply makeRange (bytes:=1024) (mask:=bits899) (tab:=tab899) _ tabs899 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7364608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw899
def bits900 : ℕ := eval% primeBits 8192 7372800 sieveRows flagsBase
def tab900 : ℕ := eval% bytePrefixes bits900 0 1024
theorem raw900 : primeBits 8192 7372800 sieveRows flagsBase=bits900 := by decide +kernel
theorem tabs900 : tab900=bytePrefixes bits900 0 1024 := by decide +kernel
def leaf900 : CountRange 7372800 7380992 500242 500790 := by
  apply makeRange (bytes:=1024) (mask:=bits900) (tab:=tab900) _ tabs900 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7372800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw900
def bits901 : ℕ := eval% primeBits 8192 7380992 sieveRows flagsBase
def tab901 : ℕ := eval% bytePrefixes bits901 0 1024
theorem raw901 : primeBits 8192 7380992 sieveRows flagsBase=bits901 := by decide +kernel
theorem tabs901 : tab901=bytePrefixes bits901 0 1024 := by decide +kernel
def leaf901 : CountRange 7380992 7389184 500790 501294 := by
  apply makeRange (bytes:=1024) (mask:=bits901) (tab:=tab901) _ tabs901 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7380992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw901
def bits902 : ℕ := eval% primeBits 8192 7389184 sieveRows flagsBase
def tab902 : ℕ := eval% bytePrefixes bits902 0 1024
theorem raw902 : primeBits 8192 7389184 sieveRows flagsBase=bits902 := by decide +kernel
theorem tabs902 : tab902=bytePrefixes bits902 0 1024 := by decide +kernel
def leaf902 : CountRange 7389184 7397376 501294 501799 := by
  apply makeRange (bytes:=1024) (mask:=bits902) (tab:=tab902) _ tabs902 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7389184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw902
def bits903 : ℕ := eval% primeBits 8192 7397376 sieveRows flagsBase
def tab903 : ℕ := eval% bytePrefixes bits903 0 1024
theorem raw903 : primeBits 8192 7397376 sieveRows flagsBase=bits903 := by decide +kernel
theorem tabs903 : tab903=bytePrefixes bits903 0 1024 := by decide +kernel
def leaf903 : CountRange 7397376 7405568 501799 502304 := by
  apply makeRange (bytes:=1024) (mask:=bits903) (tab:=tab903) _ tabs903 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7397376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw903
def bits904 : ℕ := eval% primeBits 8192 7405568 sieveRows flagsBase
def tab904 : ℕ := eval% bytePrefixes bits904 0 1024
theorem raw904 : primeBits 8192 7405568 sieveRows flagsBase=bits904 := by decide +kernel
theorem tabs904 : tab904=bytePrefixes bits904 0 1024 := by decide +kernel
def leaf904 : CountRange 7405568 7413760 502304 502821 := by
  apply makeRange (bytes:=1024) (mask:=bits904) (tab:=tab904) _ tabs904 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7405568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw904
def bits905 : ℕ := eval% primeBits 8192 7413760 sieveRows flagsBase
def tab905 : ℕ := eval% bytePrefixes bits905 0 1024
theorem raw905 : primeBits 8192 7413760 sieveRows flagsBase=bits905 := by decide +kernel
theorem tabs905 : tab905=bytePrefixes bits905 0 1024 := by decide +kernel
def leaf905 : CountRange 7413760 7421952 502821 503346 := by
  apply makeRange (bytes:=1024) (mask:=bits905) (tab:=tab905) _ tabs905 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7413760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw905
def bits906 : ℕ := eval% primeBits 8192 7421952 sieveRows flagsBase
def tab906 : ℕ := eval% bytePrefixes bits906 0 1024
theorem raw906 : primeBits 8192 7421952 sieveRows flagsBase=bits906 := by decide +kernel
theorem tabs906 : tab906=bytePrefixes bits906 0 1024 := by decide +kernel
def leaf906 : CountRange 7421952 7430144 503346 503868 := by
  apply makeRange (bytes:=1024) (mask:=bits906) (tab:=tab906) _ tabs906 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7421952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw906
def bits907 : ℕ := eval% primeBits 8192 7430144 sieveRows flagsBase
def tab907 : ℕ := eval% bytePrefixes bits907 0 1024
theorem raw907 : primeBits 8192 7430144 sieveRows flagsBase=bits907 := by decide +kernel
theorem tabs907 : tab907=bytePrefixes bits907 0 1024 := by decide +kernel
def leaf907 : CountRange 7430144 7438336 503868 504378 := by
  apply makeRange (bytes:=1024) (mask:=bits907) (tab:=tab907) _ tabs907 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7430144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw907
def bits908 : ℕ := eval% primeBits 8192 7438336 sieveRows flagsBase
def tab908 : ℕ := eval% bytePrefixes bits908 0 1024
theorem raw908 : primeBits 8192 7438336 sieveRows flagsBase=bits908 := by decide +kernel
theorem tabs908 : tab908=bytePrefixes bits908 0 1024 := by decide +kernel
def leaf908 : CountRange 7438336 7446528 504378 504917 := by
  apply makeRange (bytes:=1024) (mask:=bits908) (tab:=tab908) _ tabs908 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7438336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw908
def bits909 : ℕ := eval% primeBits 8192 7446528 sieveRows flagsBase
def tab909 : ℕ := eval% bytePrefixes bits909 0 1024
theorem raw909 : primeBits 8192 7446528 sieveRows flagsBase=bits909 := by decide +kernel
theorem tabs909 : tab909=bytePrefixes bits909 0 1024 := by decide +kernel
def leaf909 : CountRange 7446528 7454720 504917 505433 := by
  apply makeRange (bytes:=1024) (mask:=bits909) (tab:=tab909) _ tabs909 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7446528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw909
def bits910 : ℕ := eval% primeBits 8192 7454720 sieveRows flagsBase
def tab910 : ℕ := eval% bytePrefixes bits910 0 1024
theorem raw910 : primeBits 8192 7454720 sieveRows flagsBase=bits910 := by decide +kernel
theorem tabs910 : tab910=bytePrefixes bits910 0 1024 := by decide +kernel
def leaf910 : CountRange 7454720 7462912 505433 505928 := by
  apply makeRange (bytes:=1024) (mask:=bits910) (tab:=tab910) _ tabs910 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7454720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw910
def bits911 : ℕ := eval% primeBits 8192 7462912 sieveRows flagsBase
def tab911 : ℕ := eval% bytePrefixes bits911 0 1024
theorem raw911 : primeBits 8192 7462912 sieveRows flagsBase=bits911 := by decide +kernel
theorem tabs911 : tab911=bytePrefixes bits911 0 1024 := by decide +kernel
def leaf911 : CountRange 7462912 7471104 505928 506439 := by
  apply makeRange (bytes:=1024) (mask:=bits911) (tab:=tab911) _ tabs911 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7462912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw911
def bits912 : ℕ := eval% primeBits 8192 7471104 sieveRows flagsBase
def tab912 : ℕ := eval% bytePrefixes bits912 0 1024
theorem raw912 : primeBits 8192 7471104 sieveRows flagsBase=bits912 := by decide +kernel
theorem tabs912 : tab912=bytePrefixes bits912 0 1024 := by decide +kernel
def leaf912 : CountRange 7471104 7479296 506439 506973 := by
  apply makeRange (bytes:=1024) (mask:=bits912) (tab:=tab912) _ tabs912 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7471104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw912
def bits913 : ℕ := eval% primeBits 8192 7479296 sieveRows flagsBase
def tab913 : ℕ := eval% bytePrefixes bits913 0 1024
theorem raw913 : primeBits 8192 7479296 sieveRows flagsBase=bits913 := by decide +kernel
theorem tabs913 : tab913=bytePrefixes bits913 0 1024 := by decide +kernel
def leaf913 : CountRange 7479296 7487488 506973 507493 := by
  apply makeRange (bytes:=1024) (mask:=bits913) (tab:=tab913) _ tabs913 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7479296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw913
def bits914 : ℕ := eval% primeBits 8192 7487488 sieveRows flagsBase
def tab914 : ℕ := eval% bytePrefixes bits914 0 1024
theorem raw914 : primeBits 8192 7487488 sieveRows flagsBase=bits914 := by decide +kernel
theorem tabs914 : tab914=bytePrefixes bits914 0 1024 := by decide +kernel
def leaf914 : CountRange 7487488 7495680 507493 507982 := by
  apply makeRange (bytes:=1024) (mask:=bits914) (tab:=tab914) _ tabs914 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7487488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw914
def bits915 : ℕ := eval% primeBits 8192 7495680 sieveRows flagsBase
def tab915 : ℕ := eval% bytePrefixes bits915 0 1024
theorem raw915 : primeBits 8192 7495680 sieveRows flagsBase=bits915 := by decide +kernel
theorem tabs915 : tab915=bytePrefixes bits915 0 1024 := by decide +kernel
def leaf915 : CountRange 7495680 7503872 507982 508496 := by
  apply makeRange (bytes:=1024) (mask:=bits915) (tab:=tab915) _ tabs915 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7495680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw915
def bits916 : ℕ := eval% primeBits 8192 7503872 sieveRows flagsBase
def tab916 : ℕ := eval% bytePrefixes bits916 0 1024
theorem raw916 : primeBits 8192 7503872 sieveRows flagsBase=bits916 := by decide +kernel
theorem tabs916 : tab916=bytePrefixes bits916 0 1024 := by decide +kernel
def leaf916 : CountRange 7503872 7512064 508496 509007 := by
  apply makeRange (bytes:=1024) (mask:=bits916) (tab:=tab916) _ tabs916 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7503872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw916
def bits917 : ℕ := eval% primeBits 8192 7512064 sieveRows flagsBase
def tab917 : ℕ := eval% bytePrefixes bits917 0 1024
theorem raw917 : primeBits 8192 7512064 sieveRows flagsBase=bits917 := by decide +kernel
theorem tabs917 : tab917=bytePrefixes bits917 0 1024 := by decide +kernel
def leaf917 : CountRange 7512064 7520256 509007 509527 := by
  apply makeRange (bytes:=1024) (mask:=bits917) (tab:=tab917) _ tabs917 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7512064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw917
def bits918 : ℕ := eval% primeBits 8192 7520256 sieveRows flagsBase
def tab918 : ℕ := eval% bytePrefixes bits918 0 1024
theorem raw918 : primeBits 8192 7520256 sieveRows flagsBase=bits918 := by decide +kernel
theorem tabs918 : tab918=bytePrefixes bits918 0 1024 := by decide +kernel
def leaf918 : CountRange 7520256 7528448 509527 510016 := by
  apply makeRange (bytes:=1024) (mask:=bits918) (tab:=tab918) _ tabs918 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7520256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw918
def bits919 : ℕ := eval% primeBits 8192 7528448 sieveRows flagsBase
def tab919 : ℕ := eval% bytePrefixes bits919 0 1024
theorem raw919 : primeBits 8192 7528448 sieveRows flagsBase=bits919 := by decide +kernel
theorem tabs919 : tab919=bytePrefixes bits919 0 1024 := by decide +kernel
def leaf919 : CountRange 7528448 7536640 510016 510553 := by
  apply makeRange (bytes:=1024) (mask:=bits919) (tab:=tab919) _ tabs919 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7528448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw919
def bits920 : ℕ := eval% primeBits 8192 7536640 sieveRows flagsBase
def tab920 : ℕ := eval% bytePrefixes bits920 0 1024
theorem raw920 : primeBits 8192 7536640 sieveRows flagsBase=bits920 := by decide +kernel
theorem tabs920 : tab920=bytePrefixes bits920 0 1024 := by decide +kernel
def leaf920 : CountRange 7536640 7544832 510553 511077 := by
  apply makeRange (bytes:=1024) (mask:=bits920) (tab:=tab920) _ tabs920 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7536640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw920
def bits921 : ℕ := eval% primeBits 8192 7544832 sieveRows flagsBase
def tab921 : ℕ := eval% bytePrefixes bits921 0 1024
theorem raw921 : primeBits 8192 7544832 sieveRows flagsBase=bits921 := by decide +kernel
theorem tabs921 : tab921=bytePrefixes bits921 0 1024 := by decide +kernel
def leaf921 : CountRange 7544832 7553024 511077 511619 := by
  apply makeRange (bytes:=1024) (mask:=bits921) (tab:=tab921) _ tabs921 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7544832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw921
def bits922 : ℕ := eval% primeBits 8192 7553024 sieveRows flagsBase
def tab922 : ℕ := eval% bytePrefixes bits922 0 1024
theorem raw922 : primeBits 8192 7553024 sieveRows flagsBase=bits922 := by decide +kernel
theorem tabs922 : tab922=bytePrefixes bits922 0 1024 := by decide +kernel
def leaf922 : CountRange 7553024 7561216 511619 512137 := by
  apply makeRange (bytes:=1024) (mask:=bits922) (tab:=tab922) _ tabs922 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7553024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw922
def bits923 : ℕ := eval% primeBits 8192 7561216 sieveRows flagsBase
def tab923 : ℕ := eval% bytePrefixes bits923 0 1024
theorem raw923 : primeBits 8192 7561216 sieveRows flagsBase=bits923 := by decide +kernel
theorem tabs923 : tab923=bytePrefixes bits923 0 1024 := by decide +kernel
def leaf923 : CountRange 7561216 7569408 512137 512631 := by
  apply makeRange (bytes:=1024) (mask:=bits923) (tab:=tab923) _ tabs923 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7561216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw923
def bits924 : ℕ := eval% primeBits 8192 7569408 sieveRows flagsBase
def tab924 : ℕ := eval% bytePrefixes bits924 0 1024
theorem raw924 : primeBits 8192 7569408 sieveRows flagsBase=bits924 := by decide +kernel
theorem tabs924 : tab924=bytePrefixes bits924 0 1024 := by decide +kernel
def leaf924 : CountRange 7569408 7577600 512631 513139 := by
  apply makeRange (bytes:=1024) (mask:=bits924) (tab:=tab924) _ tabs924 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7569408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw924
def bits925 : ℕ := eval% primeBits 8192 7577600 sieveRows flagsBase
def tab925 : ℕ := eval% bytePrefixes bits925 0 1024
theorem raw925 : primeBits 8192 7577600 sieveRows flagsBase=bits925 := by decide +kernel
theorem tabs925 : tab925=bytePrefixes bits925 0 1024 := by decide +kernel
def leaf925 : CountRange 7577600 7585792 513139 513645 := by
  apply makeRange (bytes:=1024) (mask:=bits925) (tab:=tab925) _ tabs925 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7577600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw925
def bits926 : ℕ := eval% primeBits 8192 7585792 sieveRows flagsBase
def tab926 : ℕ := eval% bytePrefixes bits926 0 1024
theorem raw926 : primeBits 8192 7585792 sieveRows flagsBase=bits926 := by decide +kernel
theorem tabs926 : tab926=bytePrefixes bits926 0 1024 := by decide +kernel
def leaf926 : CountRange 7585792 7593984 513645 514180 := by
  apply makeRange (bytes:=1024) (mask:=bits926) (tab:=tab926) _ tabs926 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7585792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw926
def bits927 : ℕ := eval% primeBits 8192 7593984 sieveRows flagsBase
def tab927 : ℕ := eval% bytePrefixes bits927 0 1024
theorem raw927 : primeBits 8192 7593984 sieveRows flagsBase=bits927 := by decide +kernel
theorem tabs927 : tab927=bytePrefixes bits927 0 1024 := by decide +kernel
def leaf927 : CountRange 7593984 7602176 514180 514705 := by
  apply makeRange (bytes:=1024) (mask:=bits927) (tab:=tab927) _ tabs927 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7593984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw927
def group28 : CountRange 7340032 7602176 498177 514705 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf896 leaf897) (joinRange leaf898 leaf899)) (joinRange (joinRange leaf900 leaf901) (joinRange leaf902 leaf903))) (joinRange (joinRange (joinRange leaf904 leaf905) (joinRange leaf906 leaf907)) (joinRange (joinRange leaf908 leaf909) (joinRange leaf910 leaf911)))) (joinRange (joinRange (joinRange (joinRange leaf912 leaf913) (joinRange leaf914 leaf915)) (joinRange (joinRange leaf916 leaf917) (joinRange leaf918 leaf919))) (joinRange (joinRange (joinRange leaf920 leaf921) (joinRange leaf922 leaf923)) (joinRange (joinRange leaf924 leaf925) (joinRange leaf926 leaf927)))))
end FiroozCount.R11
