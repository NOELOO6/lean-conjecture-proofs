import BaseLookups15PredecessorsPart131072
import BaseLookups15PredecessorsPart133120
import BaseLookups15PredecessorsPart135168
import BaseLookups15PredecessorsPart137216
import BaseLookups15PredecessorsPart139264
import BaseLookups15PredecessorsPart141312
import BaseLookups15PredecessorsPart143360
import BaseLookups15PredecessorsPart145408
import BaseLookups15PredecessorsPart147456
import BaseLookups15PredecessorsPart149504
import BaseLookups15PredecessorsPart151552
import BaseLookups15PredecessorsPart153600
import BaseLookups15PredecessorsPart155648
import BaseLookups15PredecessorsPart157696
import BaseLookups15PredecessorsPart159744
import BaseLookups15PredecessorsPart161792
import BaseLookups15PredecessorsPart163840
import BaseLookups15PredecessorsPart165888
import BaseLookups15PredecessorsPart167936
import BaseLookups15PredecessorsPart169984
import BaseLookups15PredecessorsPart172032
import BaseLookups15PredecessorsPart174080
import BaseLookups15PredecessorsPart176128
import BaseLookups15PredecessorsPart178176
import BaseLookups15PredecessorsPart180224
import BaseLookups15PredecessorsPart182272
import BaseLookups15PredecessorsPart184320
import BaseLookups15PredecessorsPart186368
import BaseLookups15PredecessorsPart188416
import BaseLookups15PredecessorsPart190464
import BaseLookups15PredecessorsPart192512
import BaseLookups15PredecessorsPart194560
import BaseLookups15PredecessorsPart196608
import BaseLookups15PredecessorsPart198656
import BaseLookups15PredecessorsPart200704
import BaseLookups15PredecessorsPart202752
import BaseLookups15PredecessorsPart204800
import BaseLookups15PredecessorsPart206848
import BaseLookups15PredecessorsPart208896
import BaseLookups15PredecessorsPart210944
import BaseLookups15PredecessorsPart212992
import BaseLookups15PredecessorsPart215040
import BaseLookups15PredecessorsPart217088
import BaseLookups15PredecessorsPart219136
import BaseLookups15PredecessorsPart221184
import BaseLookups15PredecessorsPart223232
import BaseLookups15PredecessorsPart225280
import BaseLookups15PredecessorsPart227328
import BaseLookups15PredecessorsPart229376
import BaseLookups15PredecessorsPart231424
import BaseLookups15PredecessorsPart233472
import BaseLookups15PredecessorsPart235520
import BaseLookups15PredecessorsPart237568
import BaseLookups15PredecessorsPart239616
import BaseLookups15PredecessorsPart241664
import BaseLookups15PredecessorsPart243712
import BaseLookups15PredecessorsPart245760
import BaseLookups15PredecessorsPart247808
import BaseLookups15PredecessorsPart249856
import BaseLookups15PredecessorsPart251904
import BaseLookups15PredecessorsPart253952
import BaseLookups15PredecessorsPart256000
import BaseLookups15PredecessorsPart258048
import BaseLookups15PredecessorsPart260096
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt131072To135168 : ∀ i, 131072 ≤ i → i < 135168 → goodGap i=true := check_join PredecessorsAt131072To133120 PredecessorsAt133120To135168
theorem PredecessorsAt135168To139264 : ∀ i, 135168 ≤ i → i < 139264 → goodGap i=true := check_join PredecessorsAt135168To137216 PredecessorsAt137216To139264
theorem PredecessorsAt131072To139264 : ∀ i, 131072 ≤ i → i < 139264 → goodGap i=true := check_join PredecessorsAt131072To135168 PredecessorsAt135168To139264
theorem PredecessorsAt139264To143360 : ∀ i, 139264 ≤ i → i < 143360 → goodGap i=true := check_join PredecessorsAt139264To141312 PredecessorsAt141312To143360
theorem PredecessorsAt143360To147456 : ∀ i, 143360 ≤ i → i < 147456 → goodGap i=true := check_join PredecessorsAt143360To145408 PredecessorsAt145408To147456
theorem PredecessorsAt139264To147456 : ∀ i, 139264 ≤ i → i < 147456 → goodGap i=true := check_join PredecessorsAt139264To143360 PredecessorsAt143360To147456
theorem PredecessorsAt131072To147456 : ∀ i, 131072 ≤ i → i < 147456 → goodGap i=true := check_join PredecessorsAt131072To139264 PredecessorsAt139264To147456
theorem PredecessorsAt147456To151552 : ∀ i, 147456 ≤ i → i < 151552 → goodGap i=true := check_join PredecessorsAt147456To149504 PredecessorsAt149504To151552
theorem PredecessorsAt151552To155648 : ∀ i, 151552 ≤ i → i < 155648 → goodGap i=true := check_join PredecessorsAt151552To153600 PredecessorsAt153600To155648
theorem PredecessorsAt147456To155648 : ∀ i, 147456 ≤ i → i < 155648 → goodGap i=true := check_join PredecessorsAt147456To151552 PredecessorsAt151552To155648
theorem PredecessorsAt155648To159744 : ∀ i, 155648 ≤ i → i < 159744 → goodGap i=true := check_join PredecessorsAt155648To157696 PredecessorsAt157696To159744
theorem PredecessorsAt159744To163840 : ∀ i, 159744 ≤ i → i < 163840 → goodGap i=true := check_join PredecessorsAt159744To161792 PredecessorsAt161792To163840
theorem PredecessorsAt155648To163840 : ∀ i, 155648 ≤ i → i < 163840 → goodGap i=true := check_join PredecessorsAt155648To159744 PredecessorsAt159744To163840
theorem PredecessorsAt147456To163840 : ∀ i, 147456 ≤ i → i < 163840 → goodGap i=true := check_join PredecessorsAt147456To155648 PredecessorsAt155648To163840
theorem PredecessorsAt131072To163840 : ∀ i, 131072 ≤ i → i < 163840 → goodGap i=true := check_join PredecessorsAt131072To147456 PredecessorsAt147456To163840
theorem PredecessorsAt163840To167936 : ∀ i, 163840 ≤ i → i < 167936 → goodGap i=true := check_join PredecessorsAt163840To165888 PredecessorsAt165888To167936
theorem PredecessorsAt167936To172032 : ∀ i, 167936 ≤ i → i < 172032 → goodGap i=true := check_join PredecessorsAt167936To169984 PredecessorsAt169984To172032
theorem PredecessorsAt163840To172032 : ∀ i, 163840 ≤ i → i < 172032 → goodGap i=true := check_join PredecessorsAt163840To167936 PredecessorsAt167936To172032
theorem PredecessorsAt172032To176128 : ∀ i, 172032 ≤ i → i < 176128 → goodGap i=true := check_join PredecessorsAt172032To174080 PredecessorsAt174080To176128
theorem PredecessorsAt176128To180224 : ∀ i, 176128 ≤ i → i < 180224 → goodGap i=true := check_join PredecessorsAt176128To178176 PredecessorsAt178176To180224
theorem PredecessorsAt172032To180224 : ∀ i, 172032 ≤ i → i < 180224 → goodGap i=true := check_join PredecessorsAt172032To176128 PredecessorsAt176128To180224
theorem PredecessorsAt163840To180224 : ∀ i, 163840 ≤ i → i < 180224 → goodGap i=true := check_join PredecessorsAt163840To172032 PredecessorsAt172032To180224
theorem PredecessorsAt180224To184320 : ∀ i, 180224 ≤ i → i < 184320 → goodGap i=true := check_join PredecessorsAt180224To182272 PredecessorsAt182272To184320
theorem PredecessorsAt184320To188416 : ∀ i, 184320 ≤ i → i < 188416 → goodGap i=true := check_join PredecessorsAt184320To186368 PredecessorsAt186368To188416
theorem PredecessorsAt180224To188416 : ∀ i, 180224 ≤ i → i < 188416 → goodGap i=true := check_join PredecessorsAt180224To184320 PredecessorsAt184320To188416
theorem PredecessorsAt188416To192512 : ∀ i, 188416 ≤ i → i < 192512 → goodGap i=true := check_join PredecessorsAt188416To190464 PredecessorsAt190464To192512
theorem PredecessorsAt192512To196608 : ∀ i, 192512 ≤ i → i < 196608 → goodGap i=true := check_join PredecessorsAt192512To194560 PredecessorsAt194560To196608
theorem PredecessorsAt188416To196608 : ∀ i, 188416 ≤ i → i < 196608 → goodGap i=true := check_join PredecessorsAt188416To192512 PredecessorsAt192512To196608
theorem PredecessorsAt180224To196608 : ∀ i, 180224 ≤ i → i < 196608 → goodGap i=true := check_join PredecessorsAt180224To188416 PredecessorsAt188416To196608
theorem PredecessorsAt163840To196608 : ∀ i, 163840 ≤ i → i < 196608 → goodGap i=true := check_join PredecessorsAt163840To180224 PredecessorsAt180224To196608
theorem PredecessorsAt131072To196608 : ∀ i, 131072 ≤ i → i < 196608 → goodGap i=true := check_join PredecessorsAt131072To163840 PredecessorsAt163840To196608
theorem PredecessorsAt196608To200704 : ∀ i, 196608 ≤ i → i < 200704 → goodGap i=true := check_join PredecessorsAt196608To198656 PredecessorsAt198656To200704
theorem PredecessorsAt200704To204800 : ∀ i, 200704 ≤ i → i < 204800 → goodGap i=true := check_join PredecessorsAt200704To202752 PredecessorsAt202752To204800
theorem PredecessorsAt196608To204800 : ∀ i, 196608 ≤ i → i < 204800 → goodGap i=true := check_join PredecessorsAt196608To200704 PredecessorsAt200704To204800
theorem PredecessorsAt204800To208896 : ∀ i, 204800 ≤ i → i < 208896 → goodGap i=true := check_join PredecessorsAt204800To206848 PredecessorsAt206848To208896
theorem PredecessorsAt208896To212992 : ∀ i, 208896 ≤ i → i < 212992 → goodGap i=true := check_join PredecessorsAt208896To210944 PredecessorsAt210944To212992
theorem PredecessorsAt204800To212992 : ∀ i, 204800 ≤ i → i < 212992 → goodGap i=true := check_join PredecessorsAt204800To208896 PredecessorsAt208896To212992
theorem PredecessorsAt196608To212992 : ∀ i, 196608 ≤ i → i < 212992 → goodGap i=true := check_join PredecessorsAt196608To204800 PredecessorsAt204800To212992
theorem PredecessorsAt212992To217088 : ∀ i, 212992 ≤ i → i < 217088 → goodGap i=true := check_join PredecessorsAt212992To215040 PredecessorsAt215040To217088
theorem PredecessorsAt217088To221184 : ∀ i, 217088 ≤ i → i < 221184 → goodGap i=true := check_join PredecessorsAt217088To219136 PredecessorsAt219136To221184
theorem PredecessorsAt212992To221184 : ∀ i, 212992 ≤ i → i < 221184 → goodGap i=true := check_join PredecessorsAt212992To217088 PredecessorsAt217088To221184
theorem PredecessorsAt221184To225280 : ∀ i, 221184 ≤ i → i < 225280 → goodGap i=true := check_join PredecessorsAt221184To223232 PredecessorsAt223232To225280
theorem PredecessorsAt225280To229376 : ∀ i, 225280 ≤ i → i < 229376 → goodGap i=true := check_join PredecessorsAt225280To227328 PredecessorsAt227328To229376
theorem PredecessorsAt221184To229376 : ∀ i, 221184 ≤ i → i < 229376 → goodGap i=true := check_join PredecessorsAt221184To225280 PredecessorsAt225280To229376
theorem PredecessorsAt212992To229376 : ∀ i, 212992 ≤ i → i < 229376 → goodGap i=true := check_join PredecessorsAt212992To221184 PredecessorsAt221184To229376
theorem PredecessorsAt196608To229376 : ∀ i, 196608 ≤ i → i < 229376 → goodGap i=true := check_join PredecessorsAt196608To212992 PredecessorsAt212992To229376
theorem PredecessorsAt229376To233472 : ∀ i, 229376 ≤ i → i < 233472 → goodGap i=true := check_join PredecessorsAt229376To231424 PredecessorsAt231424To233472
theorem PredecessorsAt233472To237568 : ∀ i, 233472 ≤ i → i < 237568 → goodGap i=true := check_join PredecessorsAt233472To235520 PredecessorsAt235520To237568
theorem PredecessorsAt229376To237568 : ∀ i, 229376 ≤ i → i < 237568 → goodGap i=true := check_join PredecessorsAt229376To233472 PredecessorsAt233472To237568
theorem PredecessorsAt237568To241664 : ∀ i, 237568 ≤ i → i < 241664 → goodGap i=true := check_join PredecessorsAt237568To239616 PredecessorsAt239616To241664
theorem PredecessorsAt241664To245760 : ∀ i, 241664 ≤ i → i < 245760 → goodGap i=true := check_join PredecessorsAt241664To243712 PredecessorsAt243712To245760
theorem PredecessorsAt237568To245760 : ∀ i, 237568 ≤ i → i < 245760 → goodGap i=true := check_join PredecessorsAt237568To241664 PredecessorsAt241664To245760
theorem PredecessorsAt229376To245760 : ∀ i, 229376 ≤ i → i < 245760 → goodGap i=true := check_join PredecessorsAt229376To237568 PredecessorsAt237568To245760
theorem PredecessorsAt245760To249856 : ∀ i, 245760 ≤ i → i < 249856 → goodGap i=true := check_join PredecessorsAt245760To247808 PredecessorsAt247808To249856
theorem PredecessorsAt249856To253952 : ∀ i, 249856 ≤ i → i < 253952 → goodGap i=true := check_join PredecessorsAt249856To251904 PredecessorsAt251904To253952
theorem PredecessorsAt245760To253952 : ∀ i, 245760 ≤ i → i < 253952 → goodGap i=true := check_join PredecessorsAt245760To249856 PredecessorsAt249856To253952
theorem PredecessorsAt253952To258048 : ∀ i, 253952 ≤ i → i < 258048 → goodGap i=true := check_join PredecessorsAt253952To256000 PredecessorsAt256000To258048
theorem PredecessorsAt258048To262144 : ∀ i, 258048 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt258048To260096 PredecessorsAt260096To262144
theorem PredecessorsAt253952To262144 : ∀ i, 253952 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt253952To258048 PredecessorsAt258048To262144
theorem PredecessorsAt245760To262144 : ∀ i, 245760 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt245760To253952 PredecessorsAt253952To262144
theorem PredecessorsAt229376To262144 : ∀ i, 229376 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt229376To245760 PredecessorsAt245760To262144
theorem PredecessorsAt196608To262144 : ∀ i, 196608 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt196608To229376 PredecessorsAt229376To262144
theorem PredecessorsAt131072To262144 : ∀ i, 131072 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt131072To196608 PredecessorsAt196608To262144
end FiroozCount.BaseLookups15
