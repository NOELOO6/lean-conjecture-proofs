import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt342016 : ∀ i, 342016 ≤ i → i < 342080 → goodGap i=true := batchCheck_ok _ 342016 64 (by decide +kernel)
theorem PredecessorsAt342080 : ∀ i, 342080 ≤ i → i < 342144 → goodGap i=true := batchCheck_ok _ 342080 64 (by decide +kernel)
theorem PredecessorsAt342144 : ∀ i, 342144 ≤ i → i < 342208 → goodGap i=true := batchCheck_ok _ 342144 64 (by decide +kernel)
theorem PredecessorsAt342208 : ∀ i, 342208 ≤ i → i < 342272 → goodGap i=true := batchCheck_ok _ 342208 64 (by decide +kernel)
theorem PredecessorsAt342272 : ∀ i, 342272 ≤ i → i < 342336 → goodGap i=true := batchCheck_ok _ 342272 64 (by decide +kernel)
theorem PredecessorsAt342336 : ∀ i, 342336 ≤ i → i < 342400 → goodGap i=true := batchCheck_ok _ 342336 64 (by decide +kernel)
theorem PredecessorsAt342400 : ∀ i, 342400 ≤ i → i < 342464 → goodGap i=true := batchCheck_ok _ 342400 64 (by decide +kernel)
theorem PredecessorsAt342464 : ∀ i, 342464 ≤ i → i < 342528 → goodGap i=true := batchCheck_ok _ 342464 64 (by decide +kernel)
theorem PredecessorsAt342528 : ∀ i, 342528 ≤ i → i < 342592 → goodGap i=true := batchCheck_ok _ 342528 64 (by decide +kernel)
theorem PredecessorsAt342592 : ∀ i, 342592 ≤ i → i < 342656 → goodGap i=true := batchCheck_ok _ 342592 64 (by decide +kernel)
theorem PredecessorsAt342656 : ∀ i, 342656 ≤ i → i < 342720 → goodGap i=true := batchCheck_ok _ 342656 64 (by decide +kernel)
theorem PredecessorsAt342720 : ∀ i, 342720 ≤ i → i < 342784 → goodGap i=true := batchCheck_ok _ 342720 64 (by decide +kernel)
theorem PredecessorsAt342784 : ∀ i, 342784 ≤ i → i < 342848 → goodGap i=true := batchCheck_ok _ 342784 64 (by decide +kernel)
theorem PredecessorsAt342848 : ∀ i, 342848 ≤ i → i < 342912 → goodGap i=true := batchCheck_ok _ 342848 64 (by decide +kernel)
theorem PredecessorsAt342912 : ∀ i, 342912 ≤ i → i < 342976 → goodGap i=true := batchCheck_ok _ 342912 64 (by decide +kernel)
theorem PredecessorsAt342976 : ∀ i, 342976 ≤ i → i < 343040 → goodGap i=true := batchCheck_ok _ 342976 64 (by decide +kernel)
theorem PredecessorsAt343040 : ∀ i, 343040 ≤ i → i < 343104 → goodGap i=true := batchCheck_ok _ 343040 64 (by decide +kernel)
theorem PredecessorsAt343104 : ∀ i, 343104 ≤ i → i < 343168 → goodGap i=true := batchCheck_ok _ 343104 64 (by decide +kernel)
theorem PredecessorsAt343168 : ∀ i, 343168 ≤ i → i < 343232 → goodGap i=true := batchCheck_ok _ 343168 64 (by decide +kernel)
theorem PredecessorsAt343232 : ∀ i, 343232 ≤ i → i < 343296 → goodGap i=true := batchCheck_ok _ 343232 64 (by decide +kernel)
theorem PredecessorsAt343296 : ∀ i, 343296 ≤ i → i < 343360 → goodGap i=true := batchCheck_ok _ 343296 64 (by decide +kernel)
theorem PredecessorsAt343360 : ∀ i, 343360 ≤ i → i < 343424 → goodGap i=true := batchCheck_ok _ 343360 64 (by decide +kernel)
theorem PredecessorsAt343424 : ∀ i, 343424 ≤ i → i < 343488 → goodGap i=true := batchCheck_ok _ 343424 64 (by decide +kernel)
theorem PredecessorsAt343488 : ∀ i, 343488 ≤ i → i < 343552 → goodGap i=true := batchCheck_ok _ 343488 64 (by decide +kernel)
theorem PredecessorsAt343552 : ∀ i, 343552 ≤ i → i < 343616 → goodGap i=true := batchCheck_ok _ 343552 64 (by decide +kernel)
theorem PredecessorsAt343616 : ∀ i, 343616 ≤ i → i < 343680 → goodGap i=true := batchCheck_ok _ 343616 64 (by decide +kernel)
theorem PredecessorsAt343680 : ∀ i, 343680 ≤ i → i < 343744 → goodGap i=true := batchCheck_ok _ 343680 64 (by decide +kernel)
theorem PredecessorsAt343744 : ∀ i, 343744 ≤ i → i < 343808 → goodGap i=true := batchCheck_ok _ 343744 64 (by decide +kernel)
theorem PredecessorsAt343808 : ∀ i, 343808 ≤ i → i < 343872 → goodGap i=true := batchCheck_ok _ 343808 64 (by decide +kernel)
theorem PredecessorsAt343872 : ∀ i, 343872 ≤ i → i < 343936 → goodGap i=true := batchCheck_ok _ 343872 64 (by decide +kernel)
theorem PredecessorsAt343936 : ∀ i, 343936 ≤ i → i < 344000 → goodGap i=true := batchCheck_ok _ 343936 64 (by decide +kernel)
theorem PredecessorsAt344000 : ∀ i, 344000 ≤ i → i < 344064 → goodGap i=true := batchCheck_ok _ 344000 64 (by decide +kernel)
theorem PredecessorsAt342016To342144 : ∀ i, 342016 ≤ i → i < 342144 → goodGap i=true := check_join PredecessorsAt342016 PredecessorsAt342080
theorem PredecessorsAt342144To342272 : ∀ i, 342144 ≤ i → i < 342272 → goodGap i=true := check_join PredecessorsAt342144 PredecessorsAt342208
theorem PredecessorsAt342016To342272 : ∀ i, 342016 ≤ i → i < 342272 → goodGap i=true := check_join PredecessorsAt342016To342144 PredecessorsAt342144To342272
theorem PredecessorsAt342272To342400 : ∀ i, 342272 ≤ i → i < 342400 → goodGap i=true := check_join PredecessorsAt342272 PredecessorsAt342336
theorem PredecessorsAt342400To342528 : ∀ i, 342400 ≤ i → i < 342528 → goodGap i=true := check_join PredecessorsAt342400 PredecessorsAt342464
theorem PredecessorsAt342272To342528 : ∀ i, 342272 ≤ i → i < 342528 → goodGap i=true := check_join PredecessorsAt342272To342400 PredecessorsAt342400To342528
theorem PredecessorsAt342016To342528 : ∀ i, 342016 ≤ i → i < 342528 → goodGap i=true := check_join PredecessorsAt342016To342272 PredecessorsAt342272To342528
theorem PredecessorsAt342528To342656 : ∀ i, 342528 ≤ i → i < 342656 → goodGap i=true := check_join PredecessorsAt342528 PredecessorsAt342592
theorem PredecessorsAt342656To342784 : ∀ i, 342656 ≤ i → i < 342784 → goodGap i=true := check_join PredecessorsAt342656 PredecessorsAt342720
theorem PredecessorsAt342528To342784 : ∀ i, 342528 ≤ i → i < 342784 → goodGap i=true := check_join PredecessorsAt342528To342656 PredecessorsAt342656To342784
theorem PredecessorsAt342784To342912 : ∀ i, 342784 ≤ i → i < 342912 → goodGap i=true := check_join PredecessorsAt342784 PredecessorsAt342848
theorem PredecessorsAt342912To343040 : ∀ i, 342912 ≤ i → i < 343040 → goodGap i=true := check_join PredecessorsAt342912 PredecessorsAt342976
theorem PredecessorsAt342784To343040 : ∀ i, 342784 ≤ i → i < 343040 → goodGap i=true := check_join PredecessorsAt342784To342912 PredecessorsAt342912To343040
theorem PredecessorsAt342528To343040 : ∀ i, 342528 ≤ i → i < 343040 → goodGap i=true := check_join PredecessorsAt342528To342784 PredecessorsAt342784To343040
theorem PredecessorsAt342016To343040 : ∀ i, 342016 ≤ i → i < 343040 → goodGap i=true := check_join PredecessorsAt342016To342528 PredecessorsAt342528To343040
theorem PredecessorsAt343040To343168 : ∀ i, 343040 ≤ i → i < 343168 → goodGap i=true := check_join PredecessorsAt343040 PredecessorsAt343104
theorem PredecessorsAt343168To343296 : ∀ i, 343168 ≤ i → i < 343296 → goodGap i=true := check_join PredecessorsAt343168 PredecessorsAt343232
theorem PredecessorsAt343040To343296 : ∀ i, 343040 ≤ i → i < 343296 → goodGap i=true := check_join PredecessorsAt343040To343168 PredecessorsAt343168To343296
theorem PredecessorsAt343296To343424 : ∀ i, 343296 ≤ i → i < 343424 → goodGap i=true := check_join PredecessorsAt343296 PredecessorsAt343360
theorem PredecessorsAt343424To343552 : ∀ i, 343424 ≤ i → i < 343552 → goodGap i=true := check_join PredecessorsAt343424 PredecessorsAt343488
theorem PredecessorsAt343296To343552 : ∀ i, 343296 ≤ i → i < 343552 → goodGap i=true := check_join PredecessorsAt343296To343424 PredecessorsAt343424To343552
theorem PredecessorsAt343040To343552 : ∀ i, 343040 ≤ i → i < 343552 → goodGap i=true := check_join PredecessorsAt343040To343296 PredecessorsAt343296To343552
theorem PredecessorsAt343552To343680 : ∀ i, 343552 ≤ i → i < 343680 → goodGap i=true := check_join PredecessorsAt343552 PredecessorsAt343616
theorem PredecessorsAt343680To343808 : ∀ i, 343680 ≤ i → i < 343808 → goodGap i=true := check_join PredecessorsAt343680 PredecessorsAt343744
theorem PredecessorsAt343552To343808 : ∀ i, 343552 ≤ i → i < 343808 → goodGap i=true := check_join PredecessorsAt343552To343680 PredecessorsAt343680To343808
theorem PredecessorsAt343808To343936 : ∀ i, 343808 ≤ i → i < 343936 → goodGap i=true := check_join PredecessorsAt343808 PredecessorsAt343872
theorem PredecessorsAt343936To344064 : ∀ i, 343936 ≤ i → i < 344064 → goodGap i=true := check_join PredecessorsAt343936 PredecessorsAt344000
theorem PredecessorsAt343808To344064 : ∀ i, 343808 ≤ i → i < 344064 → goodGap i=true := check_join PredecessorsAt343808To343936 PredecessorsAt343936To344064
theorem PredecessorsAt343552To344064 : ∀ i, 343552 ≤ i → i < 344064 → goodGap i=true := check_join PredecessorsAt343552To343808 PredecessorsAt343808To344064
theorem PredecessorsAt343040To344064 : ∀ i, 343040 ≤ i → i < 344064 → goodGap i=true := check_join PredecessorsAt343040To343552 PredecessorsAt343552To344064
theorem PredecessorsAt342016To344064 : ∀ i, 342016 ≤ i → i < 344064 → goodGap i=true := check_join PredecessorsAt342016To343040 PredecessorsAt343040To344064
end FiroozCount.BaseLookups15
