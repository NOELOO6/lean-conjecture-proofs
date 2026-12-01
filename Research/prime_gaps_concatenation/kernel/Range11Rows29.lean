import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits928 : ℕ := eval% primeBits 8192 7602176 sieveRows flagsBase
def tab928 : ℕ := eval% bytePrefixes bits928 0 1024
theorem raw928 : primeBits 8192 7602176 sieveRows flagsBase=bits928 := by decide +kernel
theorem tabs928 : tab928=bytePrefixes bits928 0 1024 := by decide +kernel
def leaf928 : CountRange 7602176 7610368 514705 515247 := by
  apply makeRange (bytes:=1024) (mask:=bits928) (tab:=tab928) _ tabs928 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7602176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw928
def bits929 : ℕ := eval% primeBits 8192 7610368 sieveRows flagsBase
def tab929 : ℕ := eval% bytePrefixes bits929 0 1024
theorem raw929 : primeBits 8192 7610368 sieveRows flagsBase=bits929 := by decide +kernel
theorem tabs929 : tab929=bytePrefixes bits929 0 1024 := by decide +kernel
def leaf929 : CountRange 7610368 7618560 515247 515749 := by
  apply makeRange (bytes:=1024) (mask:=bits929) (tab:=tab929) _ tabs929 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7610368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw929
def bits930 : ℕ := eval% primeBits 8192 7618560 sieveRows flagsBase
def tab930 : ℕ := eval% bytePrefixes bits930 0 1024
theorem raw930 : primeBits 8192 7618560 sieveRows flagsBase=bits930 := by decide +kernel
theorem tabs930 : tab930=bytePrefixes bits930 0 1024 := by decide +kernel
def leaf930 : CountRange 7618560 7626752 515749 516272 := by
  apply makeRange (bytes:=1024) (mask:=bits930) (tab:=tab930) _ tabs930 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7618560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw930
def bits931 : ℕ := eval% primeBits 8192 7626752 sieveRows flagsBase
def tab931 : ℕ := eval% bytePrefixes bits931 0 1024
theorem raw931 : primeBits 8192 7626752 sieveRows flagsBase=bits931 := by decide +kernel
theorem tabs931 : tab931=bytePrefixes bits931 0 1024 := by decide +kernel
def leaf931 : CountRange 7626752 7634944 516272 516787 := by
  apply makeRange (bytes:=1024) (mask:=bits931) (tab:=tab931) _ tabs931 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7626752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw931
def bits932 : ℕ := eval% primeBits 8192 7634944 sieveRows flagsBase
def tab932 : ℕ := eval% bytePrefixes bits932 0 1024
theorem raw932 : primeBits 8192 7634944 sieveRows flagsBase=bits932 := by decide +kernel
theorem tabs932 : tab932=bytePrefixes bits932 0 1024 := by decide +kernel
def leaf932 : CountRange 7634944 7643136 516787 517295 := by
  apply makeRange (bytes:=1024) (mask:=bits932) (tab:=tab932) _ tabs932 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7634944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw932
def bits933 : ℕ := eval% primeBits 8192 7643136 sieveRows flagsBase
def tab933 : ℕ := eval% bytePrefixes bits933 0 1024
theorem raw933 : primeBits 8192 7643136 sieveRows flagsBase=bits933 := by decide +kernel
theorem tabs933 : tab933=bytePrefixes bits933 0 1024 := by decide +kernel
def leaf933 : CountRange 7643136 7651328 517295 517818 := by
  apply makeRange (bytes:=1024) (mask:=bits933) (tab:=tab933) _ tabs933 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7643136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw933
def bits934 : ℕ := eval% primeBits 8192 7651328 sieveRows flagsBase
def tab934 : ℕ := eval% bytePrefixes bits934 0 1024
theorem raw934 : primeBits 8192 7651328 sieveRows flagsBase=bits934 := by decide +kernel
theorem tabs934 : tab934=bytePrefixes bits934 0 1024 := by decide +kernel
def leaf934 : CountRange 7651328 7659520 517818 518341 := by
  apply makeRange (bytes:=1024) (mask:=bits934) (tab:=tab934) _ tabs934 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7651328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw934
def bits935 : ℕ := eval% primeBits 8192 7659520 sieveRows flagsBase
def tab935 : ℕ := eval% bytePrefixes bits935 0 1024
theorem raw935 : primeBits 8192 7659520 sieveRows flagsBase=bits935 := by decide +kernel
theorem tabs935 : tab935=bytePrefixes bits935 0 1024 := by decide +kernel
def leaf935 : CountRange 7659520 7667712 518341 518854 := by
  apply makeRange (bytes:=1024) (mask:=bits935) (tab:=tab935) _ tabs935 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7659520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw935
