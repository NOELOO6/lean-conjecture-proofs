import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1312 : ℕ := eval% primeBits 8192 10747904 sieveRows flagsBase
def tab1312 : ℕ := eval% bytePrefixes bits1312 0 1024
theorem raw1312 : primeBits 8192 10747904 sieveRows flagsBase=bits1312 := by decide +kernel
theorem tabs1312 : tab1312=bytePrefixes bits1312 0 1024 := by decide +kernel
def leaf1312 : CountRange 10747904 10756096 710976 711483 := by
  apply makeRange (bytes:=1024) (mask:=bits1312) (tab:=tab1312) _ tabs1312 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10747904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1312
def bits1313 : ℕ := eval% primeBits 8192 10756096 sieveRows flagsBase
def tab1313 : ℕ := eval% bytePrefixes bits1313 0 1024
theorem raw1313 : primeBits 8192 10756096 sieveRows flagsBase=bits1313 := by decide +kernel
theorem tabs1313 : tab1313=bytePrefixes bits1313 0 1024 := by decide +kernel
def leaf1313 : CountRange 10756096 10764288 711483 711975 := by
  apply makeRange (bytes:=1024) (mask:=bits1313) (tab:=tab1313) _ tabs1313 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10756096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1313
def bits1314 : ℕ := eval% primeBits 8192 10764288 sieveRows flagsBase
def tab1314 : ℕ := eval% bytePrefixes bits1314 0 1024
theorem raw1314 : primeBits 8192 10764288 sieveRows flagsBase=bits1314 := by decide +kernel
theorem tabs1314 : tab1314=bytePrefixes bits1314 0 1024 := by decide +kernel
def leaf1314 : CountRange 10764288 10772480 711975 712458 := by
  apply makeRange (bytes:=1024) (mask:=bits1314) (tab:=tab1314) _ tabs1314 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10764288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1314
def bits1315 : ℕ := eval% primeBits 8192 10772480 sieveRows flagsBase
def tab1315 : ℕ := eval% bytePrefixes bits1315 0 1024
theorem raw1315 : primeBits 8192 10772480 sieveRows flagsBase=bits1315 := by decide +kernel
theorem tabs1315 : tab1315=bytePrefixes bits1315 0 1024 := by decide +kernel
def leaf1315 : CountRange 10772480 10780672 712458 712974 := by
  apply makeRange (bytes:=1024) (mask:=bits1315) (tab:=tab1315) _ tabs1315 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10772480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1315
def bits1316 : ℕ := eval% primeBits 8192 10780672 sieveRows flagsBase
def tab1316 : ℕ := eval% bytePrefixes bits1316 0 1024
theorem raw1316 : primeBits 8192 10780672 sieveRows flagsBase=bits1316 := by decide +kernel
theorem tabs1316 : tab1316=bytePrefixes bits1316 0 1024 := by decide +kernel
def leaf1316 : CountRange 10780672 10788864 712974 713464 := by
  apply makeRange (bytes:=1024) (mask:=bits1316) (tab:=tab1316) _ tabs1316 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10780672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1316
def bits1317 : ℕ := eval% primeBits 8192 10788864 sieveRows flagsBase
def tab1317 : ℕ := eval% bytePrefixes bits1317 0 1024
theorem raw1317 : primeBits 8192 10788864 sieveRows flagsBase=bits1317 := by decide +kernel
theorem tabs1317 : tab1317=bytePrefixes bits1317 0 1024 := by decide +kernel
def leaf1317 : CountRange 10788864 10797056 713464 713971 := by
  apply makeRange (bytes:=1024) (mask:=bits1317) (tab:=tab1317) _ tabs1317 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10788864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1317
def bits1318 : ℕ := eval% primeBits 8192 10797056 sieveRows flagsBase
def tab1318 : ℕ := eval% bytePrefixes bits1318 0 1024
theorem raw1318 : primeBits 8192 10797056 sieveRows flagsBase=bits1318 := by decide +kernel
theorem tabs1318 : tab1318=bytePrefixes bits1318 0 1024 := by decide +kernel
def leaf1318 : CountRange 10797056 10805248 713971 714477 := by
  apply makeRange (bytes:=1024) (mask:=bits1318) (tab:=tab1318) _ tabs1318 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10797056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1318
