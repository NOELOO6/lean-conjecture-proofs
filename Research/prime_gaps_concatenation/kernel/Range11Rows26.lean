import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits832 : ℕ := eval% primeBits 8192 6815744 sieveRows flagsBase
def tab832 : ℕ := eval% bytePrefixes bits832 0 1024
theorem raw832 : primeBits 8192 6815744 sieveRows flagsBase=bits832 := by decide +kernel
theorem tabs832 : tab832=bytePrefixes bits832 0 1024 := by decide +kernel
def leaf832 : CountRange 6815744 6823936 464881 465407 := by
  apply makeRange (bytes:=1024) (mask:=bits832) (tab:=tab832) _ tabs832 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6815744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw832
def bits833 : ℕ := eval% primeBits 8192 6823936 sieveRows flagsBase
def tab833 : ℕ := eval% bytePrefixes bits833 0 1024
theorem raw833 : primeBits 8192 6823936 sieveRows flagsBase=bits833 := by decide +kernel
theorem tabs833 : tab833=bytePrefixes bits833 0 1024 := by decide +kernel
def leaf833 : CountRange 6823936 6832128 465407 465925 := by
  apply makeRange (bytes:=1024) (mask:=bits833) (tab:=tab833) _ tabs833 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6823936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw833
def bits834 : ℕ := eval% primeBits 8192 6832128 sieveRows flagsBase
def tab834 : ℕ := eval% bytePrefixes bits834 0 1024
theorem raw834 : primeBits 8192 6832128 sieveRows flagsBase=bits834 := by decide +kernel
theorem tabs834 : tab834=bytePrefixes bits834 0 1024 := by decide +kernel
def leaf834 : CountRange 6832128 6840320 465925 466447 := by
  apply makeRange (bytes:=1024) (mask:=bits834) (tab:=tab834) _ tabs834 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6832128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw834
def bits835 : ℕ := eval% primeBits 8192 6840320 sieveRows flagsBase
def tab835 : ℕ := eval% bytePrefixes bits835 0 1024
theorem raw835 : primeBits 8192 6840320 sieveRows flagsBase=bits835 := by decide +kernel
theorem tabs835 : tab835=bytePrefixes bits835 0 1024 := by decide +kernel
def leaf835 : CountRange 6840320 6848512 466447 466969 := by
  apply makeRange (bytes:=1024) (mask:=bits835) (tab:=tab835) _ tabs835 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6840320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw835
def bits836 : ℕ := eval% primeBits 8192 6848512 sieveRows flagsBase
def tab836 : ℕ := eval% bytePrefixes bits836 0 1024
theorem raw836 : primeBits 8192 6848512 sieveRows flagsBase=bits836 := by decide +kernel
theorem tabs836 : tab836=bytePrefixes bits836 0 1024 := by decide +kernel
def leaf836 : CountRange 6848512 6856704 466969 467505 := by
  apply makeRange (bytes:=1024) (mask:=bits836) (tab:=tab836) _ tabs836 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6848512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw836
def bits837 : ℕ := eval% primeBits 8192 6856704 sieveRows flagsBase
def tab837 : ℕ := eval% bytePrefixes bits837 0 1024
theorem raw837 : primeBits 8192 6856704 sieveRows flagsBase=bits837 := by decide +kernel
theorem tabs837 : tab837=bytePrefixes bits837 0 1024 := by decide +kernel
def leaf837 : CountRange 6856704 6864896 467505 468044 := by
  apply makeRange (bytes:=1024) (mask:=bits837) (tab:=tab837) _ tabs837 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6856704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw837
def bits838 : ℕ := eval% primeBits 8192 6864896 sieveRows flagsBase
def tab838 : ℕ := eval% bytePrefixes bits838 0 1024
theorem raw838 : primeBits 8192 6864896 sieveRows flagsBase=bits838 := by decide +kernel
theorem tabs838 : tab838=bytePrefixes bits838 0 1024 := by decide +kernel
def leaf838 : CountRange 6864896 6873088 468044 468562 := by
  apply makeRange (bytes:=1024) (mask:=bits838) (tab:=tab838) _ tabs838 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6864896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw838
def bits839 : ℕ := eval% primeBits 8192 6873088 sieveRows flagsBase
def tab839 : ℕ := eval% bytePrefixes bits839 0 1024
theorem raw839 : primeBits 8192 6873088 sieveRows flagsBase=bits839 := by decide +kernel
theorem tabs839 : tab839=bytePrefixes bits839 0 1024 := by decide +kernel
def leaf839 : CountRange 6873088 6881280 468562 469089 := by
  apply makeRange (bytes:=1024) (mask:=bits839) (tab:=tab839) _ tabs839 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6873088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw839
