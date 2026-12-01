import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1984 : ℕ := eval% primeBits 8192 16252928 sieveRows flagsBase
def tab1984 : ℕ := eval% bytePrefixes bits1984 0 1024
theorem raw1984 : primeBits 8192 16252928 sieveRows flagsBase=bits1984 := by decide +kernel
theorem tabs1984 : tab1984=bytePrefixes bits1984 0 1024 := by decide +kernel
def leaf1984 : CountRange 16252928 16261120 1046324 1046825 := by
  apply makeRange (bytes:=1024) (mask:=bits1984) (tab:=tab1984) _ tabs1984 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16252928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1984
def bits1985 : ℕ := eval% primeBits 8192 16261120 sieveRows flagsBase
def tab1985 : ℕ := eval% bytePrefixes bits1985 0 1024
theorem raw1985 : primeBits 8192 16261120 sieveRows flagsBase=bits1985 := by decide +kernel
theorem tabs1985 : tab1985=bytePrefixes bits1985 0 1024 := by decide +kernel
def leaf1985 : CountRange 16261120 16269312 1046825 1047340 := by
  apply makeRange (bytes:=1024) (mask:=bits1985) (tab:=tab1985) _ tabs1985 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16261120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1985
def bits1986 : ℕ := eval% primeBits 8192 16269312 sieveRows flagsBase
def tab1986 : ℕ := eval% bytePrefixes bits1986 0 1024
theorem raw1986 : primeBits 8192 16269312 sieveRows flagsBase=bits1986 := by decide +kernel
theorem tabs1986 : tab1986=bytePrefixes bits1986 0 1024 := by decide +kernel
def leaf1986 : CountRange 16269312 16277504 1047340 1047826 := by
  apply makeRange (bytes:=1024) (mask:=bits1986) (tab:=tab1986) _ tabs1986 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16269312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1986
def bits1987 : ℕ := eval% primeBits 8192 16277504 sieveRows flagsBase
def tab1987 : ℕ := eval% bytePrefixes bits1987 0 1024
theorem raw1987 : primeBits 8192 16277504 sieveRows flagsBase=bits1987 := by decide +kernel
theorem tabs1987 : tab1987=bytePrefixes bits1987 0 1024 := by decide +kernel
def leaf1987 : CountRange 16277504 16285696 1047826 1048299 := by
  apply makeRange (bytes:=1024) (mask:=bits1987) (tab:=tab1987) _ tabs1987 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16277504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1987
def bits1988 : ℕ := eval% primeBits 8192 16285696 sieveRows flagsBase
def tab1988 : ℕ := eval% bytePrefixes bits1988 0 1024
theorem raw1988 : primeBits 8192 16285696 sieveRows flagsBase=bits1988 := by decide +kernel
theorem tabs1988 : tab1988=bytePrefixes bits1988 0 1024 := by decide +kernel
def leaf1988 : CountRange 16285696 16293888 1048299 1048806 := by
  apply makeRange (bytes:=1024) (mask:=bits1988) (tab:=tab1988) _ tabs1988 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16285696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1988
def bits1989 : ℕ := eval% primeBits 8192 16293888 sieveRows flagsBase
def tab1989 : ℕ := eval% bytePrefixes bits1989 0 1024
theorem raw1989 : primeBits 8192 16293888 sieveRows flagsBase=bits1989 := by decide +kernel
theorem tabs1989 : tab1989=bytePrefixes bits1989 0 1024 := by decide +kernel
def leaf1989 : CountRange 16293888 16302080 1048806 1049300 := by
  apply makeRange (bytes:=1024) (mask:=bits1989) (tab:=tab1989) _ tabs1989 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16293888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1989
def bits1990 : ℕ := eval% primeBits 8192 16302080 sieveRows flagsBase
def tab1990 : ℕ := eval% bytePrefixes bits1990 0 1024
theorem raw1990 : primeBits 8192 16302080 sieveRows flagsBase=bits1990 := by decide +kernel
theorem tabs1990 : tab1990=bytePrefixes bits1990 0 1024 := by decide +kernel
def leaf1990 : CountRange 16302080 16310272 1049300 1049810 := by
  apply makeRange (bytes:=1024) (mask:=bits1990) (tab:=tab1990) _ tabs1990 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16302080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1990