def bits1319 : ℕ := eval% primeBits 8192 10805248 sieveRows flagsBase
def tab1319 : ℕ := eval% bytePrefixes bits1319 0 1024
theorem raw1319 : primeBits 8192 10805248 sieveRows flagsBase=bits1319 := by decide +kernel
theorem tabs1319 : tab1319=bytePrefixes bits1319 0 1024 := by decide +kernel
def leaf1319 : CountRange 10805248 10813440 714477 714998 := by
  apply makeRange (bytes:=1024) (mask:=bits1319) (tab:=tab1319) _ tabs1319 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10805248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1319
def bits1320 : ℕ := eval% primeBits 8192 10813440 sieveRows flagsBase
def tab1320 : ℕ := eval% bytePrefixes bits1320 0 1024
theorem raw1320 : primeBits 8192 10813440 sieveRows flagsBase=bits1320 := by decide +kernel
theorem tabs1320 : tab1320=bytePrefixes bits1320 0 1024 := by decide +kernel
def leaf1320 : CountRange 10813440 10821632 714998 715486 := by
  apply makeRange (bytes:=1024) (mask:=bits1320) (tab:=tab1320) _ tabs1320 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10813440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1320
def bits1321 : ℕ := eval% primeBits 8192 10821632 sieveRows flagsBase
def tab1321 : ℕ := eval% bytePrefixes bits1321 0 1024
theorem raw1321 : primeBits 8192 10821632 sieveRows flagsBase=bits1321 := by decide +kernel
theorem tabs1321 : tab1321=bytePrefixes bits1321 0 1024 := by decide +kernel
def leaf1321 : CountRange 10821632 10829824 715486 715981 := by
  apply makeRange (bytes:=1024) (mask:=bits1321) (tab:=tab1321) _ tabs1321 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10821632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1321
def bits1322 : ℕ := eval% primeBits 8192 10829824 sieveRows flagsBase
def tab1322 : ℕ := eval% bytePrefixes bits1322 0 1024
theorem raw1322 : primeBits 8192 10829824 sieveRows flagsBase=bits1322 := by decide +kernel
theorem tabs1322 : tab1322=bytePrefixes bits1322 0 1024 := by decide +kernel
def leaf1322 : CountRange 10829824 10838016 715981 716491 := by
  apply makeRange (bytes:=1024) (mask:=bits1322) (tab:=tab1322) _ tabs1322 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10829824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1322
def bits1323 : ℕ := eval% primeBits 8192 10838016 sieveRows flagsBase
def tab1323 : ℕ := eval% bytePrefixes bits1323 0 1024
theorem raw1323 : primeBits 8192 10838016 sieveRows flagsBase=bits1323 := by decide +kernel
theorem tabs1323 : tab1323=bytePrefixes bits1323 0 1024 := by decide +kernel
def leaf1323 : CountRange 10838016 10846208 716491 717019 := by
  apply makeRange (bytes:=1024) (mask:=bits1323) (tab:=tab1323) _ tabs1323 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10838016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1323
def bits1324 : ℕ := eval% primeBits 8192 10846208 sieveRows flagsBase
def tab1324 : ℕ := eval% bytePrefixes bits1324 0 1024
theorem raw1324 : primeBits 8192 10846208 sieveRows flagsBase=bits1324 := by decide +kernel
theorem tabs1324 : tab1324=bytePrefixes bits1324 0 1024 := by decide +kernel
def leaf1324 : CountRange 10846208 10854400 717019 717526 := by
  apply makeRange (bytes:=1024) (mask:=bits1324) (tab:=tab1324) _ tabs1324 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10846208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1324
