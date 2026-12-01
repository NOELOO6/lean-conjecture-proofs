import BaseLookups15PredecessorsPart262144
import BaseLookups15PredecessorsPart264192
import BaseLookups15PredecessorsPart266240
import BaseLookups15PredecessorsPart268288
import BaseLookups15PredecessorsPart270336
import BaseLookups15PredecessorsPart272384
import BaseLookups15PredecessorsPart274432
import BaseLookups15PredecessorsPart276480
import BaseLookups15PredecessorsPart278528
import BaseLookups15PredecessorsPart280576
import BaseLookups15PredecessorsPart282624
import BaseLookups15PredecessorsPart284672
import BaseLookups15PredecessorsPart286720
import BaseLookups15PredecessorsPart288768
import BaseLookups15PredecessorsPart290816
import BaseLookups15PredecessorsPart292864
import BaseLookups15PredecessorsPart294912
import BaseLookups15PredecessorsPart296960
import BaseLookups15PredecessorsPart299008
import BaseLookups15PredecessorsPart301056
import BaseLookups15PredecessorsPart303104
import BaseLookups15PredecessorsPart305152
import BaseLookups15PredecessorsPart307200
import BaseLookups15PredecessorsPart309248
import BaseLookups15PredecessorsPart311296
import BaseLookups15PredecessorsPart313344
import BaseLookups15PredecessorsPart315392
import BaseLookups15PredecessorsPart317440
import BaseLookups15PredecessorsPart319488
import BaseLookups15PredecessorsPart321536
import BaseLookups15PredecessorsPart323584
import BaseLookups15PredecessorsPart325632
import BaseLookups15PredecessorsPart327680
import BaseLookups15PredecessorsPart329728
import BaseLookups15PredecessorsPart331776
import BaseLookups15PredecessorsPart333824
import BaseLookups15PredecessorsPart335872
import BaseLookups15PredecessorsPart337920
import BaseLookups15PredecessorsPart339968
import BaseLookups15PredecessorsPart342016
import BaseLookups15PredecessorsPart344064
import BaseLookups15PredecessorsPart346112
import BaseLookups15PredecessorsPart348160
import BaseLookups15PredecessorsPart350208
import BaseLookups15PredecessorsPart352256
import BaseLookups15PredecessorsPart354304
import BaseLookups15PredecessorsPart356352
import BaseLookups15PredecessorsPart358400
import BaseLookups15PredecessorsPart360448
import BaseLookups15PredecessorsPart362496
import BaseLookups15PredecessorsPart364544
import BaseLookups15PredecessorsPart366592
import BaseLookups15PredecessorsPart368640
import BaseLookups15PredecessorsPart370688
import BaseLookups15PredecessorsPart372736
import BaseLookups15PredecessorsPart374784
import BaseLookups15PredecessorsPart376832
import BaseLookups15PredecessorsPart378880
import BaseLookups15PredecessorsPart380928
import BaseLookups15PredecessorsPart382976
import BaseLookups15PredecessorsPart385024
import BaseLookups15PredecessorsPart387072
import BaseLookups15PredecessorsPart389120
import BaseLookups15PredecessorsPart391168
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt262144To266240 : ∀ i, 262144 ≤ i → i < 266240 → goodGap i=true := check_join PredecessorsAt262144To264192 PredecessorsAt264192To266240
theorem PredecessorsAt266240To270336 : ∀ i, 266240 ≤ i → i < 270336 → goodGap i=true := check_join PredecessorsAt266240To268288 PredecessorsAt268288To270336
theorem PredecessorsAt262144To270336 : ∀ i, 262144 ≤ i → i < 270336 → goodGap i=true := check_join PredecessorsAt262144To266240 PredecessorsAt266240To270336
theorem PredecessorsAt270336To274432 : ∀ i, 270336 ≤ i → i < 274432 → goodGap i=true := check_join PredecessorsAt270336To272384 PredecessorsAt272384To274432
theorem PredecessorsAt274432To278528 : ∀ i, 274432 ≤ i → i < 278528 → goodGap i=true := check_join PredecessorsAt274432To276480 PredecessorsAt276480To278528
theorem PredecessorsAt270336To278528 : ∀ i, 270336 ≤ i → i < 278528 → goodGap i=true := check_join PredecessorsAt270336To274432 PredecessorsAt274432To278528
theorem PredecessorsAt262144To278528 : ∀ i, 262144 ≤ i → i < 278528 → goodGap i=true := check_join PredecessorsAt262144To270336 PredecessorsAt270336To278528
theorem PredecessorsAt278528To282624 : ∀ i, 278528 ≤ i → i < 282624 → goodGap i=true := check_join PredecessorsAt278528To280576 PredecessorsAt280576To282624
theorem PredecessorsAt282624To286720 : ∀ i, 282624 ≤ i → i < 286720 → goodGap i=true := check_join PredecessorsAt282624To284672 PredecessorsAt284672To286720
theorem PredecessorsAt278528To286720 : ∀ i, 278528 ≤ i → i < 286720 → goodGap i=true := check_join PredecessorsAt278528To282624 PredecessorsAt282624To286720
theorem PredecessorsAt286720To290816 : ∀ i, 286720 ≤ i → i < 290816 → goodGap i=true := check_join PredecessorsAt286720To288768 PredecessorsAt288768To290816
theorem PredecessorsAt290816To294912 : ∀ i, 290816 ≤ i → i < 294912 → goodGap i=true := check_join PredecessorsAt290816To292864 PredecessorsAt292864To294912
theorem PredecessorsAt286720To294912 : ∀ i, 286720 ≤ i → i < 294912 → goodGap i=true := check_join PredecessorsAt286720To290816 PredecessorsAt290816To294912
theorem PredecessorsAt278528To294912 : ∀ i, 278528 ≤ i → i < 294912 → goodGap i=true := check_join PredecessorsAt278528To286720 PredecessorsAt286720To294912
theorem PredecessorsAt262144To294912 : ∀ i, 262144 ≤ i → i < 294912 → goodGap i=true := check_join PredecessorsAt262144To278528 PredecessorsAt278528To294912
theorem PredecessorsAt294912To299008 : ∀ i, 294912 ≤ i → i < 299008 → goodGap i=true := check_join PredecessorsAt294912To296960 PredecessorsAt296960To299008
theorem PredecessorsAt299008To303104 : ∀ i, 299008 ≤ i → i < 303104 → goodGap i=true := check_join PredecessorsAt299008To301056 PredecessorsAt301056To303104
theorem PredecessorsAt294912To303104 : ∀ i, 294912 ≤ i → i < 303104 → goodGap i=true := check_join PredecessorsAt294912To299008 PredecessorsAt299008To303104
theorem PredecessorsAt303104To307200 : ∀ i, 303104 ≤ i → i < 307200 → goodGap i=true := check_join PredecessorsAt303104To305152 PredecessorsAt305152To307200
theorem PredecessorsAt307200To311296 : ∀ i, 307200 ≤ i → i < 311296 → goodGap i=true := check_join PredecessorsAt307200To309248 PredecessorsAt309248To311296
theorem PredecessorsAt303104To311296 : ∀ i, 303104 ≤ i → i < 311296 → goodGap i=true := check_join PredecessorsAt303104To307200 PredecessorsAt307200To311296
theorem PredecessorsAt294912To311296 : ∀ i, 294912 ≤ i → i < 311296 → goodGap i=true := check_join PredecessorsAt294912To303104 PredecessorsAt303104To311296
theorem PredecessorsAt311296To315392 : ∀ i, 311296 ≤ i → i < 315392 → goodGap i=true := check_join PredecessorsAt311296To313344 PredecessorsAt313344To315392
theorem PredecessorsAt315392To319488 : ∀ i, 315392 ≤ i → i < 319488 → goodGap i=true := check_join PredecessorsAt315392To317440 PredecessorsAt317440To319488
theorem PredecessorsAt311296To319488 : ∀ i, 311296 ≤ i → i < 319488 → goodGap i=true := check_join PredecessorsAt311296To315392 PredecessorsAt315392To319488
theorem PredecessorsAt319488To323584 : ∀ i, 319488 ≤ i → i < 323584 → goodGap i=true := check_join PredecessorsAt319488To321536 PredecessorsAt321536To323584
theorem PredecessorsAt323584To327680 : ∀ i, 323584 ≤ i → i < 327680 → goodGap i=true := check_join PredecessorsAt323584To325632 PredecessorsAt325632To327680
theorem PredecessorsAt319488To327680 : ∀ i, 319488 ≤ i → i < 327680 → goodGap i=true := check_join PredecessorsAt319488To323584 PredecessorsAt323584To327680
theorem PredecessorsAt311296To327680 : ∀ i, 311296 ≤ i → i < 327680 → goodGap i=true := check_join PredecessorsAt311296To319488 PredecessorsAt319488To327680
theorem PredecessorsAt294912To327680 : ∀ i, 294912 ≤ i → i < 327680 → goodGap i=true := check_join PredecessorsAt294912To311296 PredecessorsAt311296To327680
theorem PredecessorsAt262144To327680 : ∀ i, 262144 ≤ i → i < 327680 → goodGap i=true := check_join PredecessorsAt262144To294912 PredecessorsAt294912To327680
theorem PredecessorsAt327680To331776 : ∀ i, 327680 ≤ i → i < 331776 → goodGap i=true := check_join PredecessorsAt327680To329728 PredecessorsAt329728To331776
theorem PredecessorsAt331776To335872 : ∀ i, 331776 ≤ i → i < 335872 → goodGap i=true := check_join PredecessorsAt331776To333824 PredecessorsAt333824To335872
theorem PredecessorsAt327680To335872 : ∀ i, 327680 ≤ i → i < 335872 → goodGap i=true := check_join PredecessorsAt327680To331776 PredecessorsAt331776To335872
theorem PredecessorsAt335872To339968 : ∀ i, 335872 ≤ i → i < 339968 → goodGap i=true := check_join PredecessorsAt335872To337920 PredecessorsAt337920To339968
theorem PredecessorsAt339968To344064 : ∀ i, 339968 ≤ i → i < 344064 → goodGap i=true := check_join PredecessorsAt339968To342016 PredecessorsAt342016To344064
theorem PredecessorsAt335872To344064 : ∀ i, 335872 ≤ i → i < 344064 → goodGap i=true := check_join PredecessorsAt335872To339968 PredecessorsAt339968To344064
theorem PredecessorsAt327680To344064 : ∀ i, 327680 ≤ i → i < 344064 → goodGap i=true := check_join PredecessorsAt327680To335872 PredecessorsAt335872To344064
theorem PredecessorsAt344064To348160 : ∀ i, 344064 ≤ i → i < 348160 → goodGap i=true := check_join PredecessorsAt344064To346112 PredecessorsAt346112To348160
theorem PredecessorsAt348160To352256 : ∀ i, 348160 ≤ i → i < 352256 → goodGap i=true := check_join PredecessorsAt348160To350208 PredecessorsAt350208To352256
theorem PredecessorsAt344064To352256 : ∀ i, 344064 ≤ i → i < 352256 → goodGap i=true := check_join PredecessorsAt344064To348160 PredecessorsAt348160To352256
theorem PredecessorsAt352256To356352 : ∀ i, 352256 ≤ i → i < 356352 → goodGap i=true := check_join PredecessorsAt352256To354304 PredecessorsAt354304To356352
theorem PredecessorsAt356352To360448 : ∀ i, 356352 ≤ i → i < 360448 → goodGap i=true := check_join PredecessorsAt356352To358400 PredecessorsAt358400To360448
theorem PredecessorsAt352256To360448 : ∀ i, 352256 ≤ i → i < 360448 → goodGap i=true := check_join PredecessorsAt352256To356352 PredecessorsAt356352To360448
theorem PredecessorsAt344064To360448 : ∀ i, 344064 ≤ i → i < 360448 → goodGap i=true := check_join PredecessorsAt344064To352256 PredecessorsAt352256To360448
theorem PredecessorsAt327680To360448 : ∀ i, 327680 ≤ i → i < 360448 → goodGap i=true := check_join PredecessorsAt327680To344064 PredecessorsAt344064To360448
theorem PredecessorsAt360448To364544 : ∀ i, 360448 ≤ i → i < 364544 → goodGap i=true := check_join PredecessorsAt360448To362496 PredecessorsAt362496To364544
theorem PredecessorsAt364544To368640 : ∀ i, 364544 ≤ i → i < 368640 → goodGap i=true := check_join PredecessorsAt364544To366592 PredecessorsAt366592To368640
theorem PredecessorsAt360448To368640 : ∀ i, 360448 ≤ i → i < 368640 → goodGap i=true := check_join PredecessorsAt360448To364544 PredecessorsAt364544To368640
theorem PredecessorsAt368640To372736 : ∀ i, 368640 ≤ i → i < 372736 → goodGap i=true := check_join PredecessorsAt368640To370688 PredecessorsAt370688To372736
theorem PredecessorsAt372736To376832 : ∀ i, 372736 ≤ i → i < 376832 → goodGap i=true := check_join PredecessorsAt372736To374784 PredecessorsAt374784To376832
theorem PredecessorsAt368640To376832 : ∀ i, 368640 ≤ i → i < 376832 → goodGap i=true := check_join PredecessorsAt368640To372736 PredecessorsAt372736To376832
theorem PredecessorsAt360448To376832 : ∀ i, 360448 ≤ i → i < 376832 → goodGap i=true := check_join PredecessorsAt360448To368640 PredecessorsAt368640To376832
theorem PredecessorsAt376832To380928 : ∀ i, 376832 ≤ i → i < 380928 → goodGap i=true := check_join PredecessorsAt376832To378880 PredecessorsAt378880To380928
theorem PredecessorsAt380928To385024 : ∀ i, 380928 ≤ i → i < 385024 → goodGap i=true := check_join PredecessorsAt380928To382976 PredecessorsAt382976To385024
theorem PredecessorsAt376832To385024 : ∀ i, 376832 ≤ i → i < 385024 → goodGap i=true := check_join PredecessorsAt376832To380928 PredecessorsAt380928To385024
theorem PredecessorsAt385024To389120 : ∀ i, 385024 ≤ i → i < 389120 → goodGap i=true := check_join PredecessorsAt385024To387072 PredecessorsAt387072To389120
theorem PredecessorsAt389120To393216 : ∀ i, 389120 ≤ i → i < 393216 → goodGap i=true := check_join PredecessorsAt389120To391168 PredecessorsAt391168To393216
theorem PredecessorsAt385024To393216 : ∀ i, 385024 ≤ i → i < 393216 → goodGap i=true := check_join PredecessorsAt385024To389120 PredecessorsAt389120To393216
theorem PredecessorsAt376832To393216 : ∀ i, 376832 ≤ i → i < 393216 → goodGap i=true := check_join PredecessorsAt376832To385024 PredecessorsAt385024To393216
theorem PredecessorsAt360448To393216 : ∀ i, 360448 ≤ i → i < 393216 → goodGap i=true := check_join PredecessorsAt360448To376832 PredecessorsAt376832To393216
theorem PredecessorsAt327680To393216 : ∀ i, 327680 ≤ i → i < 393216 → goodGap i=true := check_join PredecessorsAt327680To360448 PredecessorsAt360448To393216
theorem PredecessorsAt262144To393216 : ∀ i, 262144 ≤ i → i < 393216 → goodGap i=true := check_join PredecessorsAt262144To327680 PredecessorsAt327680To393216
end FiroozCount.BaseLookups15
