import BaseLookups15PredecessorsPart0
import BaseLookups15PredecessorsPart2048
import BaseLookups15PredecessorsPart4096
import BaseLookups15PredecessorsPart6144
import BaseLookups15PredecessorsPart8192
import BaseLookups15PredecessorsPart10240
import BaseLookups15PredecessorsPart12288
import BaseLookups15PredecessorsPart14336
import BaseLookups15PredecessorsPart16384
import BaseLookups15PredecessorsPart18432
import BaseLookups15PredecessorsPart20480
import BaseLookups15PredecessorsPart22528
import BaseLookups15PredecessorsPart24576
import BaseLookups15PredecessorsPart26624
import BaseLookups15PredecessorsPart28672
import BaseLookups15PredecessorsPart30720
import BaseLookups15PredecessorsPart32768
import BaseLookups15PredecessorsPart34816
import BaseLookups15PredecessorsPart36864
import BaseLookups15PredecessorsPart38912
import BaseLookups15PredecessorsPart40960
import BaseLookups15PredecessorsPart43008
import BaseLookups15PredecessorsPart45056
import BaseLookups15PredecessorsPart47104
import BaseLookups15PredecessorsPart49152
import BaseLookups15PredecessorsPart51200
import BaseLookups15PredecessorsPart53248
import BaseLookups15PredecessorsPart55296
import BaseLookups15PredecessorsPart57344
import BaseLookups15PredecessorsPart59392
import BaseLookups15PredecessorsPart61440
import BaseLookups15PredecessorsPart63488
import BaseLookups15PredecessorsPart65536
import BaseLookups15PredecessorsPart67584
import BaseLookups15PredecessorsPart69632
import BaseLookups15PredecessorsPart71680
import BaseLookups15PredecessorsPart73728
import BaseLookups15PredecessorsPart75776
import BaseLookups15PredecessorsPart77824
import BaseLookups15PredecessorsPart79872
import BaseLookups15PredecessorsPart81920
import BaseLookups15PredecessorsPart83968
import BaseLookups15PredecessorsPart86016
import BaseLookups15PredecessorsPart88064
import BaseLookups15PredecessorsPart90112
import BaseLookups15PredecessorsPart92160
import BaseLookups15PredecessorsPart94208
import BaseLookups15PredecessorsPart96256
import BaseLookups15PredecessorsPart98304
import BaseLookups15PredecessorsPart100352
import BaseLookups15PredecessorsPart102400
import BaseLookups15PredecessorsPart104448
import BaseLookups15PredecessorsPart106496
import BaseLookups15PredecessorsPart108544
import BaseLookups15PredecessorsPart110592
import BaseLookups15PredecessorsPart112640
import BaseLookups15PredecessorsPart114688
import BaseLookups15PredecessorsPart116736
import BaseLookups15PredecessorsPart118784
import BaseLookups15PredecessorsPart120832
import BaseLookups15PredecessorsPart122880
import BaseLookups15PredecessorsPart124928
import BaseLookups15PredecessorsPart126976
import BaseLookups15PredecessorsPart129024
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt0To4096 : ∀ i, 0 ≤ i → i < 4096 → goodGap i=true := check_join PredecessorsAt0To2048 PredecessorsAt2048To4096
theorem PredecessorsAt4096To8192 : ∀ i, 4096 ≤ i → i < 8192 → goodGap i=true := check_join PredecessorsAt4096To6144 PredecessorsAt6144To8192
theorem PredecessorsAt0To8192 : ∀ i, 0 ≤ i → i < 8192 → goodGap i=true := check_join PredecessorsAt0To4096 PredecessorsAt4096To8192
theorem PredecessorsAt8192To12288 : ∀ i, 8192 ≤ i → i < 12288 → goodGap i=true := check_join PredecessorsAt8192To10240 PredecessorsAt10240To12288
theorem PredecessorsAt12288To16384 : ∀ i, 12288 ≤ i → i < 16384 → goodGap i=true := check_join PredecessorsAt12288To14336 PredecessorsAt14336To16384
theorem PredecessorsAt8192To16384 : ∀ i, 8192 ≤ i → i < 16384 → goodGap i=true := check_join PredecessorsAt8192To12288 PredecessorsAt12288To16384
theorem PredecessorsAt0To16384 : ∀ i, 0 ≤ i → i < 16384 → goodGap i=true := check_join PredecessorsAt0To8192 PredecessorsAt8192To16384
theorem PredecessorsAt16384To20480 : ∀ i, 16384 ≤ i → i < 20480 → goodGap i=true := check_join PredecessorsAt16384To18432 PredecessorsAt18432To20480
theorem PredecessorsAt20480To24576 : ∀ i, 20480 ≤ i → i < 24576 → goodGap i=true := check_join PredecessorsAt20480To22528 PredecessorsAt22528To24576
theorem PredecessorsAt16384To24576 : ∀ i, 16384 ≤ i → i < 24576 → goodGap i=true := check_join PredecessorsAt16384To20480 PredecessorsAt20480To24576
theorem PredecessorsAt24576To28672 : ∀ i, 24576 ≤ i → i < 28672 → goodGap i=true := check_join PredecessorsAt24576To26624 PredecessorsAt26624To28672
theorem PredecessorsAt28672To32768 : ∀ i, 28672 ≤ i → i < 32768 → goodGap i=true := check_join PredecessorsAt28672To30720 PredecessorsAt30720To32768
theorem PredecessorsAt24576To32768 : ∀ i, 24576 ≤ i → i < 32768 → goodGap i=true := check_join PredecessorsAt24576To28672 PredecessorsAt28672To32768
theorem PredecessorsAt16384To32768 : ∀ i, 16384 ≤ i → i < 32768 → goodGap i=true := check_join PredecessorsAt16384To24576 PredecessorsAt24576To32768
theorem PredecessorsAt0To32768 : ∀ i, 0 ≤ i → i < 32768 → goodGap i=true := check_join PredecessorsAt0To16384 PredecessorsAt16384To32768
theorem PredecessorsAt32768To36864 : ∀ i, 32768 ≤ i → i < 36864 → goodGap i=true := check_join PredecessorsAt32768To34816 PredecessorsAt34816To36864
theorem PredecessorsAt36864To40960 : ∀ i, 36864 ≤ i → i < 40960 → goodGap i=true := check_join PredecessorsAt36864To38912 PredecessorsAt38912To40960
theorem PredecessorsAt32768To40960 : ∀ i, 32768 ≤ i → i < 40960 → goodGap i=true := check_join PredecessorsAt32768To36864 PredecessorsAt36864To40960
theorem PredecessorsAt40960To45056 : ∀ i, 40960 ≤ i → i < 45056 → goodGap i=true := check_join PredecessorsAt40960To43008 PredecessorsAt43008To45056
theorem PredecessorsAt45056To49152 : ∀ i, 45056 ≤ i → i < 49152 → goodGap i=true := check_join PredecessorsAt45056To47104 PredecessorsAt47104To49152
theorem PredecessorsAt40960To49152 : ∀ i, 40960 ≤ i → i < 49152 → goodGap i=true := check_join PredecessorsAt40960To45056 PredecessorsAt45056To49152
theorem PredecessorsAt32768To49152 : ∀ i, 32768 ≤ i → i < 49152 → goodGap i=true := check_join PredecessorsAt32768To40960 PredecessorsAt40960To49152
theorem PredecessorsAt49152To53248 : ∀ i, 49152 ≤ i → i < 53248 → goodGap i=true := check_join PredecessorsAt49152To51200 PredecessorsAt51200To53248
theorem PredecessorsAt53248To57344 : ∀ i, 53248 ≤ i → i < 57344 → goodGap i=true := check_join PredecessorsAt53248To55296 PredecessorsAt55296To57344
theorem PredecessorsAt49152To57344 : ∀ i, 49152 ≤ i → i < 57344 → goodGap i=true := check_join PredecessorsAt49152To53248 PredecessorsAt53248To57344
theorem PredecessorsAt57344To61440 : ∀ i, 57344 ≤ i → i < 61440 → goodGap i=true := check_join PredecessorsAt57344To59392 PredecessorsAt59392To61440
theorem PredecessorsAt61440To65536 : ∀ i, 61440 ≤ i → i < 65536 → goodGap i=true := check_join PredecessorsAt61440To63488 PredecessorsAt63488To65536
theorem PredecessorsAt57344To65536 : ∀ i, 57344 ≤ i → i < 65536 → goodGap i=true := check_join PredecessorsAt57344To61440 PredecessorsAt61440To65536
theorem PredecessorsAt49152To65536 : ∀ i, 49152 ≤ i → i < 65536 → goodGap i=true := check_join PredecessorsAt49152To57344 PredecessorsAt57344To65536
theorem PredecessorsAt32768To65536 : ∀ i, 32768 ≤ i → i < 65536 → goodGap i=true := check_join PredecessorsAt32768To49152 PredecessorsAt49152To65536
theorem PredecessorsAt0To65536 : ∀ i, 0 ≤ i → i < 65536 → goodGap i=true := check_join PredecessorsAt0To32768 PredecessorsAt32768To65536
theorem PredecessorsAt65536To69632 : ∀ i, 65536 ≤ i → i < 69632 → goodGap i=true := check_join PredecessorsAt65536To67584 PredecessorsAt67584To69632
theorem PredecessorsAt69632To73728 : ∀ i, 69632 ≤ i → i < 73728 → goodGap i=true := check_join PredecessorsAt69632To71680 PredecessorsAt71680To73728
theorem PredecessorsAt65536To73728 : ∀ i, 65536 ≤ i → i < 73728 → goodGap i=true := check_join PredecessorsAt65536To69632 PredecessorsAt69632To73728
theorem PredecessorsAt73728To77824 : ∀ i, 73728 ≤ i → i < 77824 → goodGap i=true := check_join PredecessorsAt73728To75776 PredecessorsAt75776To77824
theorem PredecessorsAt77824To81920 : ∀ i, 77824 ≤ i → i < 81920 → goodGap i=true := check_join PredecessorsAt77824To79872 PredecessorsAt79872To81920
theorem PredecessorsAt73728To81920 : ∀ i, 73728 ≤ i → i < 81920 → goodGap i=true := check_join PredecessorsAt73728To77824 PredecessorsAt77824To81920
theorem PredecessorsAt65536To81920 : ∀ i, 65536 ≤ i → i < 81920 → goodGap i=true := check_join PredecessorsAt65536To73728 PredecessorsAt73728To81920
theorem PredecessorsAt81920To86016 : ∀ i, 81920 ≤ i → i < 86016 → goodGap i=true := check_join PredecessorsAt81920To83968 PredecessorsAt83968To86016
theorem PredecessorsAt86016To90112 : ∀ i, 86016 ≤ i → i < 90112 → goodGap i=true := check_join PredecessorsAt86016To88064 PredecessorsAt88064To90112
theorem PredecessorsAt81920To90112 : ∀ i, 81920 ≤ i → i < 90112 → goodGap i=true := check_join PredecessorsAt81920To86016 PredecessorsAt86016To90112
theorem PredecessorsAt90112To94208 : ∀ i, 90112 ≤ i → i < 94208 → goodGap i=true := check_join PredecessorsAt90112To92160 PredecessorsAt92160To94208
theorem PredecessorsAt94208To98304 : ∀ i, 94208 ≤ i → i < 98304 → goodGap i=true := check_join PredecessorsAt94208To96256 PredecessorsAt96256To98304
theorem PredecessorsAt90112To98304 : ∀ i, 90112 ≤ i → i < 98304 → goodGap i=true := check_join PredecessorsAt90112To94208 PredecessorsAt94208To98304
theorem PredecessorsAt81920To98304 : ∀ i, 81920 ≤ i → i < 98304 → goodGap i=true := check_join PredecessorsAt81920To90112 PredecessorsAt90112To98304
theorem PredecessorsAt65536To98304 : ∀ i, 65536 ≤ i → i < 98304 → goodGap i=true := check_join PredecessorsAt65536To81920 PredecessorsAt81920To98304
theorem PredecessorsAt98304To102400 : ∀ i, 98304 ≤ i → i < 102400 → goodGap i=true := check_join PredecessorsAt98304To100352 PredecessorsAt100352To102400
theorem PredecessorsAt102400To106496 : ∀ i, 102400 ≤ i → i < 106496 → goodGap i=true := check_join PredecessorsAt102400To104448 PredecessorsAt104448To106496
theorem PredecessorsAt98304To106496 : ∀ i, 98304 ≤ i → i < 106496 → goodGap i=true := check_join PredecessorsAt98304To102400 PredecessorsAt102400To106496
theorem PredecessorsAt106496To110592 : ∀ i, 106496 ≤ i → i < 110592 → goodGap i=true := check_join PredecessorsAt106496To108544 PredecessorsAt108544To110592
theorem PredecessorsAt110592To114688 : ∀ i, 110592 ≤ i → i < 114688 → goodGap i=true := check_join PredecessorsAt110592To112640 PredecessorsAt112640To114688
theorem PredecessorsAt106496To114688 : ∀ i, 106496 ≤ i → i < 114688 → goodGap i=true := check_join PredecessorsAt106496To110592 PredecessorsAt110592To114688
theorem PredecessorsAt98304To114688 : ∀ i, 98304 ≤ i → i < 114688 → goodGap i=true := check_join PredecessorsAt98304To106496 PredecessorsAt106496To114688
theorem PredecessorsAt114688To118784 : ∀ i, 114688 ≤ i → i < 118784 → goodGap i=true := check_join PredecessorsAt114688To116736 PredecessorsAt116736To118784
theorem PredecessorsAt118784To122880 : ∀ i, 118784 ≤ i → i < 122880 → goodGap i=true := check_join PredecessorsAt118784To120832 PredecessorsAt120832To122880
theorem PredecessorsAt114688To122880 : ∀ i, 114688 ≤ i → i < 122880 → goodGap i=true := check_join PredecessorsAt114688To118784 PredecessorsAt118784To122880
theorem PredecessorsAt122880To126976 : ∀ i, 122880 ≤ i → i < 126976 → goodGap i=true := check_join PredecessorsAt122880To124928 PredecessorsAt124928To126976
theorem PredecessorsAt126976To131072 : ∀ i, 126976 ≤ i → i < 131072 → goodGap i=true := check_join PredecessorsAt126976To129024 PredecessorsAt129024To131072
theorem PredecessorsAt122880To131072 : ∀ i, 122880 ≤ i → i < 131072 → goodGap i=true := check_join PredecessorsAt122880To126976 PredecessorsAt126976To131072
theorem PredecessorsAt114688To131072 : ∀ i, 114688 ≤ i → i < 131072 → goodGap i=true := check_join PredecessorsAt114688To122880 PredecessorsAt122880To131072
theorem PredecessorsAt98304To131072 : ∀ i, 98304 ≤ i → i < 131072 → goodGap i=true := check_join PredecessorsAt98304To114688 PredecessorsAt114688To131072
theorem PredecessorsAt65536To131072 : ∀ i, 65536 ≤ i → i < 131072 → goodGap i=true := check_join PredecessorsAt65536To98304 PredecessorsAt98304To131072
theorem PredecessorsAt0To131072 : ∀ i, 0 ≤ i → i < 131072 → goodGap i=true := check_join PredecessorsAt0To65536 PredecessorsAt65536To131072
end FiroozCount.BaseLookups15