def bits1325 : ℕ := eval% primeBits 8192 10854400 sieveRows flagsBase
def tab1325 : ℕ := eval% bytePrefixes bits1325 0 1024
theorem raw1325 : primeBits 8192 10854400 sieveRows flagsBase=bits1325 := by decide +kernel
theorem tabs1325 : tab1325=bytePrefixes bits1325 0 1024 := by decide +kernel
def leaf1325 : CountRange 10854400 10862592 717526 718038 := by
  apply makeRange (bytes:=1024) (mask:=bits1325) (tab:=tab1325) _ tabs1325 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10854400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1325
def bits1326 : ℕ := eval% primeBits 8192 10862592 sieveRows flagsBase
def tab1326 : ℕ := eval% bytePrefixes bits1326 0 1024
theorem raw1326 : primeBits 8192 10862592 sieveRows flagsBase=bits1326 := by decide +kernel
theorem tabs1326 : tab1326=bytePrefixes bits1326 0 1024 := by decide +kernel
def leaf1326 : CountRange 10862592 10870784 718038 718555 := by
  apply makeRange (bytes:=1024) (mask:=bits1326) (tab:=tab1326) _ tabs1326 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10862592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1326
def bits1327 : ℕ := eval% primeBits 8192 10870784 sieveRows flagsBase
def tab1327 : ℕ := eval% bytePrefixes bits1327 0 1024
theorem raw1327 : primeBits 8192 10870784 sieveRows flagsBase=bits1327 := by decide +kernel
theorem tabs1327 : tab1327=bytePrefixes bits1327 0 1024 := by decide +kernel
def leaf1327 : CountRange 10870784 10878976 718555 719035 := by
  apply makeRange (bytes:=1024) (mask:=bits1327) (tab:=tab1327) _ tabs1327 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10870784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1327
def bits1328 : ℕ := eval% primeBits 8192 10878976 sieveRows flagsBase
def tab1328 : ℕ := eval% bytePrefixes bits1328 0 1024
theorem raw1328 : primeBits 8192 10878976 sieveRows flagsBase=bits1328 := by decide +kernel
theorem tabs1328 : tab1328=bytePrefixes bits1328 0 1024 := by decide +kernel
def leaf1328 : CountRange 10878976 10887168 719035 719528 := by
  apply makeRange (bytes:=1024) (mask:=bits1328) (tab:=tab1328) _ tabs1328 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10878976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1328
def bits1329 : ℕ := eval% primeBits 8192 10887168 sieveRows flagsBase
def tab1329 : ℕ := eval% bytePrefixes bits1329 0 1024
theorem raw1329 : primeBits 8192 10887168 sieveRows flagsBase=bits1329 := by decide +kernel
theorem tabs1329 : tab1329=bytePrefixes bits1329 0 1024 := by decide +kernel
def leaf1329 : CountRange 10887168 10895360 719528 720039 := by
  apply makeRange (bytes:=1024) (mask:=bits1329) (tab:=tab1329) _ tabs1329 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10887168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1329
def bits1330 : ℕ := eval% primeBits 8192 10895360 sieveRows flagsBase
def tab1330 : ℕ := eval% bytePrefixes bits1330 0 1024
theorem raw1330 : primeBits 8192 10895360 sieveRows flagsBase=bits1330 := by decide +kernel
theorem tabs1330 : tab1330=bytePrefixes bits1330 0 1024 := by decide +kernel
def leaf1330 : CountRange 10895360 10903552 720039 720566 := by
  apply makeRange (bytes:=1024) (mask:=bits1330) (tab:=tab1330) _ tabs1330 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10895360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1330
def bits1331 : ℕ := eval% primeBits 8192 10903552 sieveRows flagsBase
def tab1331 : ℕ := eval% bytePrefixes bits1331 0 1024
theorem raw1331 : primeBits 8192 10903552 sieveRows flagsBase=bits1331 := by decide +kernel
theorem tabs1331 : tab1331=bytePrefixes bits1331 0 1024 := by decide +kernel
def leaf1331 : CountRange 10903552 10911744 720566 721070 := by
  apply makeRange (bytes:=1024) (mask:=bits1331) (tab:=tab1331) _ tabs1331 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10903552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1331
