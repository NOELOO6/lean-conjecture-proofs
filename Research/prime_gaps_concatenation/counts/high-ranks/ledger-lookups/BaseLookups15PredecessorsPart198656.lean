import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt198656 : ∀ i, 198656 ≤ i → i < 198720 → goodGap i=true := batchCheck_ok _ 198656 64 (by decide +kernel)
theorem PredecessorsAt198720 : ∀ i, 198720 ≤ i → i < 198784 → goodGap i=true := batchCheck_ok _ 198720 64 (by decide +kernel)
theorem PredecessorsAt198784 : ∀ i, 198784 ≤ i → i < 198848 → goodGap i=true := batchCheck_ok _ 198784 64 (by decide +kernel)
theorem PredecessorsAt198848 : ∀ i, 198848 ≤ i → i < 198912 → goodGap i=true := batchCheck_ok _ 198848 64 (by decide +kernel)
theorem PredecessorsAt198912 : ∀ i, 198912 ≤ i → i < 198976 → goodGap i=true := batchCheck_ok _ 198912 64 (by decide +kernel)
theorem PredecessorsAt198976 : ∀ i, 198976 ≤ i → i < 199040 → goodGap i=true := batchCheck_ok _ 198976 64 (by decide +kernel)
theorem PredecessorsAt199040 : ∀ i, 199040 ≤ i → i < 199104 → goodGap i=true := batchCheck_ok _ 199040 64 (by decide +kernel)
theorem PredecessorsAt199104 : ∀ i, 199104 ≤ i → i < 199168 → goodGap i=true := batchCheck_ok _ 199104 64 (by decide +kernel)
theorem PredecessorsAt199168 : ∀ i, 199168 ≤ i → i < 199232 → goodGap i=true := batchCheck_ok _ 199168 64 (by decide +kernel)
theorem PredecessorsAt199232 : ∀ i, 199232 ≤ i → i < 199296 → goodGap i=true := batchCheck_ok _ 199232 64 (by decide +kernel)
theorem PredecessorsAt199296 : ∀ i, 199296 ≤ i → i < 199360 → goodGap i=true := batchCheck_ok _ 199296 64 (by decide +kernel)
theorem PredecessorsAt199360 : ∀ i, 199360 ≤ i → i < 199424 → goodGap i=true := batchCheck_ok _ 199360 64 (by decide +kernel)
theorem PredecessorsAt199424 : ∀ i, 199424 ≤ i → i < 199488 → goodGap i=true := batchCheck_ok _ 199424 64 (by decide +kernel)
theorem PredecessorsAt199488 : ∀ i, 199488 ≤ i → i < 199552 → goodGap i=true := batchCheck_ok _ 199488 64 (by decide +kernel)
theorem PredecessorsAt199552 : ∀ i, 199552 ≤ i → i < 199616 → goodGap i=true := batchCheck_ok _ 199552 64 (by decide +kernel)
theorem PredecessorsAt199616 : ∀ i, 199616 ≤ i → i < 199680 → goodGap i=true := batchCheck_ok _ 199616 64 (by decide +kernel)
theorem PredecessorsAt199680 : ∀ i, 199680 ≤ i → i < 199744 → goodGap i=true := batchCheck_ok _ 199680 64 (by decide +kernel)
theorem PredecessorsAt199744 : ∀ i, 199744 ≤ i → i < 199808 → goodGap i=true := batchCheck_ok _ 199744 64 (by decide +kernel)
theorem PredecessorsAt199808 : ∀ i, 199808 ≤ i → i < 199872 → goodGap i=true := batchCheck_ok _ 199808 64 (by decide +kernel)
theorem PredecessorsAt199872 : ∀ i, 199872 ≤ i → i < 199936 → goodGap i=true := batchCheck_ok _ 199872 64 (by decide +kernel)
theorem PredecessorsAt199936 : ∀ i, 199936 ≤ i → i < 200000 → goodGap i=true := batchCheck_ok _ 199936 64 (by decide +kernel)
theorem PredecessorsAt200000 : ∀ i, 200000 ≤ i → i < 200064 → goodGap i=true := batchCheck_ok _ 200000 64 (by decide +kernel)
theorem PredecessorsAt200064 : ∀ i, 200064 ≤ i → i < 200128 → goodGap i=true := batchCheck_ok _ 200064 64 (by decide +kernel)
theorem PredecessorsAt200128 : ∀ i, 200128 ≤ i → i < 200192 → goodGap i=true := batchCheck_ok _ 200128 64 (by decide +kernel)
theorem PredecessorsAt200192 : ∀ i, 200192 ≤ i → i < 200256 → goodGap i=true := batchCheck_ok _ 200192 64 (by decide +kernel)
theorem PredecessorsAt200256 : ∀ i, 200256 ≤ i → i < 200320 → goodGap i=true := batchCheck_ok _ 200256 64 (by decide +kernel)
theorem PredecessorsAt200320 : ∀ i, 200320 ≤ i → i < 200384 → goodGap i=true := batchCheck_ok _ 200320 64 (by decide +kernel)
theorem PredecessorsAt200384 : ∀ i, 200384 ≤ i → i < 200448 → goodGap i=true := batchCheck_ok _ 200384 64 (by decide +kernel)
theorem PredecessorsAt200448 : ∀ i, 200448 ≤ i → i < 200512 → goodGap i=true := batchCheck_ok _ 200448 64 (by decide +kernel)
theorem PredecessorsAt200512 : ∀ i, 200512 ≤ i → i < 200576 → goodGap i=true := batchCheck_ok _ 200512 64 (by decide +kernel)
theorem PredecessorsAt200576 : ∀ i, 200576 ≤ i → i < 200640 → goodGap i=true := batchCheck_ok _ 200576 64 (by decide +kernel)
theorem PredecessorsAt200640 : ∀ i, 200640 ≤ i → i < 200704 → goodGap i=true := batchCheck_ok _ 200640 64 (by decide +kernel)
theorem PredecessorsAt198656To198784 : ∀ i, 198656 ≤ i → i < 198784 → goodGap i=true := check_join PredecessorsAt198656 PredecessorsAt198720
theorem PredecessorsAt198784To198912 : ∀ i, 198784 ≤ i → i < 198912 → goodGap i=true := check_join PredecessorsAt198784 PredecessorsAt198848
theorem PredecessorsAt198656To198912 : ∀ i, 198656 ≤ i → i < 198912 → goodGap i=true := check_join PredecessorsAt198656To198784 PredecessorsAt198784To198912
theorem PredecessorsAt198912To199040 : ∀ i, 198912 ≤ i → i < 199040 → goodGap i=true := check_join PredecessorsAt198912 PredecessorsAt198976
theorem PredecessorsAt199040To199168 : ∀ i, 199040 ≤ i → i < 199168 → goodGap i=true := check_join PredecessorsAt199040 PredecessorsAt199104
theorem PredecessorsAt198912To199168 : ∀ i, 198912 ≤ i → i < 199168 → goodGap i=true := check_join PredecessorsAt198912To199040 PredecessorsAt199040To199168
theorem PredecessorsAt198656To199168 : ∀ i, 198656 ≤ i → i < 199168 → goodGap i=true := check_join PredecessorsAt198656To198912 PredecessorsAt198912To199168
theorem PredecessorsAt199168To199296 : ∀ i, 199168 ≤ i → i < 199296 → goodGap i=true := check_join PredecessorsAt199168 PredecessorsAt199232
theorem PredecessorsAt199296To199424 : ∀ i, 199296 ≤ i → i < 199424 → goodGap i=true := check_join PredecessorsAt199296 PredecessorsAt199360
theorem PredecessorsAt199168To199424 : ∀ i, 199168 ≤ i → i < 199424 → goodGap i=true := check_join PredecessorsAt199168To199296 PredecessorsAt199296To199424
theorem PredecessorsAt199424To199552 : ∀ i, 199424 ≤ i → i < 199552 → goodGap i=true := check_join PredecessorsAt199424 PredecessorsAt199488
theorem PredecessorsAt199552To199680 : ∀ i, 199552 ≤ i → i < 199680 → goodGap i=true := check_join PredecessorsAt199552 PredecessorsAt199616
theorem PredecessorsAt199424To199680 : ∀ i, 199424 ≤ i → i < 199680 → goodGap i=true := check_join PredecessorsAt199424To199552 PredecessorsAt199552To199680
theorem PredecessorsAt199168To199680 : ∀ i, 199168 ≤ i → i < 199680 → goodGap i=true := check_join PredecessorsAt199168To199424 PredecessorsAt199424To199680
theorem PredecessorsAt198656To199680 : ∀ i, 198656 ≤ i → i < 199680 → goodGap i=true := check_join PredecessorsAt198656To199168 PredecessorsAt199168To199680
theorem PredecessorsAt199680To199808 : ∀ i, 199680 ≤ i → i < 199808 → goodGap i=true := check_join PredecessorsAt199680 PredecessorsAt199744
theorem PredecessorsAt199808To199936 : ∀ i, 199808 ≤ i → i < 199936 → goodGap i=true := check_join PredecessorsAt199808 PredecessorsAt199872
theorem PredecessorsAt199680To199936 : ∀ i, 199680 ≤ i → i < 199936 → goodGap i=true := check_join PredecessorsAt199680To199808 PredecessorsAt199808To199936
theorem PredecessorsAt199936To200064 : ∀ i, 199936 ≤ i → i < 200064 → goodGap i=true := check_join PredecessorsAt199936 PredecessorsAt200000
theorem PredecessorsAt200064To200192 : ∀ i, 200064 ≤ i → i < 200192 → goodGap i=true := check_join PredecessorsAt200064 PredecessorsAt200128
theorem PredecessorsAt199936To200192 : ∀ i, 199936 ≤ i → i < 200192 → goodGap i=true := check_join PredecessorsAt199936To200064 PredecessorsAt200064To200192
theorem PredecessorsAt199680To200192 : ∀ i, 199680 ≤ i → i < 200192 → goodGap i=true := check_join PredecessorsAt199680To199936 PredecessorsAt199936To200192
theorem PredecessorsAt200192To200320 : ∀ i, 200192 ≤ i → i < 200320 → goodGap i=true := check_join PredecessorsAt200192 PredecessorsAt200256
theorem PredecessorsAt200320To200448 : ∀ i, 200320 ≤ i → i < 200448 → goodGap i=true := check_join PredecessorsAt200320 PredecessorsAt200384
theorem PredecessorsAt200192To200448 : ∀ i, 200192 ≤ i → i < 200448 → goodGap i=true := check_join PredecessorsAt200192To200320 PredecessorsAt200320To200448
theorem PredecessorsAt200448To200576 : ∀ i, 200448 ≤ i → i < 200576 → goodGap i=true := check_join PredecessorsAt200448 PredecessorsAt200512
theorem PredecessorsAt200576To200704 : ∀ i, 200576 ≤ i → i < 200704 → goodGap i=true := check_join PredecessorsAt200576 PredecessorsAt200640
theorem PredecessorsAt200448To200704 : ∀ i, 200448 ≤ i → i < 200704 → goodGap i=true := check_join PredecessorsAt200448To200576 PredecessorsAt200576To200704
theorem PredecessorsAt200192To200704 : ∀ i, 200192 ≤ i → i < 200704 → goodGap i=true := check_join PredecessorsAt200192To200448 PredecessorsAt200448To200704
theorem PredecessorsAt199680To200704 : ∀ i, 199680 ≤ i → i < 200704 → goodGap i=true := check_join PredecessorsAt199680To200192 PredecessorsAt200192To200704
theorem PredecessorsAt198656To200704 : ∀ i, 198656 ≤ i → i < 200704 → goodGap i=true := check_join PredecessorsAt198656To199680 PredecessorsAt199680To200704
end FiroozCount.BaseLookups15