def bits1991 : ℕ := eval% primeBits 8192 16310272 sieveRows flagsBase
def tab1991 : ℕ := eval% bytePrefixes bits1991 0 1024
theorem raw1991 : primeBits 8192 16310272 sieveRows flagsBase=bits1991 := by decide +kernel
theorem tabs1991 : tab1991=bytePrefixes bits1991 0 1024 := by decide +kernel
def leaf1991 : CountRange 16310272 16318464 1049810 1050283 := by
  apply makeRange (bytes:=1024) (mask:=bits1991) (tab:=tab1991) _ tabs1991 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16310272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1991
def bits1992 : ℕ := eval% primeBits 8192 16318464 sieveRows flagsBase
def tab1992 : ℕ := eval% bytePrefixes bits1992 0 1024
theorem raw1992 : primeBits 8192 16318464 sieveRows flagsBase=bits1992 := by decide +kernel
theorem tabs1992 : tab1992=bytePrefixes bits1992 0 1024 := by decide +kernel
def leaf1992 : CountRange 16318464 16326656 1050283 1050750 := by
  apply makeRange (bytes:=1024) (mask:=bits1992) (tab:=tab1992) _ tabs1992 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16318464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1992
def bits1993 : ℕ := eval% primeBits 8192 16326656 sieveRows flagsBase
def tab1993 : ℕ := eval% bytePrefixes bits1993 0 1024
theorem raw1993 : primeBits 8192 16326656 sieveRows flagsBase=bits1993 := by decide +kernel
theorem tabs1993 : tab1993=bytePrefixes bits1993 0 1024 := by decide +kernel
def leaf1993 : CountRange 16326656 16334848 1050750 1051234 := by
  apply makeRange (bytes:=1024) (mask:=bits1993) (tab:=tab1993) _ tabs1993 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16326656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1993
def bits1994 : ℕ := eval% primeBits 8192 16334848 sieveRows flagsBase
def tab1994 : ℕ := eval% bytePrefixes bits1994 0 1024
theorem raw1994 : primeBits 8192 16334848 sieveRows flagsBase=bits1994 := by decide +kernel
theorem tabs1994 : tab1994=bytePrefixes bits1994 0 1024 := by decide +kernel
def leaf1994 : CountRange 16334848 16343040 1051234 1051719 := by
  apply makeRange (bytes:=1024) (mask:=bits1994) (tab:=tab1994) _ tabs1994 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16334848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1994
def bits1995 : ℕ := eval% primeBits 8192 16343040 sieveRows flagsBase
def tab1995 : ℕ := eval% bytePrefixes bits1995 0 1024
theorem raw1995 : primeBits 8192 16343040 sieveRows flagsBase=bits1995 := by decide +kernel
theorem tabs1995 : tab1995=bytePrefixes bits1995 0 1024 := by decide +kernel
def leaf1995 : CountRange 16343040 16351232 1051719 1052219 := by
  apply makeRange (bytes:=1024) (mask:=bits1995) (tab:=tab1995) _ tabs1995 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16343040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1995
def bits1996 : ℕ := eval% primeBits 8192 16351232 sieveRows flagsBase
def tab1996 : ℕ := eval% bytePrefixes bits1996 0 1024
theorem raw1996 : primeBits 8192 16351232 sieveRows flagsBase=bits1996 := by decide +kernel
theorem tabs1996 : tab1996=bytePrefixes bits1996 0 1024 := by decide +kernel
def leaf1996 : CountRange 16351232 16359424 1052219 1052707 := by
  apply makeRange (bytes:=1024) (mask:=bits1996) (tab:=tab1996) _ tabs1996 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16351232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1996