def bits840 : ℕ := eval% primeBits 8192 6881280 sieveRows flagsBase
def tab840 : ℕ := eval% bytePrefixes bits840 0 1024
theorem raw840 : primeBits 8192 6881280 sieveRows flagsBase=bits840 := by decide +kernel
theorem tabs840 : tab840=bytePrefixes bits840 0 1024 := by decide +kernel
def leaf840 : CountRange 6881280 6889472 469089 469618 := by
  apply makeRange (bytes:=1024) (mask:=bits840) (tab:=tab840) _ tabs840 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6881280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw840
def bits841 : ℕ := eval% primeBits 8192 6889472 sieveRows flagsBase
def tab841 : ℕ := eval% bytePrefixes bits841 0 1024
theorem raw841 : primeBits 8192 6889472 sieveRows flagsBase=bits841 := by decide +kernel
theorem tabs841 : tab841=bytePrefixes bits841 0 1024 := by decide +kernel
def leaf841 : CountRange 6889472 6897664 469618 470142 := by
  apply makeRange (bytes:=1024) (mask:=bits841) (tab:=tab841) _ tabs841 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6889472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw841
def bits842 : ℕ := eval% primeBits 8192 6897664 sieveRows flagsBase
def tab842 : ℕ := eval% bytePrefixes bits842 0 1024
theorem raw842 : primeBits 8192 6897664 sieveRows flagsBase=bits842 := by decide +kernel
theorem tabs842 : tab842=bytePrefixes bits842 0 1024 := by decide +kernel
def leaf842 : CountRange 6897664 6905856 470142 470649 := by
  apply makeRange (bytes:=1024) (mask:=bits842) (tab:=tab842) _ tabs842 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6897664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw842
def bits843 : ℕ := eval% primeBits 8192 6905856 sieveRows flagsBase
def tab843 : ℕ := eval% bytePrefixes bits843 0 1024
theorem raw843 : primeBits 8192 6905856 sieveRows flagsBase=bits843 := by decide +kernel
theorem tabs843 : tab843=bytePrefixes bits843 0 1024 := by decide +kernel
def leaf843 : CountRange 6905856 6914048 470649 471172 := by
  apply makeRange (bytes:=1024) (mask:=bits843) (tab:=tab843) _ tabs843 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6905856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw843
def bits844 : ℕ := eval% primeBits 8192 6914048 sieveRows flagsBase
def tab844 : ℕ := eval% bytePrefixes bits844 0 1024
theorem raw844 : primeBits 8192 6914048 sieveRows flagsBase=bits844 := by decide +kernel
theorem tabs844 : tab844=bytePrefixes bits844 0 1024 := by decide +kernel
def leaf844 : CountRange 6914048 6922240 471172 471697 := by
  apply makeRange (bytes:=1024) (mask:=bits844) (tab:=tab844) _ tabs844 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6914048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw844
def bits845 : ℕ := eval% primeBits 8192 6922240 sieveRows flagsBase
def tab845 : ℕ := eval% bytePrefixes bits845 0 1024
theorem raw845 : primeBits 8192 6922240 sieveRows flagsBase=bits845 := by decide +kernel
theorem tabs845 : tab845=bytePrefixes bits845 0 1024 := by decide +kernel
def leaf845 : CountRange 6922240 6930432 471697 472203 := by
  apply makeRange (bytes:=1024) (mask:=bits845) (tab:=tab845) _ tabs845 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6922240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw845
def bits846 : ℕ := eval% primeBits 8192 6930432 sieveRows flagsBase
def tab846 : ℕ := eval% bytePrefixes bits846 0 1024
theorem raw846 : primeBits 8192 6930432 sieveRows flagsBase=bits846 := by decide +kernel
theorem tabs846 : tab846=bytePrefixes bits846 0 1024 := by decide +kernel
def leaf846 : CountRange 6930432 6938624 472203 472745 := by
  apply makeRange (bytes:=1024) (mask:=bits846) (tab:=tab846) _ tabs846 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6930432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw846
def bits847 : ℕ := eval% primeBits 8192 6938624 sieveRows flagsBase
def tab847 : ℕ := eval% bytePrefixes bits847 0 1024
theorem raw847 : primeBits 8192 6938624 sieveRows flagsBase=bits847 := by decide +kernel
theorem tabs847 : tab847=bytePrefixes bits847 0 1024 := by decide +kernel
def leaf847 : CountRange 6938624 6946816 472745 473247 := by
  apply makeRange (bytes:=1024) (mask:=bits847) (tab:=tab847) _ tabs847 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6938624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw847
def bits848 : ℕ := eval% primeBits 8192 6946816 sieveRows flagsBase
def tab848 : ℕ := eval% bytePrefixes bits848 0 1024
theorem raw848 : primeBits 8192 6946816 sieveRows flagsBase=bits848 := by decide +kernel
theorem tabs848 : tab848=bytePrefixes bits848 0 1024 := by decide +kernel
def leaf848 : CountRange 6946816 6955008 473247 473806 := by
  apply makeRange (bytes:=1024) (mask:=bits848) (tab:=tab848) _ tabs848 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6946816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw848