def bits936 : ℕ := eval% primeBits 8192 7667712 sieveRows flagsBase
def tab936 : ℕ := eval% bytePrefixes bits936 0 1024
theorem raw936 : primeBits 8192 7667712 sieveRows flagsBase=bits936 := by decide +kernel
theorem tabs936 : tab936=bytePrefixes bits936 0 1024 := by decide +kernel
def leaf936 : CountRange 7667712 7675904 518854 519374 := by
  apply makeRange (bytes:=1024) (mask:=bits936) (tab:=tab936) _ tabs936 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7667712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw936
def bits937 : ℕ := eval% primeBits 8192 7675904 sieveRows flagsBase
def tab937 : ℕ := eval% bytePrefixes bits937 0 1024
theorem raw937 : primeBits 8192 7675904 sieveRows flagsBase=bits937 := by decide +kernel
theorem tabs937 : tab937=bytePrefixes bits937 0 1024 := by decide +kernel
def leaf937 : CountRange 7675904 7684096 519374 519884 := by
  apply makeRange (bytes:=1024) (mask:=bits937) (tab:=tab937) _ tabs937 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7675904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw937
def bits938 : ℕ := eval% primeBits 8192 7684096 sieveRows flagsBase
def tab938 : ℕ := eval% bytePrefixes bits938 0 1024
theorem raw938 : primeBits 8192 7684096 sieveRows flagsBase=bits938 := by decide +kernel
theorem tabs938 : tab938=bytePrefixes bits938 0 1024 := by decide +kernel
def leaf938 : CountRange 7684096 7692288 519884 520414 := by
  apply makeRange (bytes:=1024) (mask:=bits938) (tab:=tab938) _ tabs938 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7684096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw938
def bits939 : ℕ := eval% primeBits 8192 7692288 sieveRows flagsBase
def tab939 : ℕ := eval% bytePrefixes bits939 0 1024
theorem raw939 : primeBits 8192 7692288 sieveRows flagsBase=bits939 := by decide +kernel
theorem tabs939 : tab939=bytePrefixes bits939 0 1024 := by decide +kernel
def leaf939 : CountRange 7692288 7700480 520414 520939 := by
  apply makeRange (bytes:=1024) (mask:=bits939) (tab:=tab939) _ tabs939 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7692288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw939
def bits940 : ℕ := eval% primeBits 8192 7700480 sieveRows flagsBase
def tab940 : ℕ := eval% bytePrefixes bits940 0 1024
theorem raw940 : primeBits 8192 7700480 sieveRows flagsBase=bits940 := by decide +kernel
theorem tabs940 : tab940=bytePrefixes bits940 0 1024 := by decide +kernel
def leaf940 : CountRange 7700480 7708672 520939 521440 := by
  apply makeRange (bytes:=1024) (mask:=bits940) (tab:=tab940) _ tabs940 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7700480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw940
def bits941 : ℕ := eval% primeBits 8192 7708672 sieveRows flagsBase
def tab941 : ℕ := eval% bytePrefixes bits941 0 1024
theorem raw941 : primeBits 8192 7708672 sieveRows flagsBase=bits941 := by decide +kernel
theorem tabs941 : tab941=bytePrefixes bits941 0 1024 := by decide +kernel
def leaf941 : CountRange 7708672 7716864 521440 521964 := by
  apply makeRange (bytes:=1024) (mask:=bits941) (tab:=tab941) _ tabs941 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7708672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw941
def bits942 : ℕ := eval% primeBits 8192 7716864 sieveRows flagsBase
def tab942 : ℕ := eval% bytePrefixes bits942 0 1024
theorem raw942 : primeBits 8192 7716864 sieveRows flagsBase=bits942 := by decide +kernel
theorem tabs942 : tab942=bytePrefixes bits942 0 1024 := by decide +kernel
def leaf942 : CountRange 7716864 7725056 521964 522493 := by
  apply makeRange (bytes:=1024) (mask:=bits942) (tab:=tab942) _ tabs942 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7716864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw942
def bits943 : ℕ := eval% primeBits 8192 7725056 sieveRows flagsBase
def tab943 : ℕ := eval% bytePrefixes bits943 0 1024
theorem raw943 : primeBits 8192 7725056 sieveRows flagsBase=bits943 := by decide +kernel
theorem tabs943 : tab943=bytePrefixes bits943 0 1024 := by decide +kernel
def leaf943 : CountRange 7725056 7733248 522493 522988 := by
  apply makeRange (bytes:=1024) (mask:=bits943) (tab:=tab943) _ tabs943 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7725056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw943
def bits944 : ℕ := eval% primeBits 8192 7733248 sieveRows flagsBase
def tab944 : ℕ := eval% bytePrefixes bits944 0 1024
theorem raw944 : primeBits 8192 7733248 sieveRows flagsBase=bits944 := by decide +kernel
theorem tabs944 : tab944=bytePrefixes bits944 0 1024 := by decide +kernel
def leaf944 : CountRange 7733248 7741440 522988 523502 := by
  apply makeRange (bytes:=1024) (mask:=bits944) (tab:=tab944) _ tabs944 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7733248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw944