def bits1332 : ℕ := eval% primeBits 8192 10911744 sieveRows flagsBase
def tab1332 : ℕ := eval% bytePrefixes bits1332 0 1024
theorem raw1332 : primeBits 8192 10911744 sieveRows flagsBase=bits1332 := by decide +kernel
theorem tabs1332 : tab1332=bytePrefixes bits1332 0 1024 := by decide +kernel
def leaf1332 : CountRange 10911744 10919936 721070 721559 := by
  apply makeRange (bytes:=1024) (mask:=bits1332) (tab:=tab1332) _ tabs1332 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10911744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1332
def bits1333 : ℕ := eval% primeBits 8192 10919936 sieveRows flagsBase
def tab1333 : ℕ := eval% bytePrefixes bits1333 0 1024
theorem raw1333 : primeBits 8192 10919936 sieveRows flagsBase=bits1333 := by decide +kernel
theorem tabs1333 : tab1333=bytePrefixes bits1333 0 1024 := by decide +kernel
def leaf1333 : CountRange 10919936 10928128 721559 722087 := by
  apply makeRange (bytes:=1024) (mask:=bits1333) (tab:=tab1333) _ tabs1333 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10919936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1333
def bits1334 : ℕ := eval% primeBits 8192 10928128 sieveRows flagsBase
def tab1334 : ℕ := eval% bytePrefixes bits1334 0 1024
theorem raw1334 : primeBits 8192 10928128 sieveRows flagsBase=bits1334 := by decide +kernel
theorem tabs1334 : tab1334=bytePrefixes bits1334 0 1024 := by decide +kernel
def leaf1334 : CountRange 10928128 10936320 722087 722581 := by
  apply makeRange (bytes:=1024) (mask:=bits1334) (tab:=tab1334) _ tabs1334 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10928128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1334
def bits1335 : ℕ := eval% primeBits 8192 10936320 sieveRows flagsBase
def tab1335 : ℕ := eval% bytePrefixes bits1335 0 1024
theorem raw1335 : primeBits 8192 10936320 sieveRows flagsBase=bits1335 := by decide +kernel
theorem tabs1335 : tab1335=bytePrefixes bits1335 0 1024 := by decide +kernel
def leaf1335 : CountRange 10936320 10944512 722581 723104 := by
  apply makeRange (bytes:=1024) (mask:=bits1335) (tab:=tab1335) _ tabs1335 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10936320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1335
def bits1336 : ℕ := eval% primeBits 8192 10944512 sieveRows flagsBase
def tab1336 : ℕ := eval% bytePrefixes bits1336 0 1024
theorem raw1336 : primeBits 8192 10944512 sieveRows flagsBase=bits1336 := by decide +kernel
theorem tabs1336 : tab1336=bytePrefixes bits1336 0 1024 := by decide +kernel
def leaf1336 : CountRange 10944512 10952704 723104 723609 := by
  apply makeRange (bytes:=1024) (mask:=bits1336) (tab:=tab1336) _ tabs1336 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10944512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1336
def bits1337 : ℕ := eval% primeBits 8192 10952704 sieveRows flagsBase
def tab1337 : ℕ := eval% bytePrefixes bits1337 0 1024
theorem raw1337 : primeBits 8192 10952704 sieveRows flagsBase=bits1337 := by decide +kernel
theorem tabs1337 : tab1337=bytePrefixes bits1337 0 1024 := by decide +kernel
def leaf1337 : CountRange 10952704 10960896 723609 724117 := by
  apply makeRange (bytes:=1024) (mask:=bits1337) (tab:=tab1337) _ tabs1337 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10952704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1337
def bits1338 : ℕ := eval% primeBits 8192 10960896 sieveRows flagsBase
def tab1338 : ℕ := eval% bytePrefixes bits1338 0 1024
theorem raw1338 : primeBits 8192 10960896 sieveRows flagsBase=bits1338 := by decide +kernel
theorem tabs1338 : tab1338=bytePrefixes bits1338 0 1024 := by decide +kernel
def leaf1338 : CountRange 10960896 10969088 724117 724631 := by
  apply makeRange (bytes:=1024) (mask:=bits1338) (tab:=tab1338) _ tabs1338 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10960896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1338
