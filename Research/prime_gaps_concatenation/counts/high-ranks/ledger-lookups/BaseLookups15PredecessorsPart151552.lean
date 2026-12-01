import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt151552 : ∀ i, 151552 ≤ i → i < 151616 → goodGap i=true := batchCheck_ok _ 151552 64 (by decide +kernel)
theorem PredecessorsAt151616 : ∀ i, 151616 ≤ i → i < 151680 → goodGap i=true := batchCheck_ok _ 151616 64 (by decide +kernel)
theorem PredecessorsAt151680 : ∀ i, 151680 ≤ i → i < 151744 → goodGap i=true := batchCheck_ok _ 151680 64 (by decide +kernel)
theorem PredecessorsAt151744 : ∀ i, 151744 ≤ i → i < 151808 → goodGap i=true := batchCheck_ok _ 151744 64 (by decide +kernel)
theorem PredecessorsAt151808 : ∀ i, 151808 ≤ i → i < 151872 → goodGap i=true := batchCheck_ok _ 151808 64 (by decide +kernel)
theorem PredecessorsAt151872 : ∀ i, 151872 ≤ i → i < 151936 → goodGap i=true := batchCheck_ok _ 151872 64 (by decide +kernel)
theorem PredecessorsAt151936 : ∀ i, 151936 ≤ i → i < 152000 → goodGap i=true := batchCheck_ok _ 151936 64 (by decide +kernel)
theorem PredecessorsAt152000 : ∀ i, 152000 ≤ i → i < 152064 → goodGap i=true := batchCheck_ok _ 152000 64 (by decide +kernel)
theorem PredecessorsAt152064 : ∀ i, 152064 ≤ i → i < 152128 → goodGap i=true := batchCheck_ok _ 152064 64 (by decide +kernel)
theorem PredecessorsAt152128 : ∀ i, 152128 ≤ i → i < 152192 → goodGap i=true := batchCheck_ok _ 152128 64 (by decide +kernel)
theorem PredecessorsAt152192 : ∀ i, 152192 ≤ i → i < 152256 → goodGap i=true := batchCheck_ok _ 152192 64 (by decide +kernel)
theorem PredecessorsAt152256 : ∀ i, 152256 ≤ i → i < 152320 → goodGap i=true := batchCheck_ok _ 152256 64 (by decide +kernel)
theorem PredecessorsAt152320 : ∀ i, 152320 ≤ i → i < 152384 → goodGap i=true := batchCheck_ok _ 152320 64 (by decide +kernel)
theorem PredecessorsAt152384 : ∀ i, 152384 ≤ i → i < 152448 → goodGap i=true := batchCheck_ok _ 152384 64 (by decide +kernel)
theorem PredecessorsAt152448 : ∀ i, 152448 ≤ i → i < 152512 → goodGap i=true := batchCheck_ok _ 152448 64 (by decide +kernel)
theorem PredecessorsAt152512 : ∀ i, 152512 ≤ i → i < 152576 → goodGap i=true := batchCheck_ok _ 152512 64 (by decide +kernel)
theorem PredecessorsAt152576 : ∀ i, 152576 ≤ i → i < 152640 → goodGap i=true := batchCheck_ok _ 152576 64 (by decide +kernel)
theorem PredecessorsAt152640 : ∀ i, 152640 ≤ i → i < 152704 → goodGap i=true := batchCheck_ok _ 152640 64 (by decide +kernel)
theorem PredecessorsAt152704 : ∀ i, 152704 ≤ i → i < 152768 → goodGap i=true := batchCheck_ok _ 152704 64 (by decide +kernel)
theorem PredecessorsAt152768 : ∀ i, 152768 ≤ i → i < 152832 → goodGap i=true := batchCheck_ok _ 152768 64 (by decide +kernel)
theorem PredecessorsAt152832 : ∀ i, 152832 ≤ i → i < 152896 → goodGap i=true := batchCheck_ok _ 152832 64 (by decide +kernel)
theorem PredecessorsAt152896 : ∀ i, 152896 ≤ i → i < 152960 → goodGap i=true := batchCheck_ok _ 152896 64 (by decide +kernel)
theorem PredecessorsAt152960 : ∀ i, 152960 ≤ i → i < 153024 → goodGap i=true := batchCheck_ok _ 152960 64 (by decide +kernel)
theorem PredecessorsAt153024 : ∀ i, 153024 ≤ i → i < 153088 → goodGap i=true := batchCheck_ok _ 153024 64 (by decide +kernel)
theorem PredecessorsAt153088 : ∀ i, 153088 ≤ i → i < 153152 → goodGap i=true := batchCheck_ok _ 153088 64 (by decide +kernel)
theorem PredecessorsAt153152 : ∀ i, 153152 ≤ i → i < 153216 → goodGap i=true := batchCheck_ok _ 153152 64 (by decide +kernel)
theorem PredecessorsAt153216 : ∀ i, 153216 ≤ i → i < 153280 → goodGap i=true := batchCheck_ok _ 153216 64 (by decide +kernel)
theorem PredecessorsAt153280 : ∀ i, 153280 ≤ i → i < 153344 → goodGap i=true := batchCheck_ok _ 153280 64 (by decide +kernel)
theorem PredecessorsAt153344 : ∀ i, 153344 ≤ i → i < 153408 → goodGap i=true := batchCheck_ok _ 153344 64 (by decide +kernel)
theorem PredecessorsAt153408 : ∀ i, 153408 ≤ i → i < 153472 → goodGap i=true := batchCheck_ok _ 153408 64 (by decide +kernel)
theorem PredecessorsAt153472 : ∀ i, 153472 ≤ i → i < 153536 → goodGap i=true := batchCheck_ok _ 153472 64 (by decide +kernel)
theorem PredecessorsAt153536 : ∀ i, 153536 ≤ i → i < 153600 → goodGap i=true := batchCheck_ok _ 153536 64 (by decide +kernel)
theorem PredecessorsAt151552To151680 : ∀ i, 151552 ≤ i → i < 151680 → goodGap i=true := check_join PredecessorsAt151552 PredecessorsAt151616
theorem PredecessorsAt151680To151808 : ∀ i, 151680 ≤ i → i < 151808 → goodGap i=true := check_join PredecessorsAt151680 PredecessorsAt151744
theorem PredecessorsAt151552To151808 : ∀ i, 151552 ≤ i → i < 151808 → goodGap i=true := check_join PredecessorsAt151552To151680 PredecessorsAt151680To151808
theorem PredecessorsAt151808To151936 : ∀ i, 151808 ≤ i → i < 151936 → goodGap i=true := check_join PredecessorsAt151808 PredecessorsAt151872
theorem PredecessorsAt151936To152064 : ∀ i, 151936 ≤ i → i < 152064 → goodGap i=true := check_join PredecessorsAt151936 PredecessorsAt152000
theorem PredecessorsAt151808To152064 : ∀ i, 151808 ≤ i → i < 152064 → goodGap i=true := check_join PredecessorsAt151808To151936 PredecessorsAt151936To152064
theorem PredecessorsAt151552To152064 : ∀ i, 151552 ≤ i → i < 152064 → goodGap i=true := check_join PredecessorsAt151552To151808 PredecessorsAt151808To152064
theorem PredecessorsAt152064To152192 : ∀ i, 152064 ≤ i → i < 152192 → goodGap i=true := check_join PredecessorsAt152064 PredecessorsAt152128
theorem PredecessorsAt152192To152320 : ∀ i, 152192 ≤ i → i < 152320 → goodGap i=true := check_join PredecessorsAt152192 PredecessorsAt152256
theorem PredecessorsAt152064To152320 : ∀ i, 152064 ≤ i → i < 152320 → goodGap i=true := check_join PredecessorsAt152064To152192 PredecessorsAt152192To152320
theorem PredecessorsAt152320To152448 : ∀ i, 152320 ≤ i → i < 152448 → goodGap i=true := check_join PredecessorsAt152320 PredecessorsAt152384
theorem PredecessorsAt152448To152576 : ∀ i, 152448 ≤ i → i < 152576 → goodGap i=true := check_join PredecessorsAt152448 PredecessorsAt152512
theorem PredecessorsAt152320To152576 : ∀ i, 152320 ≤ i → i < 152576 → goodGap i=true := check_join PredecessorsAt152320To152448 PredecessorsAt152448To152576
theorem PredecessorsAt152064To152576 : ∀ i, 152064 ≤ i → i < 152576 → goodGap i=true := check_join PredecessorsAt152064To152320 PredecessorsAt152320To152576
theorem PredecessorsAt151552To152576 : ∀ i, 151552 ≤ i → i < 152576 → goodGap i=true := check_join PredecessorsAt151552To152064 PredecessorsAt152064To152576
theorem PredecessorsAt152576To152704 : ∀ i, 152576 ≤ i → i < 152704 → goodGap i=true := check_join PredecessorsAt152576 PredecessorsAt152640
theorem PredecessorsAt152704To152832 : ∀ i, 152704 ≤ i → i < 152832 → goodGap i=true := check_join PredecessorsAt152704 PredecessorsAt152768
theorem PredecessorsAt152576To152832 : ∀ i, 152576 ≤ i → i < 152832 → goodGap i=true := check_join PredecessorsAt152576To152704 PredecessorsAt152704To152832
theorem PredecessorsAt152832To152960 : ∀ i, 152832 ≤ i → i < 152960 → goodGap i=true := check_join PredecessorsAt152832 PredecessorsAt152896
theorem PredecessorsAt152960To153088 : ∀ i, 152960 ≤ i → i < 153088 → goodGap i=true := check_join PredecessorsAt152960 PredecessorsAt153024
theorem PredecessorsAt152832To153088 : ∀ i, 152832 ≤ i → i < 153088 → goodGap i=true := check_join PredecessorsAt152832To152960 PredecessorsAt152960To153088
theorem PredecessorsAt152576To153088 : ∀ i, 152576 ≤ i → i < 153088 → goodGap i=true := check_join PredecessorsAt152576To152832 PredecessorsAt152832To153088
theorem PredecessorsAt153088To153216 : ∀ i, 153088 ≤ i → i < 153216 → goodGap i=true := check_join PredecessorsAt153088 PredecessorsAt153152
theorem PredecessorsAt153216To153344 : ∀ i, 153216 ≤ i → i < 153344 → goodGap i=true := check_join PredecessorsAt153216 PredecessorsAt153280
theorem PredecessorsAt153088To153344 : ∀ i, 153088 ≤ i → i < 153344 → goodGap i=true := check_join PredecessorsAt153088To153216 PredecessorsAt153216To153344
theorem PredecessorsAt153344To153472 : ∀ i, 153344 ≤ i → i < 153472 → goodGap i=true := check_join PredecessorsAt153344 PredecessorsAt153408
theorem PredecessorsAt153472To153600 : ∀ i, 153472 ≤ i → i < 153600 → goodGap i=true := check_join PredecessorsAt153472 PredecessorsAt153536
theorem PredecessorsAt153344To153600 : ∀ i, 153344 ≤ i → i < 153600 → goodGap i=true := check_join PredecessorsAt153344To153472 PredecessorsAt153472To153600
theorem PredecessorsAt153088To153600 : ∀ i, 153088 ≤ i → i < 153600 → goodGap i=true := check_join PredecessorsAt153088To153344 PredecessorsAt153344To153600
theorem PredecessorsAt152576To153600 : ∀ i, 152576 ≤ i → i < 153600 → goodGap i=true := check_join PredecessorsAt152576To153088 PredecessorsAt153088To153600
theorem PredecessorsAt151552To153600 : ∀ i, 151552 ≤ i → i < 153600 → goodGap i=true := check_join PredecessorsAt151552To152576 PredecessorsAt152576To153600
end FiroozCount.BaseLookups15
