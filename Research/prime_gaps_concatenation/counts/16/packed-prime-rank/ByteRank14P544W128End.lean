import WheelByteRanks
import ByteRank14P544W128Proof0
import ByteRank14P544W128Proof32
import ByteRank14P544W128Proof64
import ByteRank14P544W128Proof96
import ByteRank14P544W128Proof128
import ByteRank14P544W128Proof160
import ByteRank14P544W128Proof192
import ByteRank14P544W128Proof224
import ByteRank14P544W128Proof256
import ByteRank14P544W128Proof288
import ByteRank14P544W128Proof320
import ByteRank14P544W128Proof352
import ByteRank14P544W128Proof384
import ByteRank14P544W128Proof416
import ByteRank14P544W128Proof448
import ByteRank14P544W128Proof480
import ByteRank14P544W128Proof512
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ByteRank14P544W128
open Wheel30
theorem interval0To64 : ∀ p,0≤p → p<64 → PageRanks words 128 p := page_join interval0To32 interval32To64
theorem interval64To128 : ∀ p,64≤p → p<128 → PageRanks words 128 p := page_join interval64To96 interval96To128
theorem interval0To128 : ∀ p,0≤p → p<128 → PageRanks words 128 p := page_join interval0To64 interval64To128
theorem interval128To192 : ∀ p,128≤p → p<192 → PageRanks words 128 p := page_join interval128To160 interval160To192
theorem interval192To256 : ∀ p,192≤p → p<256 → PageRanks words 128 p := page_join interval192To224 interval224To256
theorem interval128To256 : ∀ p,128≤p → p<256 → PageRanks words 128 p := page_join interval128To192 interval192To256
theorem interval0To256 : ∀ p,0≤p → p<256 → PageRanks words 128 p := page_join interval0To128 interval128To256
theorem interval256To320 : ∀ p,256≤p → p<320 → PageRanks words 128 p := page_join interval256To288 interval288To320
theorem interval320To384 : ∀ p,320≤p → p<384 → PageRanks words 128 p := page_join interval320To352 interval352To384
theorem interval256To384 : ∀ p,256≤p → p<384 → PageRanks words 128 p := page_join interval256To320 interval320To384
theorem interval384To448 : ∀ p,384≤p → p<448 → PageRanks words 128 p := page_join interval384To416 interval416To448
theorem interval480To544 : ∀ p,480≤p → p<544 → PageRanks words 128 p := page_join interval480To512 interval512To544
theorem interval448To544 : ∀ p,448≤p → p<544 → PageRanks words 128 p := page_join interval448To480 interval480To544
theorem interval384To544 : ∀ p,384≤p → p<544 → PageRanks words 128 p := page_join interval384To448 interval448To544
theorem interval256To544 : ∀ p,256≤p → p<544 → PageRanks words 128 p := page_join interval256To384 interval384To544
theorem interval0To544 : ∀ p,0≤p → p<544 → PageRanks words 128 p := page_join interval0To256 interval256To544
theorem good (n : ℕ) (hn : n≤2088958) : pc n=n.primeCounting :=
  byte_rank_oracle (by decide) interval0To544 n (by omega)
end FiroozCount.ByteRank14P544W128
#print axioms FiroozCount.ByteRank14P544W128.good