def bits1339 : ℕ := eval% primeBits 8192 10969088 sieveRows flagsBase
def tab1339 : ℕ := eval% bytePrefixes bits1339 0 1024
theorem raw1339 : primeBits 8192 10969088 sieveRows flagsBase=bits1339 := by decide +kernel
theorem tabs1339 : tab1339=bytePrefixes bits1339 0 1024 := by decide +kernel
def leaf1339 : CountRange 10969088 10977280 724631 725124 := by
  apply makeRange (bytes:=1024) (mask:=bits1339) (tab:=tab1339) _ tabs1339 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10969088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1339
def bits1340 : ℕ := eval% primeBits 8192 10977280 sieveRows flagsBase
def tab1340 : ℕ := eval% bytePrefixes bits1340 0 1024
theorem raw1340 : primeBits 8192 10977280 sieveRows flagsBase=bits1340 := by decide +kernel
theorem tabs1340 : tab1340=bytePrefixes bits1340 0 1024 := by decide +kernel
def leaf1340 : CountRange 10977280 10985472 725124 725638 := by
  apply makeRange (bytes:=1024) (mask:=bits1340) (tab:=tab1340) _ tabs1340 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10977280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1340
def bits1341 : ℕ := eval% primeBits 8192 10985472 sieveRows flagsBase
def tab1341 : ℕ := eval% bytePrefixes bits1341 0 1024
theorem raw1341 : primeBits 8192 10985472 sieveRows flagsBase=bits1341 := by decide +kernel
theorem tabs1341 : tab1341=bytePrefixes bits1341 0 1024 := by decide +kernel
def leaf1341 : CountRange 10985472 10993664 725638 726127 := by
  apply makeRange (bytes:=1024) (mask:=bits1341) (tab:=tab1341) _ tabs1341 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10985472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1341
def bits1342 : ℕ := eval% primeBits 8192 10993664 sieveRows flagsBase
def tab1342 : ℕ := eval% bytePrefixes bits1342 0 1024
theorem raw1342 : primeBits 8192 10993664 sieveRows flagsBase=bits1342 := by decide +kernel
theorem tabs1342 : tab1342=bytePrefixes bits1342 0 1024 := by decide +kernel
def leaf1342 : CountRange 10993664 11001856 726127 726642 := by
  apply makeRange (bytes:=1024) (mask:=bits1342) (tab:=tab1342) _ tabs1342 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10993664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1342
def bits1343 : ℕ := eval% primeBits 8192 11001856 sieveRows flagsBase
def tab1343 : ℕ := eval% bytePrefixes bits1343 0 1024
theorem raw1343 : primeBits 8192 11001856 sieveRows flagsBase=bits1343 := by decide +kernel
theorem tabs1343 : tab1343=bytePrefixes bits1343 0 1024 := by decide +kernel
def leaf1343 : CountRange 11001856 11010048 726642 727128 := by
  apply makeRange (bytes:=1024) (mask:=bits1343) (tab:=tab1343) _ tabs1343 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11001856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1343
def group41 : CountRange 10747904 11010048 710976 727128 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1312 leaf1313) (joinRange leaf1314 leaf1315)) (joinRange (joinRange leaf1316 leaf1317) (joinRange leaf1318 leaf1319))) (joinRange (joinRange (joinRange leaf1320 leaf1321) (joinRange leaf1322 leaf1323)) (joinRange (joinRange leaf1324 leaf1325) (joinRange leaf1326 leaf1327)))) (joinRange (joinRange (joinRange (joinRange leaf1328 leaf1329) (joinRange leaf1330 leaf1331)) (joinRange (joinRange leaf1332 leaf1333) (joinRange leaf1334 leaf1335))) (joinRange (joinRange (joinRange leaf1336 leaf1337) (joinRange leaf1338 leaf1339)) (joinRange (joinRange leaf1340 leaf1341) (joinRange leaf1342 leaf1343)))))
end FiroozCount.R11