def bits945 : ℕ := eval% primeBits 8192 7741440 sieveRows flagsBase
def tab945 : ℕ := eval% bytePrefixes bits945 0 1024
theorem raw945 : primeBits 8192 7741440 sieveRows flagsBase=bits945 := by decide +kernel
theorem tabs945 : tab945=bytePrefixes bits945 0 1024 := by decide +kernel
def leaf945 : CountRange 7741440 7749632 523502 524007 := by
  apply makeRange (bytes:=1024) (mask:=bits945) (tab:=tab945) _ tabs945 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7741440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw945
def bits946 : ℕ := eval% primeBits 8192 7749632 sieveRows flagsBase
def tab946 : ℕ := eval% bytePrefixes bits946 0 1024
theorem raw946 : primeBits 8192 7749632 sieveRows flagsBase=bits946 := by decide +kernel
theorem tabs946 : tab946=bytePrefixes bits946 0 1024 := by decide +kernel
def leaf946 : CountRange 7749632 7757824 524007 524527 := by
  apply makeRange (bytes:=1024) (mask:=bits946) (tab:=tab946) _ tabs946 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7749632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw946
def bits947 : ℕ := eval% primeBits 8192 7757824 sieveRows flagsBase
def tab947 : ℕ := eval% bytePrefixes bits947 0 1024
theorem raw947 : primeBits 8192 7757824 sieveRows flagsBase=bits947 := by decide +kernel
theorem tabs947 : tab947=bytePrefixes bits947 0 1024 := by decide +kernel
def leaf947 : CountRange 7757824 7766016 524527 525034 := by
  apply makeRange (bytes:=1024) (mask:=bits947) (tab:=tab947) _ tabs947 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7757824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw947
def bits948 : ℕ := eval% primeBits 8192 7766016 sieveRows flagsBase
def tab948 : ℕ := eval% bytePrefixes bits948 0 1024
theorem raw948 : primeBits 8192 7766016 sieveRows flagsBase=bits948 := by decide +kernel
theorem tabs948 : tab948=bytePrefixes bits948 0 1024 := by decide +kernel
def leaf948 : CountRange 7766016 7774208 525034 525559 := by
  apply makeRange (bytes:=1024) (mask:=bits948) (tab:=tab948) _ tabs948 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7766016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw948
def bits949 : ℕ := eval% primeBits 8192 7774208 sieveRows flagsBase
def tab949 : ℕ := eval% bytePrefixes bits949 0 1024
theorem raw949 : primeBits 8192 7774208 sieveRows flagsBase=bits949 := by decide +kernel
theorem tabs949 : tab949=bytePrefixes bits949 0 1024 := by decide +kernel
def leaf949 : CountRange 7774208 7782400 525559 526068 := by
  apply makeRange (bytes:=1024) (mask:=bits949) (tab:=tab949) _ tabs949 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7774208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw949
def bits950 : ℕ := eval% primeBits 8192 7782400 sieveRows flagsBase
def tab950 : ℕ := eval% bytePrefixes bits950 0 1024
theorem raw950 : primeBits 8192 7782400 sieveRows flagsBase=bits950 := by decide +kernel
theorem tabs950 : tab950=bytePrefixes bits950 0 1024 := by decide +kernel
def leaf950 : CountRange 7782400 7790592 526068 526558 := by
  apply makeRange (bytes:=1024) (mask:=bits950) (tab:=tab950) _ tabs950 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7782400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw950
def bits951 : ℕ := eval% primeBits 8192 7790592 sieveRows flagsBase
def tab951 : ℕ := eval% bytePrefixes bits951 0 1024
theorem raw951 : primeBits 8192 7790592 sieveRows flagsBase=bits951 := by decide +kernel
theorem tabs951 : tab951=bytePrefixes bits951 0 1024 := by decide +kernel
def leaf951 : CountRange 7790592 7798784 526558 527072 := by
  apply makeRange (bytes:=1024) (mask:=bits951) (tab:=tab951) _ tabs951 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7790592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw951
def bits952 : ℕ := eval% primeBits 8192 7798784 sieveRows flagsBase
def tab952 : ℕ := eval% bytePrefixes bits952 0 1024
theorem raw952 : primeBits 8192 7798784 sieveRows flagsBase=bits952 := by decide +kernel
theorem tabs952 : tab952=bytePrefixes bits952 0 1024 := by decide +kernel
def leaf952 : CountRange 7798784 7806976 527072 527599 := by
  apply makeRange (bytes:=1024) (mask:=bits952) (tab:=tab952) _ tabs952 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7798784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw952