def bits1997 : ℕ := eval% primeBits 8192 16359424 sieveRows flagsBase
def tab1997 : ℕ := eval% bytePrefixes bits1997 0 1024
theorem raw1997 : primeBits 8192 16359424 sieveRows flagsBase=bits1997 := by decide +kernel
theorem tabs1997 : tab1997=bytePrefixes bits1997 0 1024 := by decide +kernel
def leaf1997 : CountRange 16359424 16367616 1052707 1053195 := by
  apply makeRange (bytes:=1024) (mask:=bits1997) (tab:=tab1997) _ tabs1997 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16359424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1997
def bits1998 : ℕ := eval% primeBits 8192 16367616 sieveRows flagsBase
def tab1998 : ℕ := eval% bytePrefixes bits1998 0 1024
theorem raw1998 : primeBits 8192 16367616 sieveRows flagsBase=bits1998 := by decide +kernel
theorem tabs1998 : tab1998=bytePrefixes bits1998 0 1024 := by decide +kernel
def leaf1998 : CountRange 16367616 16375808 1053195 1053681 := by
  apply makeRange (bytes:=1024) (mask:=bits1998) (tab:=tab1998) _ tabs1998 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16367616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1998
def bits1999 : ℕ := eval% primeBits 8192 16375808 sieveRows flagsBase
def tab1999 : ℕ := eval% bytePrefixes bits1999 0 1024
theorem raw1999 : primeBits 8192 16375808 sieveRows flagsBase=bits1999 := by decide +kernel
theorem tabs1999 : tab1999=bytePrefixes bits1999 0 1024 := by decide +kernel
def leaf1999 : CountRange 16375808 16384000 1053681 1054172 := by
  apply makeRange (bytes:=1024) (mask:=bits1999) (tab:=tab1999) _ tabs1999 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16375808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1999
def bits2000 : ℕ := eval% primeBits 8192 16384000 sieveRows flagsBase
def tab2000 : ℕ := eval% bytePrefixes bits2000 0 1024
theorem raw2000 : primeBits 8192 16384000 sieveRows flagsBase=bits2000 := by decide +kernel
theorem tabs2000 : tab2000=bytePrefixes bits2000 0 1024 := by decide +kernel
def leaf2000 : CountRange 16384000 16392192 1054172 1054675 := by
  apply makeRange (bytes:=1024) (mask:=bits2000) (tab:=tab2000) _ tabs2000 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16384000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2000
def bits2001 : ℕ := eval% primeBits 8192 16392192 sieveRows flagsBase
def tab2001 : ℕ := eval% bytePrefixes bits2001 0 1024
theorem raw2001 : primeBits 8192 16392192 sieveRows flagsBase=bits2001 := by decide +kernel
theorem tabs2001 : tab2001=bytePrefixes bits2001 0 1024 := by decide +kernel
def leaf2001 : CountRange 16392192 16400384 1054675 1055159 := by
  apply makeRange (bytes:=1024) (mask:=bits2001) (tab:=tab2001) _ tabs2001 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16392192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2001
def bits2002 : ℕ := eval% primeBits 8192 16400384 sieveRows flagsBase
def tab2002 : ℕ := eval% bytePrefixes bits2002 0 1024
theorem raw2002 : primeBits 8192 16400384 sieveRows flagsBase=bits2002 := by decide +kernel
theorem tabs2002 : tab2002=bytePrefixes bits2002 0 1024 := by decide +kernel
def leaf2002 : CountRange 16400384 16408576 1055159 1055653 := by
  apply makeRange (bytes:=1024) (mask:=bits2002) (tab:=tab2002) _ tabs2002 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16400384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2002
def bits2003 : ℕ := eval% primeBits 8192 16408576 sieveRows flagsBase
def tab2003 : ℕ := eval% bytePrefixes bits2003 0 1024
theorem raw2003 : primeBits 8192 16408576 sieveRows flagsBase=bits2003 := by decide +kernel
theorem tabs2003 : tab2003=bytePrefixes bits2003 0 1024 := by decide +kernel
def leaf2003 : CountRange 16408576 16416768 1055653 1056157 := by
  apply makeRange (bytes:=1024) (mask:=bits2003) (tab:=tab2003) _ tabs2003 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16408576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2003
