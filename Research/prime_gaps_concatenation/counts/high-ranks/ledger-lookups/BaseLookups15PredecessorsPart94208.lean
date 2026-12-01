import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt94208 : ∀ i, 94208 ≤ i → i < 94272 → goodGap i=true := batchCheck_ok _ 94208 64 (by decide +kernel)
theorem PredecessorsAt94272 : ∀ i, 94272 ≤ i → i < 94336 → goodGap i=true := batchCheck_ok _ 94272 64 (by decide +kernel)
theorem PredecessorsAt94336 : ∀ i, 94336 ≤ i → i < 94400 → goodGap i=true := batchCheck_ok _ 94336 64 (by decide +kernel)
theorem PredecessorsAt94400 : ∀ i, 94400 ≤ i → i < 94464 → goodGap i=true := batchCheck_ok _ 94400 64 (by decide +kernel)
theorem PredecessorsAt94464 : ∀ i, 94464 ≤ i → i < 94528 → goodGap i=true := batchCheck_ok _ 94464 64 (by decide +kernel)
theorem PredecessorsAt94528 : ∀ i, 94528 ≤ i → i < 94592 → goodGap i=true := batchCheck_ok _ 94528 64 (by decide +kernel)
theorem PredecessorsAt94592 : ∀ i, 94592 ≤ i → i < 94656 → goodGap i=true := batchCheck_ok _ 94592 64 (by decide +kernel)
theorem PredecessorsAt94656 : ∀ i, 94656 ≤ i → i < 94720 → goodGap i=true := batchCheck_ok _ 94656 64 (by decide +kernel)
theorem PredecessorsAt94720 : ∀ i, 94720 ≤ i → i < 94784 → goodGap i=true := batchCheck_ok _ 94720 64 (by decide +kernel)
theorem PredecessorsAt94784 : ∀ i, 94784 ≤ i → i < 94848 → goodGap i=true := batchCheck_ok _ 94784 64 (by decide +kernel)
theorem PredecessorsAt94848 : ∀ i, 94848 ≤ i → i < 94912 → goodGap i=true := batchCheck_ok _ 94848 64 (by decide +kernel)
theorem PredecessorsAt94912 : ∀ i, 94912 ≤ i → i < 94976 → goodGap i=true := batchCheck_ok _ 94912 64 (by decide +kernel)
theorem PredecessorsAt94976 : ∀ i, 94976 ≤ i → i < 95040 → goodGap i=true := batchCheck_ok _ 94976 64 (by decide +kernel)
theorem PredecessorsAt95040 : ∀ i, 95040 ≤ i → i < 95104 → goodGap i=true := batchCheck_ok _ 95040 64 (by decide +kernel)
theorem PredecessorsAt95104 : ∀ i, 95104 ≤ i → i < 95168 → goodGap i=true := batchCheck_ok _ 95104 64 (by decide +kernel)
theorem PredecessorsAt95168 : ∀ i, 95168 ≤ i → i < 95232 → goodGap i=true := batchCheck_ok _ 95168 64 (by decide +kernel)
theorem PredecessorsAt95232 : ∀ i, 95232 ≤ i → i < 95296 → goodGap i=true := batchCheck_ok _ 95232 64 (by decide +kernel)
theorem PredecessorsAt95296 : ∀ i, 95296 ≤ i → i < 95360 → goodGap i=true := batchCheck_ok _ 95296 64 (by decide +kernel)
theorem PredecessorsAt95360 : ∀ i, 95360 ≤ i → i < 95424 → goodGap i=true := batchCheck_ok _ 95360 64 (by decide +kernel)
theorem PredecessorsAt95424 : ∀ i, 95424 ≤ i → i < 95488 → goodGap i=true := batchCheck_ok _ 95424 64 (by decide +kernel)
theorem PredecessorsAt95488 : ∀ i, 95488 ≤ i → i < 95552 → goodGap i=true := batchCheck_ok _ 95488 64 (by decide +kernel)
theorem PredecessorsAt95552 : ∀ i, 95552 ≤ i → i < 95616 → goodGap i=true := batchCheck_ok _ 95552 64 (by decide +kernel)
theorem PredecessorsAt95616 : ∀ i, 95616 ≤ i → i < 95680 → goodGap i=true := batchCheck_ok _ 95616 64 (by decide +kernel)
theorem PredecessorsAt95680 : ∀ i, 95680 ≤ i → i < 95744 → goodGap i=true := batchCheck_ok _ 95680 64 (by decide +kernel)
theorem PredecessorsAt95744 : ∀ i, 95744 ≤ i → i < 95808 → goodGap i=true := batchCheck_ok _ 95744 64 (by decide +kernel)
theorem PredecessorsAt95808 : ∀ i, 95808 ≤ i → i < 95872 → goodGap i=true := batchCheck_ok _ 95808 64 (by decide +kernel)
theorem PredecessorsAt95872 : ∀ i, 95872 ≤ i → i < 95936 → goodGap i=true := batchCheck_ok _ 95872 64 (by decide +kernel)
theorem PredecessorsAt95936 : ∀ i, 95936 ≤ i → i < 96000 → goodGap i=true := batchCheck_ok _ 95936 64 (by decide +kernel)
theorem PredecessorsAt96000 : ∀ i, 96000 ≤ i → i < 96064 → goodGap i=true := batchCheck_ok _ 96000 64 (by decide +kernel)
theorem PredecessorsAt96064 : ∀ i, 96064 ≤ i → i < 96128 → goodGap i=true := batchCheck_ok _ 96064 64 (by decide +kernel)
theorem PredecessorsAt96128 : ∀ i, 96128 ≤ i → i < 96192 → goodGap i=true := batchCheck_ok _ 96128 64 (by decide +kernel)
theorem PredecessorsAt96192 : ∀ i, 96192 ≤ i → i < 96256 → goodGap i=true := batchCheck_ok _ 96192 64 (by decide +kernel)
theorem PredecessorsAt94208To94336 : ∀ i, 94208 ≤ i → i < 94336 → goodGap i=true := check_join PredecessorsAt94208 PredecessorsAt94272
theorem PredecessorsAt94336To94464 : ∀ i, 94336 ≤ i → i < 94464 → goodGap i=true := check_join PredecessorsAt94336 PredecessorsAt94400
theorem PredecessorsAt94208To94464 : ∀ i, 94208 ≤ i → i < 94464 → goodGap i=true := check_join PredecessorsAt94208To94336 PredecessorsAt94336To94464
theorem PredecessorsAt94464To94592 : ∀ i, 94464 ≤ i → i < 94592 → goodGap i=true := check_join PredecessorsAt94464 PredecessorsAt94528
theorem PredecessorsAt94592To94720 : ∀ i, 94592 ≤ i → i < 94720 → goodGap i=true := check_join PredecessorsAt94592 PredecessorsAt94656
theorem PredecessorsAt94464To94720 : ∀ i, 94464 ≤ i → i < 94720 → goodGap i=true := check_join PredecessorsAt94464To94592 PredecessorsAt94592To94720
theorem PredecessorsAt94208To94720 : ∀ i, 94208 ≤ i → i < 94720 → goodGap i=true := check_join PredecessorsAt94208To94464 PredecessorsAt94464To94720
theorem PredecessorsAt94720To94848 : ∀ i, 94720 ≤ i → i < 94848 → goodGap i=true := check_join PredecessorsAt94720 PredecessorsAt94784
theorem PredecessorsAt94848To94976 : ∀ i, 94848 ≤ i → i < 94976 → goodGap i=true := check_join PredecessorsAt94848 PredecessorsAt94912
theorem PredecessorsAt94720To94976 : ∀ i, 94720 ≤ i → i < 94976 → goodGap i=true := check_join PredecessorsAt94720To94848 PredecessorsAt94848To94976
theorem PredecessorsAt94976To95104 : ∀ i, 94976 ≤ i → i < 95104 → goodGap i=true := check_join PredecessorsAt94976 PredecessorsAt95040
theorem PredecessorsAt95104To95232 : ∀ i, 95104 ≤ i → i < 95232 → goodGap i=true := check_join PredecessorsAt95104 PredecessorsAt95168
theorem PredecessorsAt94976To95232 : ∀ i, 94976 ≤ i → i < 95232 → goodGap i=true := check_join PredecessorsAt94976To95104 PredecessorsAt95104To95232
theorem PredecessorsAt94720To95232 : ∀ i, 94720 ≤ i → i < 95232 → goodGap i=true := check_join PredecessorsAt94720To94976 PredecessorsAt94976To95232
theorem PredecessorsAt94208To95232 : ∀ i, 94208 ≤ i → i < 95232 → goodGap i=true := check_join PredecessorsAt94208To94720 PredecessorsAt94720To95232
theorem PredecessorsAt95232To95360 : ∀ i, 95232 ≤ i → i < 95360 → goodGap i=true := check_join PredecessorsAt95232 PredecessorsAt95296
theorem PredecessorsAt95360To95488 : ∀ i, 95360 ≤ i → i < 95488 → goodGap i=true := check_join PredecessorsAt95360 PredecessorsAt95424
theorem PredecessorsAt95232To95488 : ∀ i, 95232 ≤ i → i < 95488 → goodGap i=true := check_join PredecessorsAt95232To95360 PredecessorsAt95360To95488
theorem PredecessorsAt95488To95616 : ∀ i, 95488 ≤ i → i < 95616 → goodGap i=true := check_join PredecessorsAt95488 PredecessorsAt95552
theorem PredecessorsAt95616To95744 : ∀ i, 95616 ≤ i → i < 95744 → goodGap i=true := check_join PredecessorsAt95616 PredecessorsAt95680
theorem PredecessorsAt95488To95744 : ∀ i, 95488 ≤ i → i < 95744 → goodGap i=true := check_join PredecessorsAt95488To95616 PredecessorsAt95616To95744
theorem PredecessorsAt95232To95744 : ∀ i, 95232 ≤ i → i < 95744 → goodGap i=true := check_join PredecessorsAt95232To95488 PredecessorsAt95488To95744
theorem PredecessorsAt95744To95872 : ∀ i, 95744 ≤ i → i < 95872 → goodGap i=true := check_join PredecessorsAt95744 PredecessorsAt95808
theorem PredecessorsAt95872To96000 : ∀ i, 95872 ≤ i → i < 96000 → goodGap i=true := check_join PredecessorsAt95872 PredecessorsAt95936
theorem PredecessorsAt95744To96000 : ∀ i, 95744 ≤ i → i < 96000 → goodGap i=true := check_join PredecessorsAt95744To95872 PredecessorsAt95872To96000
theorem PredecessorsAt96000To96128 : ∀ i, 96000 ≤ i → i < 96128 → goodGap i=true := check_join PredecessorsAt96000 PredecessorsAt96064
theorem PredecessorsAt96128To96256 : ∀ i, 96128 ≤ i → i < 96256 → goodGap i=true := check_join PredecessorsAt96128 PredecessorsAt96192
theorem PredecessorsAt96000To96256 : ∀ i, 96000 ≤ i → i < 96256 → goodGap i=true := check_join PredecessorsAt96000To96128 PredecessorsAt96128To96256
theorem PredecessorsAt95744To96256 : ∀ i, 95744 ≤ i → i < 96256 → goodGap i=true := check_join PredecessorsAt95744To96000 PredecessorsAt96000To96256
theorem PredecessorsAt95232To96256 : ∀ i, 95232 ≤ i → i < 96256 → goodGap i=true := check_join PredecessorsAt95232To95744 PredecessorsAt95744To96256
theorem PredecessorsAt94208To96256 : ∀ i, 94208 ≤ i → i < 96256 → goodGap i=true := check_join PredecessorsAt94208To95232 PredecessorsAt95232To96256
end FiroozCount.BaseLookups15
