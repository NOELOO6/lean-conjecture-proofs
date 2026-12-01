import Flat10Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def b256 : ℕ := eval% primeBits 8192 2097152 sieveRows smallFlags
theorem mask256 : primeBits 8192 2097152 sieveRows smallFlags = b256 := by decide +kernel
def t256 : ℕ := eval% bytePrefixes b256 0 1024
theorem tab256 : t256=bytePrefixes b256 0 1024 := by decide +kernel
def b257 : ℕ := eval% primeBits 8192 2105344 sieveRows smallFlags
theorem mask257 : primeBits 8192 2105344 sieveRows smallFlags = b257 := by decide +kernel
def t257 : ℕ := eval% bytePrefixes b257 0 1024
theorem tab257 : t257=bytePrefixes b257 0 1024 := by decide +kernel
def b258 : ℕ := eval% primeBits 8192 2113536 sieveRows smallFlags
theorem mask258 : primeBits 8192 2113536 sieveRows smallFlags = b258 := by decide +kernel
def t258 : ℕ := eval% bytePrefixes b258 0 1024
theorem tab258 : t258=bytePrefixes b258 0 1024 := by decide +kernel
def b259 : ℕ := eval% primeBits 8192 2121728 sieveRows smallFlags
theorem mask259 : primeBits 8192 2121728 sieveRows smallFlags = b259 := by decide +kernel
def t259 : ℕ := eval% bytePrefixes b259 0 1024
theorem tab259 : t259=bytePrefixes b259 0 1024 := by decide +kernel
def b260 : ℕ := eval% primeBits 8192 2129920 sieveRows smallFlags
theorem mask260 : primeBits 8192 2129920 sieveRows smallFlags = b260 := by decide +kernel
def t260 : ℕ := eval% bytePrefixes b260 0 1024
theorem tab260 : t260=bytePrefixes b260 0 1024 := by decide +kernel
def b261 : ℕ := eval% primeBits 8192 2138112 sieveRows smallFlags
theorem mask261 : primeBits 8192 2138112 sieveRows smallFlags = b261 := by decide +kernel
def t261 : ℕ := eval% bytePrefixes b261 0 1024
theorem tab261 : t261=bytePrefixes b261 0 1024 := by decide +kernel
def b262 : ℕ := eval% primeBits 8192 2146304 sieveRows smallFlags
theorem mask262 : primeBits 8192 2146304 sieveRows smallFlags = b262 := by decide +kernel
def t262 : ℕ := eval% bytePrefixes b262 0 1024
theorem tab262 : t262=bytePrefixes b262 0 1024 := by decide +kernel
def b263 : ℕ := eval% primeBits 8192 2154496 sieveRows smallFlags
theorem mask263 : primeBits 8192 2154496 sieveRows smallFlags = b263 := by decide +kernel
def t263 : ℕ := eval% bytePrefixes b263 0 1024
theorem tab263 : t263=bytePrefixes b263 0 1024 := by decide +kernel
def b264 : ℕ := eval% primeBits 8192 2162688 sieveRows smallFlags
theorem mask264 : primeBits 8192 2162688 sieveRows smallFlags = b264 := by decide +kernel
def t264 : ℕ := eval% bytePrefixes b264 0 1024
theorem tab264 : t264=bytePrefixes b264 0 1024 := by decide +kernel
def b265 : ℕ := eval% primeBits 8192 2170880 sieveRows smallFlags
theorem mask265 : primeBits 8192 2170880 sieveRows smallFlags = b265 := by decide +kernel
def t265 : ℕ := eval% bytePrefixes b265 0 1024
theorem tab265 : t265=bytePrefixes b265 0 1024 := by decide +kernel
def b266 : ℕ := eval% primeBits 8192 2179072 sieveRows smallFlags
theorem mask266 : primeBits 8192 2179072 sieveRows smallFlags = b266 := by decide +kernel
def t266 : ℕ := eval% bytePrefixes b266 0 1024
theorem tab266 : t266=bytePrefixes b266 0 1024 := by decide +kernel
def b267 : ℕ := eval% primeBits 8192 2187264 sieveRows smallFlags
theorem mask267 : primeBits 8192 2187264 sieveRows smallFlags = b267 := by decide +kernel
def t267 : ℕ := eval% bytePrefixes b267 0 1024
theorem tab267 : t267=bytePrefixes b267 0 1024 := by decide +kernel
def b268 : ℕ := eval% primeBits 8192 2195456 sieveRows smallFlags
theorem mask268 : primeBits 8192 2195456 sieveRows smallFlags = b268 := by decide +kernel
def t268 : ℕ := eval% bytePrefixes b268 0 1024
theorem tab268 : t268=bytePrefixes b268 0 1024 := by decide +kernel
def b269 : ℕ := eval% primeBits 8192 2203648 sieveRows smallFlags
theorem mask269 : primeBits 8192 2203648 sieveRows smallFlags = b269 := by decide +kernel
def t269 : ℕ := eval% bytePrefixes b269 0 1024
theorem tab269 : t269=bytePrefixes b269 0 1024 := by decide +kernel
def b270 : ℕ := eval% primeBits 8192 2211840 sieveRows smallFlags
theorem mask270 : primeBits 8192 2211840 sieveRows smallFlags = b270 := by decide +kernel
def t270 : ℕ := eval% bytePrefixes b270 0 1024
theorem tab270 : t270=bytePrefixes b270 0 1024 := by decide +kernel
def b271 : ℕ := eval% primeBits 8192 2220032 sieveRows smallFlags
theorem mask271 : primeBits 8192 2220032 sieveRows smallFlags = b271 := by decide +kernel
def t271 : ℕ := eval% bytePrefixes b271 0 1024
theorem tab271 : t271=bytePrefixes b271 0 1024 := by decide +kernel
end FiroozCount.Flat10
