import BaseLookups15RankPart0
import BaseLookups15RankPart64
import BaseLookups15RankPart128
import BaseLookups15RankPart192
import BaseLookups15RankPart256
import BaseLookups15RankPart320
import BaseLookups15RankPart384
import BaseLookups15RankPart448
import BaseLookups15RankPart512
import BaseLookups15RankPart576
import BaseLookups15RankPart640
import BaseLookups15RankPart704
import BaseLookups15RankPart768
import BaseLookups15RankPart832
import BaseLookups15RankPart896
import BaseLookups15RankPart960
import BaseLookups15RankPart1024
import BaseLookups15RankPart1088
import BaseLookups15RankPart1152
import BaseLookups15RankPart1216
import BaseLookups15RankPart1280
import BaseLookups15RankPart1344
import BaseLookups15RankPart1408
import BaseLookups15RankPart1472
import BaseLookups15RankPart1536
import BaseLookups15RankPart1600
import BaseLookups15RankPart1664
import BaseLookups15RankPart1728
import BaseLookups15RankPart1792
import BaseLookups15RankPart1856
import BaseLookups15RankPart1920
import BaseLookups15RankPart1984
import BaseLookups15RankPart2048
import BaseLookups15RankPart2112
import BaseLookups15RankPart2176
import BaseLookups15RankPart2240
import BaseLookups15RankPart2304
import BaseLookups15RankPart2368
import BaseLookups15RankPart2432
import BaseLookups15RankPart2496
import BaseLookups15RankPart2560
import BaseLookups15RankPart2624
import BaseLookups15RankPart2688
import BaseLookups15RankPart2752
import BaseLookups15RankPart2816
import BaseLookups15RankPart2880
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt0To128 : ∀ i, 0 ≤ i → i < 128 → goodRank i=true := check_join RankAt0To64 RankAt64To128
theorem RankAt192To320 : ∀ i, 192 ≤ i → i < 320 → goodRank i=true := check_join RankAt192To256 RankAt256To320
theorem RankAt128To320 : ∀ i, 128 ≤ i → i < 320 → goodRank i=true := check_join RankAt128To192 RankAt192To320
theorem RankAt0To320 : ∀ i, 0 ≤ i → i < 320 → goodRank i=true := check_join RankAt0To128 RankAt128To320
theorem RankAt384To512 : ∀ i, 384 ≤ i → i < 512 → goodRank i=true := check_join RankAt384To448 RankAt448To512
theorem RankAt320To512 : ∀ i, 320 ≤ i → i < 512 → goodRank i=true := check_join RankAt320To384 RankAt384To512
theorem RankAt576To704 : ∀ i, 576 ≤ i → i < 704 → goodRank i=true := check_join RankAt576To640 RankAt640To704
theorem RankAt512To704 : ∀ i, 512 ≤ i → i < 704 → goodRank i=true := check_join RankAt512To576 RankAt576To704
theorem RankAt320To704 : ∀ i, 320 ≤ i → i < 704 → goodRank i=true := check_join RankAt320To512 RankAt512To704
theorem RankAt0To704 : ∀ i, 0 ≤ i → i < 704 → goodRank i=true := check_join RankAt0To320 RankAt320To704
theorem RankAt768To896 : ∀ i, 768 ≤ i → i < 896 → goodRank i=true := check_join RankAt768To832 RankAt832To896
theorem RankAt704To896 : ∀ i, 704 ≤ i → i < 896 → goodRank i=true := check_join RankAt704To768 RankAt768To896
theorem RankAt960To1088 : ∀ i, 960 ≤ i → i < 1088 → goodRank i=true := check_join RankAt960To1024 RankAt1024To1088
theorem RankAt896To1088 : ∀ i, 896 ≤ i → i < 1088 → goodRank i=true := check_join RankAt896To960 RankAt960To1088
theorem RankAt704To1088 : ∀ i, 704 ≤ i → i < 1088 → goodRank i=true := check_join RankAt704To896 RankAt896To1088
theorem RankAt1152To1280 : ∀ i, 1152 ≤ i → i < 1280 → goodRank i=true := check_join RankAt1152To1216 RankAt1216To1280
theorem RankAt1088To1280 : ∀ i, 1088 ≤ i → i < 1280 → goodRank i=true := check_join RankAt1088To1152 RankAt1152To1280
theorem RankAt1344To1472 : ∀ i, 1344 ≤ i → i < 1472 → goodRank i=true := check_join RankAt1344To1408 RankAt1408To1472
theorem RankAt1280To1472 : ∀ i, 1280 ≤ i → i < 1472 → goodRank i=true := check_join RankAt1280To1344 RankAt1344To1472
theorem RankAt1088To1472 : ∀ i, 1088 ≤ i → i < 1472 → goodRank i=true := check_join RankAt1088To1280 RankAt1280To1472
theorem RankAt704To1472 : ∀ i, 704 ≤ i → i < 1472 → goodRank i=true := check_join RankAt704To1088 RankAt1088To1472
theorem RankAt0To1472 : ∀ i, 0 ≤ i → i < 1472 → goodRank i=true := check_join RankAt0To704 RankAt704To1472
theorem RankAt1472To1600 : ∀ i, 1472 ≤ i → i < 1600 → goodRank i=true := check_join RankAt1472To1536 RankAt1536To1600
theorem RankAt1664To1792 : ∀ i, 1664 ≤ i → i < 1792 → goodRank i=true := check_join RankAt1664To1728 RankAt1728To1792
theorem RankAt1600To1792 : ∀ i, 1600 ≤ i → i < 1792 → goodRank i=true := check_join RankAt1600To1664 RankAt1664To1792
theorem RankAt1472To1792 : ∀ i, 1472 ≤ i → i < 1792 → goodRank i=true := check_join RankAt1472To1600 RankAt1600To1792
theorem RankAt1856To1984 : ∀ i, 1856 ≤ i → i < 1984 → goodRank i=true := check_join RankAt1856To1920 RankAt1920To1984
theorem RankAt1792To1984 : ∀ i, 1792 ≤ i → i < 1984 → goodRank i=true := check_join RankAt1792To1856 RankAt1856To1984
theorem RankAt2048To2176 : ∀ i, 2048 ≤ i → i < 2176 → goodRank i=true := check_join RankAt2048To2112 RankAt2112To2176
theorem RankAt1984To2176 : ∀ i, 1984 ≤ i → i < 2176 → goodRank i=true := check_join RankAt1984To2048 RankAt2048To2176
theorem RankAt1792To2176 : ∀ i, 1792 ≤ i → i < 2176 → goodRank i=true := check_join RankAt1792To1984 RankAt1984To2176
theorem RankAt1472To2176 : ∀ i, 1472 ≤ i → i < 2176 → goodRank i=true := check_join RankAt1472To1792 RankAt1792To2176
theorem RankAt2240To2368 : ∀ i, 2240 ≤ i → i < 2368 → goodRank i=true := check_join RankAt2240To2304 RankAt2304To2368
theorem RankAt2176To2368 : ∀ i, 2176 ≤ i → i < 2368 → goodRank i=true := check_join RankAt2176To2240 RankAt2240To2368
theorem RankAt2432To2560 : ∀ i, 2432 ≤ i → i < 2560 → goodRank i=true := check_join RankAt2432To2496 RankAt2496To2560
theorem RankAt2368To2560 : ∀ i, 2368 ≤ i → i < 2560 → goodRank i=true := check_join RankAt2368To2432 RankAt2432To2560
theorem RankAt2176To2560 : ∀ i, 2176 ≤ i → i < 2560 → goodRank i=true := check_join RankAt2176To2368 RankAt2368To2560
theorem RankAt2624To2752 : ∀ i, 2624 ≤ i → i < 2752 → goodRank i=true := check_join RankAt2624To2688 RankAt2688To2752
theorem RankAt2560To2752 : ∀ i, 2560 ≤ i → i < 2752 → goodRank i=true := check_join RankAt2560To2624 RankAt2624To2752
theorem RankAt2816To2897 : ∀ i, 2816 ≤ i → i < 2897 → goodRank i=true := check_join RankAt2816To2880 RankAt2880To2897
theorem RankAt2752To2897 : ∀ i, 2752 ≤ i → i < 2897 → goodRank i=true := check_join RankAt2752To2816 RankAt2816To2897
theorem RankAt2560To2897 : ∀ i, 2560 ≤ i → i < 2897 → goodRank i=true := check_join RankAt2560To2752 RankAt2752To2897
theorem RankAt2176To2897 : ∀ i, 2176 ≤ i → i < 2897 → goodRank i=true := check_join RankAt2176To2560 RankAt2560To2897
theorem RankAt1472To2897 : ∀ i, 1472 ≤ i → i < 2897 → goodRank i=true := check_join RankAt1472To2176 RankAt2176To2897
theorem RankAt0To2897 : ∀ i, 0 ≤ i → i < 2897 → goodRank i=true := check_join RankAt0To1472 RankAt1472To2897
theorem allRank (i : ℕ) (h : i<2897) : goodRank i=true := RankAt0To2897 i (Nat.zero_le _) h
end FiroozCount.BaseLookups15
#print axioms FiroozCount.BaseLookups15.allRank
