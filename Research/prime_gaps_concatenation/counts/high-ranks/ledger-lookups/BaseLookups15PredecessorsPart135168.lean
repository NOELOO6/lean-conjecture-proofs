import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt135168 : ∀ i, 135168 ≤ i → i < 135232 → goodGap i=true := batchCheck_ok _ 135168 64 (by decide +kernel)
theorem PredecessorsAt135232 : ∀ i, 135232 ≤ i → i < 135296 → goodGap i=true := batchCheck_ok _ 135232 64 (by decide +kernel)
theorem PredecessorsAt135296 : ∀ i, 135296 ≤ i → i < 135360 → goodGap i=true := batchCheck_ok _ 135296 64 (by decide +kernel)
theorem PredecessorsAt135360 : ∀ i, 135360 ≤ i → i < 135424 → goodGap i=true := batchCheck_ok _ 135360 64 (by decide +kernel)
theorem PredecessorsAt135424 : ∀ i, 135424 ≤ i → i < 135488 → goodGap i=true := batchCheck_ok _ 135424 64 (by decide +kernel)
theorem PredecessorsAt135488 : ∀ i, 135488 ≤ i → i < 135552 → goodGap i=true := batchCheck_ok _ 135488 64 (by decide +kernel)
theorem PredecessorsAt135552 : ∀ i, 135552 ≤ i → i < 135616 → goodGap i=true := batchCheck_ok _ 135552 64 (by decide +kernel)
theorem PredecessorsAt135616 : ∀ i, 135616 ≤ i → i < 135680 → goodGap i=true := batchCheck_ok _ 135616 64 (by decide +kernel)
theorem PredecessorsAt135680 : ∀ i, 135680 ≤ i → i < 135744 → goodGap i=true := batchCheck_ok _ 135680 64 (by decide +kernel)
theorem PredecessorsAt135744 : ∀ i, 135744 ≤ i → i < 135808 → goodGap i=true := batchCheck_ok _ 135744 64 (by decide +kernel)
theorem PredecessorsAt135808 : ∀ i, 135808 ≤ i → i < 135872 → goodGap i=true := batchCheck_ok _ 135808 64 (by decide +kernel)
theorem PredecessorsAt135872 : ∀ i, 135872 ≤ i → i < 135936 → goodGap i=true := batchCheck_ok _ 135872 64 (by decide +kernel)
theorem PredecessorsAt135936 : ∀ i, 135936 ≤ i → i < 136000 → goodGap i=true := batchCheck_ok _ 135936 64 (by decide +kernel)
theorem PredecessorsAt136000 : ∀ i, 136000 ≤ i → i < 136064 → goodGap i=true := batchCheck_ok _ 136000 64 (by decide +kernel)
theorem PredecessorsAt136064 : ∀ i, 136064 ≤ i → i < 136128 → goodGap i=true := batchCheck_ok _ 136064 64 (by decide +kernel)
theorem PredecessorsAt136128 : ∀ i, 136128 ≤ i → i < 136192 → goodGap i=true := batchCheck_ok _ 136128 64 (by decide +kernel)
theorem PredecessorsAt136192 : ∀ i, 136192 ≤ i → i < 136256 → goodGap i=true := batchCheck_ok _ 136192 64 (by decide +kernel)
theorem PredecessorsAt136256 : ∀ i, 136256 ≤ i → i < 136320 → goodGap i=true := batchCheck_ok _ 136256 64 (by decide +kernel)
theorem PredecessorsAt136320 : ∀ i, 136320 ≤ i → i < 136384 → goodGap i=true := batchCheck_ok _ 136320 64 (by decide +kernel)
theorem PredecessorsAt136384 : ∀ i, 136384 ≤ i → i < 136448 → goodGap i=true := batchCheck_ok _ 136384 64 (by decide +kernel)
theorem PredecessorsAt136448 : ∀ i, 136448 ≤ i → i < 136512 → goodGap i=true := batchCheck_ok _ 136448 64 (by decide +kernel)
theorem PredecessorsAt136512 : ∀ i, 136512 ≤ i → i < 136576 → goodGap i=true := batchCheck_ok _ 136512 64 (by decide +kernel)
theorem PredecessorsAt136576 : ∀ i, 136576 ≤ i → i < 136640 → goodGap i=true := batchCheck_ok _ 136576 64 (by decide +kernel)
theorem PredecessorsAt136640 : ∀ i, 136640 ≤ i → i < 136704 → goodGap i=true := batchCheck_ok _ 136640 64 (by decide +kernel)
theorem PredecessorsAt136704 : ∀ i, 136704 ≤ i → i < 136768 → goodGap i=true := batchCheck_ok _ 136704 64 (by decide +kernel)
theorem PredecessorsAt136768 : ∀ i, 136768 ≤ i → i < 136832 → goodGap i=true := batchCheck_ok _ 136768 64 (by decide +kernel)
theorem PredecessorsAt136832 : ∀ i, 136832 ≤ i → i < 136896 → goodGap i=true := batchCheck_ok _ 136832 64 (by decide +kernel)
theorem PredecessorsAt136896 : ∀ i, 136896 ≤ i → i < 136960 → goodGap i=true := batchCheck_ok _ 136896 64 (by decide +kernel)
theorem PredecessorsAt136960 : ∀ i, 136960 ≤ i → i < 137024 → goodGap i=true := batchCheck_ok _ 136960 64 (by decide +kernel)
theorem PredecessorsAt137024 : ∀ i, 137024 ≤ i → i < 137088 → goodGap i=true := batchCheck_ok _ 137024 64 (by decide +kernel)
theorem PredecessorsAt137088 : ∀ i, 137088 ≤ i → i < 137152 → goodGap i=true := batchCheck_ok _ 137088 64 (by decide +kernel)
theorem PredecessorsAt137152 : ∀ i, 137152 ≤ i → i < 137216 → goodGap i=true := batchCheck_ok _ 137152 64 (by decide +kernel)
theorem PredecessorsAt135168To135296 : ∀ i, 135168 ≤ i → i < 135296 → goodGap i=true := check_join PredecessorsAt135168 PredecessorsAt135232
theorem PredecessorsAt135296To135424 : ∀ i, 135296 ≤ i → i < 135424 → goodGap i=true := check_join PredecessorsAt135296 PredecessorsAt135360
theorem PredecessorsAt135168To135424 : ∀ i, 135168 ≤ i → i < 135424 → goodGap i=true := check_join PredecessorsAt135168To135296 PredecessorsAt135296To135424
theorem PredecessorsAt135424To135552 : ∀ i, 135424 ≤ i → i < 135552 → goodGap i=true := check_join PredecessorsAt135424 PredecessorsAt135488
theorem PredecessorsAt135552To135680 : ∀ i, 135552 ≤ i → i < 135680 → goodGap i=true := check_join PredecessorsAt135552 PredecessorsAt135616
theorem PredecessorsAt135424To135680 : ∀ i, 135424 ≤ i → i < 135680 → goodGap i=true := check_join PredecessorsAt135424To135552 PredecessorsAt135552To135680
theorem PredecessorsAt135168To135680 : ∀ i, 135168 ≤ i → i < 135680 → goodGap i=true := check_join PredecessorsAt135168To135424 PredecessorsAt135424To135680
theorem PredecessorsAt135680To135808 : ∀ i, 135680 ≤ i → i < 135808 → goodGap i=true := check_join PredecessorsAt135680 PredecessorsAt135744
theorem PredecessorsAt135808To135936 : ∀ i, 135808 ≤ i → i < 135936 → goodGap i=true := check_join PredecessorsAt135808 PredecessorsAt135872
theorem PredecessorsAt135680To135936 : ∀ i, 135680 ≤ i → i < 135936 → goodGap i=true := check_join PredecessorsAt135680To135808 PredecessorsAt135808To135936
theorem PredecessorsAt135936To136064 : ∀ i, 135936 ≤ i → i < 136064 → goodGap i=true := check_join PredecessorsAt135936 PredecessorsAt136000
theorem PredecessorsAt136064To136192 : ∀ i, 136064 ≤ i → i < 136192 → goodGap i=true := check_join PredecessorsAt136064 PredecessorsAt136128
theorem PredecessorsAt135936To136192 : ∀ i, 135936 ≤ i → i < 136192 → goodGap i=true := check_join PredecessorsAt135936To136064 PredecessorsAt136064To136192
theorem PredecessorsAt135680To136192 : ∀ i, 135680 ≤ i → i < 136192 → goodGap i=true := check_join PredecessorsAt135680To135936 PredecessorsAt135936To136192
theorem PredecessorsAt135168To136192 : ∀ i, 135168 ≤ i → i < 136192 → goodGap i=true := check_join PredecessorsAt135168To135680 PredecessorsAt135680To136192
theorem PredecessorsAt136192To136320 : ∀ i, 136192 ≤ i → i < 136320 → goodGap i=true := check_join PredecessorsAt136192 PredecessorsAt136256
theorem PredecessorsAt136320To136448 : ∀ i, 136320 ≤ i → i < 136448 → goodGap i=true := check_join PredecessorsAt136320 PredecessorsAt136384
theorem PredecessorsAt136192To136448 : ∀ i, 136192 ≤ i → i < 136448 → goodGap i=true := check_join PredecessorsAt136192To136320 PredecessorsAt136320To136448
theorem PredecessorsAt136448To136576 : ∀ i, 136448 ≤ i → i < 136576 → goodGap i=true := check_join PredecessorsAt136448 PredecessorsAt136512
theorem PredecessorsAt136576To136704 : ∀ i, 136576 ≤ i → i < 136704 → goodGap i=true := check_join PredecessorsAt136576 PredecessorsAt136640
theorem PredecessorsAt136448To136704 : ∀ i, 136448 ≤ i → i < 136704 → goodGap i=true := check_join PredecessorsAt136448To136576 PredecessorsAt136576To136704
theorem PredecessorsAt136192To136704 : ∀ i, 136192 ≤ i → i < 136704 → goodGap i=true := check_join PredecessorsAt136192To136448 PredecessorsAt136448To136704
theorem PredecessorsAt136704To136832 : ∀ i, 136704 ≤ i → i < 136832 → goodGap i=true := check_join PredecessorsAt136704 PredecessorsAt136768
theorem PredecessorsAt136832To136960 : ∀ i, 136832 ≤ i → i < 136960 → goodGap i=true := check_join PredecessorsAt136832 PredecessorsAt136896
theorem PredecessorsAt136704To136960 : ∀ i, 136704 ≤ i → i < 136960 → goodGap i=true := check_join PredecessorsAt136704To136832 PredecessorsAt136832To136960
theorem PredecessorsAt136960To137088 : ∀ i, 136960 ≤ i → i < 137088 → goodGap i=true := check_join PredecessorsAt136960 PredecessorsAt137024
theorem PredecessorsAt137088To137216 : ∀ i, 137088 ≤ i → i < 137216 → goodGap i=true := check_join PredecessorsAt137088 PredecessorsAt137152
theorem PredecessorsAt136960To137216 : ∀ i, 136960 ≤ i → i < 137216 → goodGap i=true := check_join PredecessorsAt136960To137088 PredecessorsAt137088To137216
theorem PredecessorsAt136704To137216 : ∀ i, 136704 ≤ i → i < 137216 → goodGap i=true := check_join PredecessorsAt136704To136960 PredecessorsAt136960To137216
theorem PredecessorsAt136192To137216 : ∀ i, 136192 ≤ i → i < 137216 → goodGap i=true := check_join PredecessorsAt136192To136704 PredecessorsAt136704To137216
theorem PredecessorsAt135168To137216 : ∀ i, 135168 ≤ i → i < 137216 → goodGap i=true := check_join PredecessorsAt135168To136192 PredecessorsAt136192To137216
end FiroozCount.BaseLookups15