def bits849 : ℕ := eval% primeBits 8192 6955008 sieveRows flagsBase
def tab849 : ℕ := eval% bytePrefixes bits849 0 1024
theorem raw849 : primeBits 8192 6955008 sieveRows flagsBase=bits849 := by decide +kernel
theorem tabs849 : tab849=bytePrefixes bits849 0 1024 := by decide +kernel
def leaf849 : CountRange 6955008 6963200 473806 474316 := by
  apply makeRange (bytes:=1024) (mask:=bits849) (tab:=tab849) _ tabs849 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6955008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw849
def bits850 : ℕ := eval% primeBits 8192 6963200 sieveRows flagsBase
def tab850 : ℕ := eval% bytePrefixes bits850 0 1024
theorem raw850 : primeBits 8192 6963200 sieveRows flagsBase=bits850 := by decide +kernel
theorem tabs850 : tab850=bytePrefixes bits850 0 1024 := by decide +kernel
def leaf850 : CountRange 6963200 6971392 474316 474838 := by
  apply makeRange (bytes:=1024) (mask:=bits850) (tab:=tab850) _ tabs850 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6963200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw850
def bits851 : ℕ := eval% primeBits 8192 6971392 sieveRows flagsBase
def tab851 : ℕ := eval% bytePrefixes bits851 0 1024
theorem raw851 : primeBits 8192 6971392 sieveRows flagsBase=bits851 := by decide +kernel
theorem tabs851 : tab851=bytePrefixes bits851 0 1024 := by decide +kernel
def leaf851 : CountRange 6971392 6979584 474838 475356 := by
  apply makeRange (bytes:=1024) (mask:=bits851) (tab:=tab851) _ tabs851 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6971392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw851
def bits852 : ℕ := eval% primeBits 8192 6979584 sieveRows flagsBase
def tab852 : ℕ := eval% bytePrefixes bits852 0 1024
theorem raw852 : primeBits 8192 6979584 sieveRows flagsBase=bits852 := by decide +kernel
theorem tabs852 : tab852=bytePrefixes bits852 0 1024 := by decide +kernel
def leaf852 : CountRange 6979584 6987776 475356 475867 := by
  apply makeRange (bytes:=1024) (mask:=bits852) (tab:=tab852) _ tabs852 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6979584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw852
def bits853 : ℕ := eval% primeBits 8192 6987776 sieveRows flagsBase
def tab853 : ℕ := eval% bytePrefixes bits853 0 1024
theorem raw853 : primeBits 8192 6987776 sieveRows flagsBase=bits853 := by decide +kernel
theorem tabs853 : tab853=bytePrefixes bits853 0 1024 := by decide +kernel
def leaf853 : CountRange 6987776 6995968 475867 476388 := by
  apply makeRange (bytes:=1024) (mask:=bits853) (tab:=tab853) _ tabs853 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6987776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw853
def bits854 : ℕ := eval% primeBits 8192 6995968 sieveRows flagsBase
def tab854 : ℕ := eval% bytePrefixes bits854 0 1024
theorem raw854 : primeBits 8192 6995968 sieveRows flagsBase=bits854 := by decide +kernel
theorem tabs854 : tab854=bytePrefixes bits854 0 1024 := by decide +kernel
def leaf854 : CountRange 6995968 7004160 476388 476912 := by
  apply makeRange (bytes:=1024) (mask:=bits854) (tab:=tab854) _ tabs854 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6995968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw854
def bits855 : ℕ := eval% primeBits 8192 7004160 sieveRows flagsBase
def tab855 : ℕ := eval% bytePrefixes bits855 0 1024
theorem raw855 : primeBits 8192 7004160 sieveRows flagsBase=bits855 := by decide +kernel
theorem tabs855 : tab855=bytePrefixes bits855 0 1024 := by decide +kernel
def leaf855 : CountRange 7004160 7012352 476912 477415 := by
  apply makeRange (bytes:=1024) (mask:=bits855) (tab:=tab855) _ tabs855 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7004160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw855
def bits856 : ℕ := eval% primeBits 8192 7012352 sieveRows flagsBase
def tab856 : ℕ := eval% bytePrefixes bits856 0 1024
theorem raw856 : primeBits 8192 7012352 sieveRows flagsBase=bits856 := by decide +kernel
theorem tabs856 : tab856=bytePrefixes bits856 0 1024 := by decide +kernel
def leaf856 : CountRange 7012352 7020544 477415 477950 := by
  apply makeRange (bytes:=1024) (mask:=bits856) (tab:=tab856) _ tabs856 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7012352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw856