def bits2004 : ℕ := eval% primeBits 8192 16416768 sieveRows flagsBase
def tab2004 : ℕ := eval% bytePrefixes bits2004 0 1024
theorem raw2004 : primeBits 8192 16416768 sieveRows flagsBase=bits2004 := by decide +kernel
theorem tabs2004 : tab2004=bytePrefixes bits2004 0 1024 := by decide +kernel
def leaf2004 : CountRange 16416768 16424960 1056157 1056672 := by
  apply makeRange (bytes:=1024) (mask:=bits2004) (tab:=tab2004) _ tabs2004 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16416768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2004
def bits2005 : ℕ := eval% primeBits 8192 16424960 sieveRows flagsBase
def tab2005 : ℕ := eval% bytePrefixes bits2005 0 1024
theorem raw2005 : primeBits 8192 16424960 sieveRows flagsBase=bits2005 := by decide +kernel
theorem tabs2005 : tab2005=bytePrefixes bits2005 0 1024 := by decide +kernel
def leaf2005 : CountRange 16424960 16433152 1056672 1057155 := by
  apply makeRange (bytes:=1024) (mask:=bits2005) (tab:=tab2005) _ tabs2005 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16424960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2005
def bits2006 : ℕ := eval% primeBits 8192 16433152 sieveRows flagsBase
def tab2006 : ℕ := eval% bytePrefixes bits2006 0 1024
theorem raw2006 : primeBits 8192 16433152 sieveRows flagsBase=bits2006 := by decide +kernel
theorem tabs2006 : tab2006=bytePrefixes bits2006 0 1024 := by decide +kernel
def leaf2006 : CountRange 16433152 16441344 1057155 1057663 := by
  apply makeRange (bytes:=1024) (mask:=bits2006) (tab:=tab2006) _ tabs2006 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16433152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2006
def bits2007 : ℕ := eval% primeBits 8192 16441344 sieveRows flagsBase
def tab2007 : ℕ := eval% bytePrefixes bits2007 0 1024
theorem raw2007 : primeBits 8192 16441344 sieveRows flagsBase=bits2007 := by decide +kernel
theorem tabs2007 : tab2007=bytePrefixes bits2007 0 1024 := by decide +kernel
def leaf2007 : CountRange 16441344 16449536 1057663 1058154 := by
  apply makeRange (bytes:=1024) (mask:=bits2007) (tab:=tab2007) _ tabs2007 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16441344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2007
def bits2008 : ℕ := eval% primeBits 8192 16449536 sieveRows flagsBase
def tab2008 : ℕ := eval% bytePrefixes bits2008 0 1024
theorem raw2008 : primeBits 8192 16449536 sieveRows flagsBase=bits2008 := by decide +kernel
theorem tabs2008 : tab2008=bytePrefixes bits2008 0 1024 := by decide +kernel
def leaf2008 : CountRange 16449536 16457728 1058154 1058614 := by
  apply makeRange (bytes:=1024) (mask:=bits2008) (tab:=tab2008) _ tabs2008 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16449536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2008
def bits2009 : ℕ := eval% primeBits 8192 16457728 sieveRows flagsBase
def tab2009 : ℕ := eval% bytePrefixes bits2009 0 1024
theorem raw2009 : primeBits 8192 16457728 sieveRows flagsBase=bits2009 := by decide +kernel
theorem tabs2009 : tab2009=bytePrefixes bits2009 0 1024 := by decide +kernel
def leaf2009 : CountRange 16457728 16465920 1058614 1059109 := by
  apply makeRange (bytes:=1024) (mask:=bits2009) (tab:=tab2009) _ tabs2009 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16457728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2009
def bits2010 : ℕ := eval% primeBits 8192 16465920 sieveRows flagsBase
def tab2010 : ℕ := eval% bytePrefixes bits2010 0 1024
theorem raw2010 : primeBits 8192 16465920 sieveRows flagsBase=bits2010 := by decide +kernel
theorem tabs2010 : tab2010=bytePrefixes bits2010 0 1024 := by decide +kernel
def leaf2010 : CountRange 16465920 16474112 1059109 1059610 := by
  apply makeRange (bytes:=1024) (mask:=bits2010) (tab:=tab2010) _ tabs2010 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16465920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2010