def bits953 : ℕ := eval% primeBits 8192 7806976 sieveRows flagsBase
def tab953 : ℕ := eval% bytePrefixes bits953 0 1024
theorem raw953 : primeBits 8192 7806976 sieveRows flagsBase=bits953 := by decide +kernel
theorem tabs953 : tab953=bytePrefixes bits953 0 1024 := by decide +kernel
def leaf953 : CountRange 7806976 7815168 527599 528136 := by
  apply makeRange (bytes:=1024) (mask:=bits953) (tab:=tab953) _ tabs953 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7806976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw953
def bits954 : ℕ := eval% primeBits 8192 7815168 sieveRows flagsBase
def tab954 : ℕ := eval% bytePrefixes bits954 0 1024
theorem raw954 : primeBits 8192 7815168 sieveRows flagsBase=bits954 := by decide +kernel
theorem tabs954 : tab954=bytePrefixes bits954 0 1024 := by decide +kernel
def leaf954 : CountRange 7815168 7823360 528136 528644 := by
  apply makeRange (bytes:=1024) (mask:=bits954) (tab:=tab954) _ tabs954 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7815168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw954
def bits955 : ℕ := eval% primeBits 8192 7823360 sieveRows flagsBase
def tab955 : ℕ := eval% bytePrefixes bits955 0 1024
theorem raw955 : primeBits 8192 7823360 sieveRows flagsBase=bits955 := by decide +kernel
theorem tabs955 : tab955=bytePrefixes bits955 0 1024 := by decide +kernel
def leaf955 : CountRange 7823360 7831552 528644 529148 := by
  apply makeRange (bytes:=1024) (mask:=bits955) (tab:=tab955) _ tabs955 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7823360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw955
def bits956 : ℕ := eval% primeBits 8192 7831552 sieveRows flagsBase
def tab956 : ℕ := eval% bytePrefixes bits956 0 1024
theorem raw956 : primeBits 8192 7831552 sieveRows flagsBase=bits956 := by decide +kernel
theorem tabs956 : tab956=bytePrefixes bits956 0 1024 := by decide +kernel
def leaf956 : CountRange 7831552 7839744 529148 529674 := by
  apply makeRange (bytes:=1024) (mask:=bits956) (tab:=tab956) _ tabs956 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7831552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw956
def bits957 : ℕ := eval% primeBits 8192 7839744 sieveRows flagsBase
def tab957 : ℕ := eval% bytePrefixes bits957 0 1024
theorem raw957 : primeBits 8192 7839744 sieveRows flagsBase=bits957 := by decide +kernel
theorem tabs957 : tab957=bytePrefixes bits957 0 1024 := by decide +kernel
def leaf957 : CountRange 7839744 7847936 529674 530217 := by
  apply makeRange (bytes:=1024) (mask:=bits957) (tab:=tab957) _ tabs957 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7839744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw957
def bits958 : ℕ := eval% primeBits 8192 7847936 sieveRows flagsBase
def tab958 : ℕ := eval% bytePrefixes bits958 0 1024
theorem raw958 : primeBits 8192 7847936 sieveRows flagsBase=bits958 := by decide +kernel
theorem tabs958 : tab958=bytePrefixes bits958 0 1024 := by decide +kernel
def leaf958 : CountRange 7847936 7856128 530217 530728 := by
  apply makeRange (bytes:=1024) (mask:=bits958) (tab:=tab958) _ tabs958 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7847936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw958
def bits959 : ℕ := eval% primeBits 8192 7856128 sieveRows flagsBase
def tab959 : ℕ := eval% bytePrefixes bits959 0 1024
theorem raw959 : primeBits 8192 7856128 sieveRows flagsBase=bits959 := by decide +kernel
theorem tabs959 : tab959=bytePrefixes bits959 0 1024 := by decide +kernel
def leaf959 : CountRange 7856128 7864320 530728 531252 := by
  apply makeRange (bytes:=1024) (mask:=bits959) (tab:=tab959) _ tabs959 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7856128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw959
def group29 : CountRange 7602176 7864320 514705 531252 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf928 leaf929) (joinRange leaf930 leaf931)) (joinRange (joinRange leaf932 leaf933) (joinRange leaf934 leaf935))) (joinRange (joinRange (joinRange leaf936 leaf937) (joinRange leaf938 leaf939)) (joinRange (joinRange leaf940 leaf941) (joinRange leaf942 leaf943)))) (joinRange (joinRange (joinRange (joinRange leaf944 leaf945) (joinRange leaf946 leaf947)) (joinRange (joinRange leaf948 leaf949) (joinRange leaf950 leaf951))) (joinRange (joinRange (joinRange leaf952 leaf953) (joinRange leaf954 leaf955)) (joinRange (joinRange leaf956 leaf957) (joinRange leaf958 leaf959)))))
end FiroozCount.R11