def bits857 : ℕ := eval% primeBits 8192 7020544 sieveRows flagsBase
def tab857 : ℕ := eval% bytePrefixes bits857 0 1024
theorem raw857 : primeBits 8192 7020544 sieveRows flagsBase=bits857 := by decide +kernel
theorem tabs857 : tab857=bytePrefixes bits857 0 1024 := by decide +kernel
def leaf857 : CountRange 7020544 7028736 477950 478480 := by
  apply makeRange (bytes:=1024) (mask:=bits857) (tab:=tab857) _ tabs857 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7020544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw857
def bits858 : ℕ := eval% primeBits 8192 7028736 sieveRows flagsBase
def tab858 : ℕ := eval% bytePrefixes bits858 0 1024
theorem raw858 : primeBits 8192 7028736 sieveRows flagsBase=bits858 := by decide +kernel
theorem tabs858 : tab858=bytePrefixes bits858 0 1024 := by decide +kernel
def leaf858 : CountRange 7028736 7036928 478480 479008 := by
  apply makeRange (bytes:=1024) (mask:=bits858) (tab:=tab858) _ tabs858 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7028736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw858
def bits859 : ℕ := eval% primeBits 8192 7036928 sieveRows flagsBase
def tab859 : ℕ := eval% bytePrefixes bits859 0 1024
theorem raw859 : primeBits 8192 7036928 sieveRows flagsBase=bits859 := by decide +kernel
theorem tabs859 : tab859=bytePrefixes bits859 0 1024 := by decide +kernel
def leaf859 : CountRange 7036928 7045120 479008 479543 := by
  apply makeRange (bytes:=1024) (mask:=bits859) (tab:=tab859) _ tabs859 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7036928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw859
def bits860 : ℕ := eval% primeBits 8192 7045120 sieveRows flagsBase
def tab860 : ℕ := eval% bytePrefixes bits860 0 1024
theorem raw860 : primeBits 8192 7045120 sieveRows flagsBase=bits860 := by decide +kernel
theorem tabs860 : tab860=bytePrefixes bits860 0 1024 := by decide +kernel
def leaf860 : CountRange 7045120 7053312 479543 480069 := by
  apply makeRange (bytes:=1024) (mask:=bits860) (tab:=tab860) _ tabs860 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7045120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw860
def bits861 : ℕ := eval% primeBits 8192 7053312 sieveRows flagsBase
def tab861 : ℕ := eval% bytePrefixes bits861 0 1024
theorem raw861 : primeBits 8192 7053312 sieveRows flagsBase=bits861 := by decide +kernel
theorem tabs861 : tab861=bytePrefixes bits861 0 1024 := by decide +kernel
def leaf861 : CountRange 7053312 7061504 480069 480585 := by
  apply makeRange (bytes:=1024) (mask:=bits861) (tab:=tab861) _ tabs861 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7053312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw861
def bits862 : ℕ := eval% primeBits 8192 7061504 sieveRows flagsBase
def tab862 : ℕ := eval% bytePrefixes bits862 0 1024
theorem raw862 : primeBits 8192 7061504 sieveRows flagsBase=bits862 := by decide +kernel
theorem tabs862 : tab862=bytePrefixes bits862 0 1024 := by decide +kernel
def leaf862 : CountRange 7061504 7069696 480585 481072 := by
  apply makeRange (bytes:=1024) (mask:=bits862) (tab:=tab862) _ tabs862 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7061504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw862
def bits863 : ℕ := eval% primeBits 8192 7069696 sieveRows flagsBase
def tab863 : ℕ := eval% bytePrefixes bits863 0 1024
theorem raw863 : primeBits 8192 7069696 sieveRows flagsBase=bits863 := by decide +kernel
theorem tabs863 : tab863=bytePrefixes bits863 0 1024 := by decide +kernel
def leaf863 : CountRange 7069696 7077888 481072 481615 := by
  apply makeRange (bytes:=1024) (mask:=bits863) (tab:=tab863) _ tabs863 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=7069696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw863
def group26 : CountRange 6815744 7077888 464881 481615 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf832 leaf833) (joinRange leaf834 leaf835)) (joinRange (joinRange leaf836 leaf837) (joinRange leaf838 leaf839))) (joinRange (joinRange (joinRange leaf840 leaf841) (joinRange leaf842 leaf843)) (joinRange (joinRange leaf844 leaf845) (joinRange leaf846 leaf847)))) (joinRange (joinRange (joinRange (joinRange leaf848 leaf849) (joinRange leaf850 leaf851)) (joinRange (joinRange leaf852 leaf853) (joinRange leaf854 leaf855))) (joinRange (joinRange (joinRange leaf856 leaf857) (joinRange leaf858 leaf859)) (joinRange (joinRange leaf860 leaf861) (joinRange leaf862 leaf863)))))
end FiroozCount.R11