def bits2011 : ℕ := eval% primeBits 8192 16474112 sieveRows flagsBase
def tab2011 : ℕ := eval% bytePrefixes bits2011 0 1024
theorem raw2011 : primeBits 8192 16474112 sieveRows flagsBase=bits2011 := by decide +kernel
theorem tabs2011 : tab2011=bytePrefixes bits2011 0 1024 := by decide +kernel
def leaf2011 : CountRange 16474112 16482304 1059610 1060107 := by
  apply makeRange (bytes:=1024) (mask:=bits2011) (tab:=tab2011) _ tabs2011 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16474112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2011
def bits2012 : ℕ := eval% primeBits 8192 16482304 sieveRows flagsBase
def tab2012 : ℕ := eval% bytePrefixes bits2012 0 1024
theorem raw2012 : primeBits 8192 16482304 sieveRows flagsBase=bits2012 := by decide +kernel
theorem tabs2012 : tab2012=bytePrefixes bits2012 0 1024 := by decide +kernel
def leaf2012 : CountRange 16482304 16490496 1060107 1060617 := by
  apply makeRange (bytes:=1024) (mask:=bits2012) (tab:=tab2012) _ tabs2012 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16482304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2012
def bits2013 : ℕ := eval% primeBits 8192 16490496 sieveRows flagsBase
def tab2013 : ℕ := eval% bytePrefixes bits2013 0 1024
theorem raw2013 : primeBits 8192 16490496 sieveRows flagsBase=bits2013 := by decide +kernel
theorem tabs2013 : tab2013=bytePrefixes bits2013 0 1024 := by decide +kernel
def leaf2013 : CountRange 16490496 16498688 1060617 1061112 := by
  apply makeRange (bytes:=1024) (mask:=bits2013) (tab:=tab2013) _ tabs2013 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16490496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2013
def bits2014 : ℕ := eval% primeBits 8192 16498688 sieveRows flagsBase
def tab2014 : ℕ := eval% bytePrefixes bits2014 0 1024
theorem raw2014 : primeBits 8192 16498688 sieveRows flagsBase=bits2014 := by decide +kernel
theorem tabs2014 : tab2014=bytePrefixes bits2014 0 1024 := by decide +kernel
def leaf2014 : CountRange 16498688 16506880 1061112 1061610 := by
  apply makeRange (bytes:=1024) (mask:=bits2014) (tab:=tab2014) _ tabs2014 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16498688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2014
def bits2015 : ℕ := eval% primeBits 8192 16506880 sieveRows flagsBase
def tab2015 : ℕ := eval% bytePrefixes bits2015 0 1024
theorem raw2015 : primeBits 8192 16506880 sieveRows flagsBase=bits2015 := by decide +kernel
theorem tabs2015 : tab2015=bytePrefixes bits2015 0 1024 := by decide +kernel
def leaf2015 : CountRange 16506880 16515072 1061610 1062101 := by
  apply makeRange (bytes:=1024) (mask:=bits2015) (tab:=tab2015) _ tabs2015 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16506880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2015
def group62 : CountRange 16252928 16515072 1046324 1062101 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1984 leaf1985) (joinRange leaf1986 leaf1987)) (joinRange (joinRange leaf1988 leaf1989) (joinRange leaf1990 leaf1991))) (joinRange (joinRange (joinRange leaf1992 leaf1993) (joinRange leaf1994 leaf1995)) (joinRange (joinRange leaf1996 leaf1997) (joinRange leaf1998 leaf1999)))) (joinRange (joinRange (joinRange (joinRange leaf2000 leaf2001) (joinRange leaf2002 leaf2003)) (joinRange (joinRange leaf2004 leaf2005) (joinRange leaf2006 leaf2007))) (joinRange (joinRange (joinRange leaf2008 leaf2009) (joinRange leaf2010 leaf2011)) (joinRange (joinRange leaf2012 leaf2013) (joinRange leaf2014 leaf2015)))))
end FiroozCount.R11
