import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt176128 : ∀ i, 176128 ≤ i → i < 176192 → goodGap i=true := batchCheck_ok _ 176128 64 (by decide +kernel)
theorem PredecessorsAt176192 : ∀ i, 176192 ≤ i → i < 176256 → goodGap i=true := batchCheck_ok _ 176192 64 (by decide +kernel)
theorem PredecessorsAt176256 : ∀ i, 176256 ≤ i → i < 176320 → goodGap i=true := batchCheck_ok _ 176256 64 (by decide +kernel)
theorem PredecessorsAt176320 : ∀ i, 176320 ≤ i → i < 176384 → goodGap i=true := batchCheck_ok _ 176320 64 (by decide +kernel)
theorem PredecessorsAt176384 : ∀ i, 176384 ≤ i → i < 176448 → goodGap i=true := batchCheck_ok _ 176384 64 (by decide +kernel)
theorem PredecessorsAt176448 : ∀ i, 176448 ≤ i → i < 176512 → goodGap i=true := batchCheck_ok _ 176448 64 (by decide +kernel)
theorem PredecessorsAt176512 : ∀ i, 176512 ≤ i → i < 176576 → goodGap i=true := batchCheck_ok _ 176512 64 (by decide +kernel)
theorem PredecessorsAt176576 : ∀ i, 176576 ≤ i → i < 176640 → goodGap i=true := batchCheck_ok _ 176576 64 (by decide +kernel)
theorem PredecessorsAt176640 : ∀ i, 176640 ≤ i → i < 176704 → goodGap i=true := batchCheck_ok _ 176640 64 (by decide +kernel)
theorem PredecessorsAt176704 : ∀ i, 176704 ≤ i → i < 176768 → goodGap i=true := batchCheck_ok _ 176704 64 (by decide +kernel)
theorem PredecessorsAt176768 : ∀ i, 176768 ≤ i → i < 176832 → goodGap i=true := batchCheck_ok _ 176768 64 (by decide +kernel)
theorem PredecessorsAt176832 : ∀ i, 176832 ≤ i → i < 176896 → goodGap i=true := batchCheck_ok _ 176832 64 (by decide +kernel)
theorem PredecessorsAt176896 : ∀ i, 176896 ≤ i → i < 176960 → goodGap i=true := batchCheck_ok _ 176896 64 (by decide +kernel)
theorem PredecessorsAt176960 : ∀ i, 176960 ≤ i → i < 177024 → goodGap i=true := batchCheck_ok _ 176960 64 (by decide +kernel)
theorem PredecessorsAt177024 : ∀ i, 177024 ≤ i → i < 177088 → goodGap i=true := batchCheck_ok _ 177024 64 (by decide +kernel)
theorem PredecessorsAt177088 : ∀ i, 177088 ≤ i → i < 177152 → goodGap i=true := batchCheck_ok _ 177088 64 (by decide +kernel)
theorem PredecessorsAt177152 : ∀ i, 177152 ≤ i → i < 177216 → goodGap i=true := batchCheck_ok _ 177152 64 (by decide +kernel)
theorem PredecessorsAt177216 : ∀ i, 177216 ≤ i → i < 177280 → goodGap i=true := batchCheck_ok _ 177216 64 (by decide +kernel)
theorem PredecessorsAt177280 : ∀ i, 177280 ≤ i → i < 177344 → goodGap i=true := batchCheck_ok _ 177280 64 (by decide +kernel)
theorem PredecessorsAt177344 : ∀ i, 177344 ≤ i → i < 177408 → goodGap i=true := batchCheck_ok _ 177344 64 (by decide +kernel)
theorem PredecessorsAt177408 : ∀ i, 177408 ≤ i → i < 177472 → goodGap i=true := batchCheck_ok _ 177408 64 (by decide +kernel)
theorem PredecessorsAt177472 : ∀ i, 177472 ≤ i → i < 177536 → goodGap i=true := batchCheck_ok _ 177472 64 (by decide +kernel)
theorem PredecessorsAt177536 : ∀ i, 177536 ≤ i → i < 177600 → goodGap i=true := batchCheck_ok _ 177536 64 (by decide +kernel)
theorem PredecessorsAt177600 : ∀ i, 177600 ≤ i → i < 177664 → goodGap i=true := batchCheck_ok _ 177600 64 (by decide +kernel)
theorem PredecessorsAt177664 : ∀ i, 177664 ≤ i → i < 177728 → goodGap i=true := batchCheck_ok _ 177664 64 (by decide +kernel)
theorem PredecessorsAt177728 : ∀ i, 177728 ≤ i → i < 177792 → goodGap i=true := batchCheck_ok _ 177728 64 (by decide +kernel)
theorem PredecessorsAt177792 : ∀ i, 177792 ≤ i → i < 177856 → goodGap i=true := batchCheck_ok _ 177792 64 (by decide +kernel)
theorem PredecessorsAt177856 : ∀ i, 177856 ≤ i → i < 177920 → goodGap i=true := batchCheck_ok _ 177856 64 (by decide +kernel)
theorem PredecessorsAt177920 : ∀ i, 177920 ≤ i → i < 177984 → goodGap i=true := batchCheck_ok _ 177920 64 (by decide +kernel)
theorem PredecessorsAt177984 : ∀ i, 177984 ≤ i → i < 178048 → goodGap i=true := batchCheck_ok _ 177984 64 (by decide +kernel)
theorem PredecessorsAt178048 : ∀ i, 178048 ≤ i → i < 178112 → goodGap i=true := batchCheck_ok _ 178048 64 (by decide +kernel)
theorem PredecessorsAt178112 : ∀ i, 178112 ≤ i → i < 178176 → goodGap i=true := batchCheck_ok _ 178112 64 (by decide +kernel)
theorem PredecessorsAt176128To176256 : ∀ i, 176128 ≤ i → i < 176256 → goodGap i=true := check_join PredecessorsAt176128 PredecessorsAt176192
theorem PredecessorsAt176256To176384 : ∀ i, 176256 ≤ i → i < 176384 → goodGap i=true := check_join PredecessorsAt176256 PredecessorsAt176320
theorem PredecessorsAt176128To176384 : ∀ i, 176128 ≤ i → i < 176384 → goodGap i=true := check_join PredecessorsAt176128To176256 PredecessorsAt176256To176384
theorem PredecessorsAt176384To176512 : ∀ i, 176384 ≤ i → i < 176512 → goodGap i=true := check_join PredecessorsAt176384 PredecessorsAt176448
theorem PredecessorsAt176512To176640 : ∀ i, 176512 ≤ i → i < 176640 → goodGap i=true := check_join PredecessorsAt176512 PredecessorsAt176576
theorem PredecessorsAt176384To176640 : ∀ i, 176384 ≤ i → i < 176640 → goodGap i=true := check_join PredecessorsAt176384To176512 PredecessorsAt176512To176640
theorem PredecessorsAt176128To176640 : ∀ i, 176128 ≤ i → i < 176640 → goodGap i=true := check_join PredecessorsAt176128To176384 PredecessorsAt176384To176640
theorem PredecessorsAt176640To176768 : ∀ i, 176640 ≤ i → i < 176768 → goodGap i=true := check_join PredecessorsAt176640 PredecessorsAt176704
theorem PredecessorsAt176768To176896 : ∀ i, 176768 ≤ i → i < 176896 → goodGap i=true := check_join PredecessorsAt176768 PredecessorsAt176832
theorem PredecessorsAt176640To176896 : ∀ i, 176640 ≤ i → i < 176896 → goodGap i=true := check_join PredecessorsAt176640To176768 PredecessorsAt176768To176896
theorem PredecessorsAt176896To177024 : ∀ i, 176896 ≤ i → i < 177024 → goodGap i=true := check_join PredecessorsAt176896 PredecessorsAt176960
theorem PredecessorsAt177024To177152 : ∀ i, 177024 ≤ i → i < 177152 → goodGap i=true := check_join PredecessorsAt177024 PredecessorsAt177088
theorem PredecessorsAt176896To177152 : ∀ i, 176896 ≤ i → i < 177152 → goodGap i=true := check_join PredecessorsAt176896To177024 PredecessorsAt177024To177152
theorem PredecessorsAt176640To177152 : ∀ i, 176640 ≤ i → i < 177152 → goodGap i=true := check_join PredecessorsAt176640To176896 PredecessorsAt176896To177152
theorem PredecessorsAt176128To177152 : ∀ i, 176128 ≤ i → i < 177152 → goodGap i=true := check_join PredecessorsAt176128To176640 PredecessorsAt176640To177152
theorem PredecessorsAt177152To177280 : ∀ i, 177152 ≤ i → i < 177280 → goodGap i=true := check_join PredecessorsAt177152 PredecessorsAt177216
theorem PredecessorsAt177280To177408 : ∀ i, 177280 ≤ i → i < 177408 → goodGap i=true := check_join PredecessorsAt177280 PredecessorsAt177344
theorem PredecessorsAt177152To177408 : ∀ i, 177152 ≤ i → i < 177408 → goodGap i=true := check_join PredecessorsAt177152To177280 PredecessorsAt177280To177408
theorem PredecessorsAt177408To177536 : ∀ i, 177408 ≤ i → i < 177536 → goodGap i=true := check_join PredecessorsAt177408 PredecessorsAt177472
theorem PredecessorsAt177536To177664 : ∀ i, 177536 ≤ i → i < 177664 → goodGap i=true := check_join PredecessorsAt177536 PredecessorsAt177600
theorem PredecessorsAt177408To177664 : ∀ i, 177408 ≤ i → i < 177664 → goodGap i=true := check_join PredecessorsAt177408To177536 PredecessorsAt177536To177664
theorem PredecessorsAt177152To177664 : ∀ i, 177152 ≤ i → i < 177664 → goodGap i=true := check_join PredecessorsAt177152To177408 PredecessorsAt177408To177664
theorem PredecessorsAt177664To177792 : ∀ i, 177664 ≤ i → i < 177792 → goodGap i=true := check_join PredecessorsAt177664 PredecessorsAt177728
theorem PredecessorsAt177792To177920 : ∀ i, 177792 ≤ i → i < 177920 → goodGap i=true := check_join PredecessorsAt177792 PredecessorsAt177856
theorem PredecessorsAt177664To177920 : ∀ i, 177664 ≤ i → i < 177920 → goodGap i=true := check_join PredecessorsAt177664To177792 PredecessorsAt177792To177920
theorem PredecessorsAt177920To178048 : ∀ i, 177920 ≤ i → i < 178048 → goodGap i=true := check_join PredecessorsAt177920 PredecessorsAt177984
theorem PredecessorsAt178048To178176 : ∀ i, 178048 ≤ i → i < 178176 → goodGap i=true := check_join PredecessorsAt178048 PredecessorsAt178112
theorem PredecessorsAt177920To178176 : ∀ i, 177920 ≤ i → i < 178176 → goodGap i=true := check_join PredecessorsAt177920To178048 PredecessorsAt178048To178176
theorem PredecessorsAt177664To178176 : ∀ i, 177664 ≤ i → i < 178176 → goodGap i=true := check_join PredecessorsAt177664To177920 PredecessorsAt177920To178176
theorem PredecessorsAt177152To178176 : ∀ i, 177152 ≤ i → i < 178176 → goodGap i=true := check_join PredecessorsAt177152To177664 PredecessorsAt177664To178176
theorem PredecessorsAt176128To178176 : ∀ i, 176128 ≤ i → i < 178176 → goodGap i=true := check_join PredecessorsAt176128To177152 PredecessorsAt177152To178176
end FiroozCount.BaseLookups15
