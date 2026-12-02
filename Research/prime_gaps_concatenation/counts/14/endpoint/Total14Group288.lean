import PairGroups
import Word14Q288
import Word14Q289
import Word14Q290
import Word14Q291
import Word14Q292
import Word14Q293
import Word14Q294
import Word14Q295
import Word14Q296
import Word14Q297
import Word14Q298
import Word14Q299
import Word14Q300
import Word14Q301
import Word14Q302
namespace FiroozCount.WordCert14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal9534113_8192 := qv2306+qv2305
theorem okpairTotal9534113_8192 : querySum sel valAt 9534113 8192=pairTotal9534113_8192 := pair_interval_join sel valAt 9534113 4096 4096 qv2306 qv2305 qc2306 qc2305
def pairTotal9530017_12288 := pairTotal9534113_8192+qv2304
theorem okpairTotal9530017_12288 : querySum sel valAt 9530017 12288=pairTotal9530017_12288 := pair_interval_join sel valAt 9530017 4096 8192 pairTotal9534113_8192 qv2304 okpairTotal9534113_8192 qc2304
def pairTotal9542305_8192 := qv2308+qv2307
theorem okpairTotal9542305_8192 : querySum sel valAt 9542305 8192=pairTotal9542305_8192 := pair_interval_join sel valAt 9542305 4096 4096 qv2308 qv2307 qc2308 qc2307
def pairTotal9550497_8192 := qv2310+qv2309
theorem okpairTotal9550497_8192 : querySum sel valAt 9550497 8192=pairTotal9550497_8192 := pair_interval_join sel valAt 9550497 4096 4096 qv2310 qv2309 qc2310 qc2309
def pairTotal9542305_16384 := pairTotal9550497_8192+pairTotal9542305_8192
theorem okpairTotal9542305_16384 : querySum sel valAt 9542305 16384=pairTotal9542305_16384 := pair_interval_join sel valAt 9542305 8192 8192 pairTotal9550497_8192 pairTotal9542305_8192 okpairTotal9550497_8192 okpairTotal9542305_8192
def pairTotal9530017_28672 := pairTotal9542305_16384+pairTotal9530017_12288
theorem okpairTotal9530017_28672 : querySum sel valAt 9530017 28672=pairTotal9530017_28672 := pair_interval_join sel valAt 9530017 12288 16384 pairTotal9542305_16384 pairTotal9530017_12288 okpairTotal9542305_16384 okpairTotal9530017_12288
def pairTotal9562785_8192 := qv2313+qv2312
theorem okpairTotal9562785_8192 : querySum sel valAt 9562785 8192=pairTotal9562785_8192 := pair_interval_join sel valAt 9562785 4096 4096 qv2313 qv2312 qc2313 qc2312
def pairTotal9558689_12288 := pairTotal9562785_8192+qv2311
theorem okpairTotal9558689_12288 : querySum sel valAt 9558689 12288=pairTotal9558689_12288 := pair_interval_join sel valAt 9558689 4096 8192 pairTotal9562785_8192 qv2311 okpairTotal9562785_8192 qc2311
def pairTotal9570977_8192 := qv2315+qv2314
theorem okpairTotal9570977_8192 : querySum sel valAt 9570977 8192=pairTotal9570977_8192 := pair_interval_join sel valAt 9570977 4096 4096 qv2315 qv2314 qc2315 qc2314
def pairTotal9579169_8192 := qv2317+qv2316
theorem okpairTotal9579169_8192 : querySum sel valAt 9579169 8192=pairTotal9579169_8192 := pair_interval_join sel valAt 9579169 4096 4096 qv2317 qv2316 qc2317 qc2316
def pairTotal9570977_16384 := pairTotal9579169_8192+pairTotal9570977_8192
theorem okpairTotal9570977_16384 : querySum sel valAt 9570977 16384=pairTotal9570977_16384 := pair_interval_join sel valAt 9570977 8192 8192 pairTotal9579169_8192 pairTotal9570977_8192 okpairTotal9579169_8192 okpairTotal9570977_8192
def pairTotal9558689_28672 := pairTotal9570977_16384+pairTotal9558689_12288
theorem okpairTotal9558689_28672 : querySum sel valAt 9558689 28672=pairTotal9558689_28672 := pair_interval_join sel valAt 9558689 12288 16384 pairTotal9570977_16384 pairTotal9558689_12288 okpairTotal9570977_16384 okpairTotal9558689_12288
def pairTotal9530017_57344 := pairTotal9558689_28672+pairTotal9530017_28672
theorem okpairTotal9530017_57344 : querySum sel valAt 9530017 57344=pairTotal9530017_57344 := pair_interval_join sel valAt 9530017 28672 28672 pairTotal9558689_28672 pairTotal9530017_28672 okpairTotal9558689_28672 okpairTotal9530017_28672
def pairTotal9591457_8192 := qv2320+qv2319
theorem okpairTotal9591457_8192 : querySum sel valAt 9591457 8192=pairTotal9591457_8192 := pair_interval_join sel valAt 9591457 4096 4096 qv2320 qv2319 qc2320 qc2319
def pairTotal9587361_12288 := pairTotal9591457_8192+qv2318
theorem okpairTotal9587361_12288 : querySum sel valAt 9587361 12288=pairTotal9587361_12288 := pair_interval_join sel valAt 9587361 4096 8192 pairTotal9591457_8192 qv2318 okpairTotal9591457_8192 qc2318
def pairTotal9599649_8192 := qv2322+qv2321
theorem okpairTotal9599649_8192 : querySum sel valAt 9599649 8192=pairTotal9599649_8192 := pair_interval_join sel valAt 9599649 4096 4096 qv2322 qv2321 qc2322 qc2321
def pairTotal9607841_8192 := qv2324+qv2323
theorem okpairTotal9607841_8192 : querySum sel valAt 9607841 8192=pairTotal9607841_8192 := pair_interval_join sel valAt 9607841 4096 4096 qv2324 qv2323 qc2324 qc2323
def pairTotal9599649_16384 := pairTotal9607841_8192+pairTotal9599649_8192
theorem okpairTotal9599649_16384 : querySum sel valAt 9599649 16384=pairTotal9599649_16384 := pair_interval_join sel valAt 9599649 8192 8192 pairTotal9607841_8192 pairTotal9599649_8192 okpairTotal9607841_8192 okpairTotal9599649_8192
def pairTotal9587361_28672 := pairTotal9599649_16384+pairTotal9587361_12288
theorem okpairTotal9587361_28672 : querySum sel valAt 9587361 28672=pairTotal9587361_28672 := pair_interval_join sel valAt 9587361 12288 16384 pairTotal9599649_16384 pairTotal9587361_12288 okpairTotal9599649_16384 okpairTotal9587361_12288
def pairTotal9620129_8192 := qv2327+qv2326
theorem okpairTotal9620129_8192 : querySum sel valAt 9620129 8192=pairTotal9620129_8192 := pair_interval_join sel valAt 9620129 4096 4096 qv2327 qv2326 qc2327 qc2326
def pairTotal9616033_12288 := pairTotal9620129_8192+qv2325
theorem okpairTotal9616033_12288 : querySum sel valAt 9616033 12288=pairTotal9616033_12288 := pair_interval_join sel valAt 9616033 4096 8192 pairTotal9620129_8192 qv2325 okpairTotal9620129_8192 qc2325
def pairTotal9628321_8192 := qv2329+qv2328
theorem okpairTotal9628321_8192 : querySum sel valAt 9628321 8192=pairTotal9628321_8192 := pair_interval_join sel valAt 9628321 4096 4096 qv2329 qv2328 qc2329 qc2328
def pairTotal9636513_8192 := qv2331+qv2330
theorem okpairTotal9636513_8192 : querySum sel valAt 9636513 8192=pairTotal9636513_8192 := pair_interval_join sel valAt 9636513 4096 4096 qv2331 qv2330 qc2331 qc2330
def pairTotal9628321_16384 := pairTotal9636513_8192+pairTotal9628321_8192
theorem okpairTotal9628321_16384 : querySum sel valAt 9628321 16384=pairTotal9628321_16384 := pair_interval_join sel valAt 9628321 8192 8192 pairTotal9636513_8192 pairTotal9628321_8192 okpairTotal9636513_8192 okpairTotal9628321_8192
def pairTotal9616033_28672 := pairTotal9628321_16384+pairTotal9616033_12288
theorem okpairTotal9616033_28672 : querySum sel valAt 9616033 28672=pairTotal9616033_28672 := pair_interval_join sel valAt 9616033 12288 16384 pairTotal9628321_16384 pairTotal9616033_12288 okpairTotal9628321_16384 okpairTotal9616033_12288
def pairTotal9587361_57344 := pairTotal9616033_28672+pairTotal9587361_28672
theorem okpairTotal9587361_57344 : querySum sel valAt 9587361 57344=pairTotal9587361_57344 := pair_interval_join sel valAt 9587361 28672 28672 pairTotal9616033_28672 pairTotal9587361_28672 okpairTotal9616033_28672 okpairTotal9587361_28672
def pairTotal9530017_114688 := pairTotal9587361_57344+pairTotal9530017_57344
theorem okpairTotal9530017_114688 : querySum sel valAt 9530017 114688=pairTotal9530017_114688 := pair_interval_join sel valAt 9530017 57344 57344 pairTotal9587361_57344 pairTotal9530017_57344 okpairTotal9587361_57344 okpairTotal9530017_57344
def pairTotal9648801_8192 := qv2334+qv2333
theorem okpairTotal9648801_8192 : querySum sel valAt 9648801 8192=pairTotal9648801_8192 := pair_interval_join sel valAt 9648801 4096 4096 qv2334 qv2333 qc2334 qc2333
def pairTotal9644705_12288 := pairTotal9648801_8192+qv2332
theorem okpairTotal9644705_12288 : querySum sel valAt 9644705 12288=pairTotal9644705_12288 := pair_interval_join sel valAt 9644705 4096 8192 pairTotal9648801_8192 qv2332 okpairTotal9648801_8192 qc2332
def pairTotal9656993_8192 := qv2336+qv2335
theorem okpairTotal9656993_8192 : querySum sel valAt 9656993 8192=pairTotal9656993_8192 := pair_interval_join sel valAt 9656993 4096 4096 qv2336 qv2335 qc2336 qc2335
def pairTotal9665185_8192 := qv2338+qv2337
theorem okpairTotal9665185_8192 : querySum sel valAt 9665185 8192=pairTotal9665185_8192 := pair_interval_join sel valAt 9665185 4096 4096 qv2338 qv2337 qc2338 qc2337
def pairTotal9656993_16384 := pairTotal9665185_8192+pairTotal9656993_8192
theorem okpairTotal9656993_16384 : querySum sel valAt 9656993 16384=pairTotal9656993_16384 := pair_interval_join sel valAt 9656993 8192 8192 pairTotal9665185_8192 pairTotal9656993_8192 okpairTotal9665185_8192 okpairTotal9656993_8192
def pairTotal9644705_28672 := pairTotal9656993_16384+pairTotal9644705_12288
theorem okpairTotal9644705_28672 : querySum sel valAt 9644705 28672=pairTotal9644705_28672 := pair_interval_join sel valAt 9644705 12288 16384 pairTotal9656993_16384 pairTotal9644705_12288 okpairTotal9656993_16384 okpairTotal9644705_12288
def pairTotal9677473_8192 := qv2341+qv2340
theorem okpairTotal9677473_8192 : querySum sel valAt 9677473 8192=pairTotal9677473_8192 := pair_interval_join sel valAt 9677473 4096 4096 qv2341 qv2340 qc2341 qc2340
def pairTotal9673377_12288 := pairTotal9677473_8192+qv2339
theorem okpairTotal9673377_12288 : querySum sel valAt 9673377 12288=pairTotal9673377_12288 := pair_interval_join sel valAt 9673377 4096 8192 pairTotal9677473_8192 qv2339 okpairTotal9677473_8192 qc2339
def pairTotal9685665_8192 := qv2343+qv2342
theorem okpairTotal9685665_8192 : querySum sel valAt 9685665 8192=pairTotal9685665_8192 := pair_interval_join sel valAt 9685665 4096 4096 qv2343 qv2342 qc2343 qc2342
def pairTotal9693857_8192 := qv2345+qv2344
theorem okpairTotal9693857_8192 : querySum sel valAt 9693857 8192=pairTotal9693857_8192 := pair_interval_join sel valAt 9693857 4096 4096 qv2345 qv2344 qc2345 qc2344
def pairTotal9685665_16384 := pairTotal9693857_8192+pairTotal9685665_8192
theorem okpairTotal9685665_16384 : querySum sel valAt 9685665 16384=pairTotal9685665_16384 := pair_interval_join sel valAt 9685665 8192 8192 pairTotal9693857_8192 pairTotal9685665_8192 okpairTotal9693857_8192 okpairTotal9685665_8192
def pairTotal9673377_28672 := pairTotal9685665_16384+pairTotal9673377_12288
theorem okpairTotal9673377_28672 : querySum sel valAt 9673377 28672=pairTotal9673377_28672 := pair_interval_join sel valAt 9673377 12288 16384 pairTotal9685665_16384 pairTotal9673377_12288 okpairTotal9685665_16384 okpairTotal9673377_12288
def pairTotal9644705_57344 := pairTotal9673377_28672+pairTotal9644705_28672
theorem okpairTotal9644705_57344 : querySum sel valAt 9644705 57344=pairTotal9644705_57344 := pair_interval_join sel valAt 9644705 28672 28672 pairTotal9673377_28672 pairTotal9644705_28672 okpairTotal9673377_28672 okpairTotal9644705_28672
def pairTotal9706145_8192 := qv2348+qv2347
theorem okpairTotal9706145_8192 : querySum sel valAt 9706145 8192=pairTotal9706145_8192 := pair_interval_join sel valAt 9706145 4096 4096 qv2348 qv2347 qc2348 qc2347
def pairTotal9702049_12288 := pairTotal9706145_8192+qv2346
theorem okpairTotal9702049_12288 : querySum sel valAt 9702049 12288=pairTotal9702049_12288 := pair_interval_join sel valAt 9702049 4096 8192 pairTotal9706145_8192 qv2346 okpairTotal9706145_8192 qc2346
def pairTotal9714337_8192 := qv2350+qv2349
theorem okpairTotal9714337_8192 : querySum sel valAt 9714337 8192=pairTotal9714337_8192 := pair_interval_join sel valAt 9714337 4096 4096 qv2350 qv2349 qc2350 qc2349
def pairTotal9722529_8192 := qv2352+qv2351
theorem okpairTotal9722529_8192 : querySum sel valAt 9722529 8192=pairTotal9722529_8192 := pair_interval_join sel valAt 9722529 4096 4096 qv2352 qv2351 qc2352 qc2351
def pairTotal9714337_16384 := pairTotal9722529_8192+pairTotal9714337_8192
theorem okpairTotal9714337_16384 : querySum sel valAt 9714337 16384=pairTotal9714337_16384 := pair_interval_join sel valAt 9714337 8192 8192 pairTotal9722529_8192 pairTotal9714337_8192 okpairTotal9722529_8192 okpairTotal9714337_8192
def pairTotal9702049_28672 := pairTotal9714337_16384+pairTotal9702049_12288
theorem okpairTotal9702049_28672 : querySum sel valAt 9702049 28672=pairTotal9702049_28672 := pair_interval_join sel valAt 9702049 12288 16384 pairTotal9714337_16384 pairTotal9702049_12288 okpairTotal9714337_16384 okpairTotal9702049_12288
def pairTotal9730721_8192 := qv2354+qv2353
theorem okpairTotal9730721_8192 : querySum sel valAt 9730721 8192=pairTotal9730721_8192 := pair_interval_join sel valAt 9730721 4096 4096 qv2354 qv2353 qc2354 qc2353
def pairTotal9738913_8192 := qv2356+qv2355
theorem okpairTotal9738913_8192 : querySum sel valAt 9738913 8192=pairTotal9738913_8192 := pair_interval_join sel valAt 9738913 4096 4096 qv2356 qv2355 qc2356 qc2355
def pairTotal9730721_16384 := pairTotal9738913_8192+pairTotal9730721_8192
theorem okpairTotal9730721_16384 : querySum sel valAt 9730721 16384=pairTotal9730721_16384 := pair_interval_join sel valAt 9730721 8192 8192 pairTotal9738913_8192 pairTotal9730721_8192 okpairTotal9738913_8192 okpairTotal9730721_8192
def pairTotal9747105_8192 := qv2358+qv2357
theorem okpairTotal9747105_8192 : querySum sel valAt 9747105 8192=pairTotal9747105_8192 := pair_interval_join sel valAt 9747105 4096 4096 qv2358 qv2357 qc2358 qc2357
def pairTotal9755297_8192 := qv2360+qv2359
theorem okpairTotal9755297_8192 : querySum sel valAt 9755297 8192=pairTotal9755297_8192 := pair_interval_join sel valAt 9755297 4096 4096 qv2360 qv2359 qc2360 qc2359
def pairTotal9747105_16384 := pairTotal9755297_8192+pairTotal9747105_8192
theorem okpairTotal9747105_16384 : querySum sel valAt 9747105 16384=pairTotal9747105_16384 := pair_interval_join sel valAt 9747105 8192 8192 pairTotal9755297_8192 pairTotal9747105_8192 okpairTotal9755297_8192 okpairTotal9747105_8192
def pairTotal9730721_32768 := pairTotal9747105_16384+pairTotal9730721_16384
theorem okpairTotal9730721_32768 : querySum sel valAt 9730721 32768=pairTotal9730721_32768 := pair_interval_join sel valAt 9730721 16384 16384 pairTotal9747105_16384 pairTotal9730721_16384 okpairTotal9747105_16384 okpairTotal9730721_16384
def pairTotal9702049_61440 := pairTotal9730721_32768+pairTotal9702049_28672
theorem okpairTotal9702049_61440 : querySum sel valAt 9702049 61440=pairTotal9702049_61440 := pair_interval_join sel valAt 9702049 28672 32768 pairTotal9730721_32768 pairTotal9702049_28672 okpairTotal9730721_32768 okpairTotal9702049_28672
def pairTotal9644705_118784 := pairTotal9702049_61440+pairTotal9644705_57344
theorem okpairTotal9644705_118784 : querySum sel valAt 9644705 118784=pairTotal9644705_118784 := pair_interval_join sel valAt 9644705 57344 61440 pairTotal9702049_61440 pairTotal9644705_57344 okpairTotal9702049_61440 okpairTotal9644705_57344
def pairTotal9530017_233472 := pairTotal9644705_118784+pairTotal9530017_114688
theorem okpairTotal9530017_233472 : querySum sel valAt 9530017 233472=pairTotal9530017_233472 := pair_interval_join sel valAt 9530017 114688 118784 pairTotal9644705_118784 pairTotal9530017_114688 okpairTotal9644705_118784 okpairTotal9530017_114688
def pairTotal9767585_8192 := qv2363+qv2362
theorem okpairTotal9767585_8192 : querySum sel valAt 9767585 8192=pairTotal9767585_8192 := pair_interval_join sel valAt 9767585 4096 4096 qv2363 qv2362 qc2363 qc2362
def pairTotal9763489_12288 := pairTotal9767585_8192+qv2361
theorem okpairTotal9763489_12288 : querySum sel valAt 9763489 12288=pairTotal9763489_12288 := pair_interval_join sel valAt 9763489 4096 8192 pairTotal9767585_8192 qv2361 okpairTotal9767585_8192 qc2361
def pairTotal9775777_8192 := qv2365+qv2364
theorem okpairTotal9775777_8192 : querySum sel valAt 9775777 8192=pairTotal9775777_8192 := pair_interval_join sel valAt 9775777 4096 4096 qv2365 qv2364 qc2365 qc2364
def pairTotal9783969_8192 := qv2367+qv2366
theorem okpairTotal9783969_8192 : querySum sel valAt 9783969 8192=pairTotal9783969_8192 := pair_interval_join sel valAt 9783969 4096 4096 qv2367 qv2366 qc2367 qc2366
def pairTotal9775777_16384 := pairTotal9783969_8192+pairTotal9775777_8192
theorem okpairTotal9775777_16384 : querySum sel valAt 9775777 16384=pairTotal9775777_16384 := pair_interval_join sel valAt 9775777 8192 8192 pairTotal9783969_8192 pairTotal9775777_8192 okpairTotal9783969_8192 okpairTotal9775777_8192
def pairTotal9763489_28672 := pairTotal9775777_16384+pairTotal9763489_12288
theorem okpairTotal9763489_28672 : querySum sel valAt 9763489 28672=pairTotal9763489_28672 := pair_interval_join sel valAt 9763489 12288 16384 pairTotal9775777_16384 pairTotal9763489_12288 okpairTotal9775777_16384 okpairTotal9763489_12288
def pairTotal9796257_8192 := qv2370+qv2369
theorem okpairTotal9796257_8192 : querySum sel valAt 9796257 8192=pairTotal9796257_8192 := pair_interval_join sel valAt 9796257 4096 4096 qv2370 qv2369 qc2370 qc2369
def pairTotal9792161_12288 := pairTotal9796257_8192+qv2368
theorem okpairTotal9792161_12288 : querySum sel valAt 9792161 12288=pairTotal9792161_12288 := pair_interval_join sel valAt 9792161 4096 8192 pairTotal9796257_8192 qv2368 okpairTotal9796257_8192 qc2368
def pairTotal9804449_8192 := qv2372+qv2371
theorem okpairTotal9804449_8192 : querySum sel valAt 9804449 8192=pairTotal9804449_8192 := pair_interval_join sel valAt 9804449 4096 4096 qv2372 qv2371 qc2372 qc2371
def pairTotal9812641_8192 := qv2374+qv2373
theorem okpairTotal9812641_8192 : querySum sel valAt 9812641 8192=pairTotal9812641_8192 := pair_interval_join sel valAt 9812641 4096 4096 qv2374 qv2373 qc2374 qc2373
def pairTotal9804449_16384 := pairTotal9812641_8192+pairTotal9804449_8192
theorem okpairTotal9804449_16384 : querySum sel valAt 9804449 16384=pairTotal9804449_16384 := pair_interval_join sel valAt 9804449 8192 8192 pairTotal9812641_8192 pairTotal9804449_8192 okpairTotal9812641_8192 okpairTotal9804449_8192
def pairTotal9792161_28672 := pairTotal9804449_16384+pairTotal9792161_12288
theorem okpairTotal9792161_28672 : querySum sel valAt 9792161 28672=pairTotal9792161_28672 := pair_interval_join sel valAt 9792161 12288 16384 pairTotal9804449_16384 pairTotal9792161_12288 okpairTotal9804449_16384 okpairTotal9792161_12288
def pairTotal9763489_57344 := pairTotal9792161_28672+pairTotal9763489_28672
theorem okpairTotal9763489_57344 : querySum sel valAt 9763489 57344=pairTotal9763489_57344 := pair_interval_join sel valAt 9763489 28672 28672 pairTotal9792161_28672 pairTotal9763489_28672 okpairTotal9792161_28672 okpairTotal9763489_28672
def pairTotal9824929_8192 := qv2377+qv2376
theorem okpairTotal9824929_8192 : querySum sel valAt 9824929 8192=pairTotal9824929_8192 := pair_interval_join sel valAt 9824929 4096 4096 qv2377 qv2376 qc2377 qc2376
def pairTotal9820833_12288 := pairTotal9824929_8192+qv2375
theorem okpairTotal9820833_12288 : querySum sel valAt 9820833 12288=pairTotal9820833_12288 := pair_interval_join sel valAt 9820833 4096 8192 pairTotal9824929_8192 qv2375 okpairTotal9824929_8192 qc2375
def pairTotal9833121_8192 := qv2379+qv2378
theorem okpairTotal9833121_8192 : querySum sel valAt 9833121 8192=pairTotal9833121_8192 := pair_interval_join sel valAt 9833121 4096 4096 qv2379 qv2378 qc2379 qc2378
def pairTotal9841313_8192 := qv2381+qv2380
theorem okpairTotal9841313_8192 : querySum sel valAt 9841313 8192=pairTotal9841313_8192 := pair_interval_join sel valAt 9841313 4096 4096 qv2381 qv2380 qc2381 qc2380
def pairTotal9833121_16384 := pairTotal9841313_8192+pairTotal9833121_8192
theorem okpairTotal9833121_16384 : querySum sel valAt 9833121 16384=pairTotal9833121_16384 := pair_interval_join sel valAt 9833121 8192 8192 pairTotal9841313_8192 pairTotal9833121_8192 okpairTotal9841313_8192 okpairTotal9833121_8192
def pairTotal9820833_28672 := pairTotal9833121_16384+pairTotal9820833_12288
theorem okpairTotal9820833_28672 : querySum sel valAt 9820833 28672=pairTotal9820833_28672 := pair_interval_join sel valAt 9820833 12288 16384 pairTotal9833121_16384 pairTotal9820833_12288 okpairTotal9833121_16384 okpairTotal9820833_12288
def pairTotal9849505_8192 := qv2383+qv2382
theorem okpairTotal9849505_8192 : querySum sel valAt 9849505 8192=pairTotal9849505_8192 := pair_interval_join sel valAt 9849505 4096 4096 qv2383 qv2382 qc2383 qc2382
def pairTotal9857697_8192 := qv2385+qv2384
theorem okpairTotal9857697_8192 : querySum sel valAt 9857697 8192=pairTotal9857697_8192 := pair_interval_join sel valAt 9857697 4096 4096 qv2385 qv2384 qc2385 qc2384
def pairTotal9849505_16384 := pairTotal9857697_8192+pairTotal9849505_8192
theorem okpairTotal9849505_16384 : querySum sel valAt 9849505 16384=pairTotal9849505_16384 := pair_interval_join sel valAt 9849505 8192 8192 pairTotal9857697_8192 pairTotal9849505_8192 okpairTotal9857697_8192 okpairTotal9849505_8192
def pairTotal9865889_8192 := qv2387+qv2386
theorem okpairTotal9865889_8192 : querySum sel valAt 9865889 8192=pairTotal9865889_8192 := pair_interval_join sel valAt 9865889 4096 4096 qv2387 qv2386 qc2387 qc2386
def pairTotal9874081_8192 := qv2389+qv2388
theorem okpairTotal9874081_8192 : querySum sel valAt 9874081 8192=pairTotal9874081_8192 := pair_interval_join sel valAt 9874081 4096 4096 qv2389 qv2388 qc2389 qc2388
def pairTotal9865889_16384 := pairTotal9874081_8192+pairTotal9865889_8192
theorem okpairTotal9865889_16384 : querySum sel valAt 9865889 16384=pairTotal9865889_16384 := pair_interval_join sel valAt 9865889 8192 8192 pairTotal9874081_8192 pairTotal9865889_8192 okpairTotal9874081_8192 okpairTotal9865889_8192
def pairTotal9849505_32768 := pairTotal9865889_16384+pairTotal9849505_16384
theorem okpairTotal9849505_32768 : querySum sel valAt 9849505 32768=pairTotal9849505_32768 := pair_interval_join sel valAt 9849505 16384 16384 pairTotal9865889_16384 pairTotal9849505_16384 okpairTotal9865889_16384 okpairTotal9849505_16384
def pairTotal9820833_61440 := pairTotal9849505_32768+pairTotal9820833_28672
theorem okpairTotal9820833_61440 : querySum sel valAt 9820833 61440=pairTotal9820833_61440 := pair_interval_join sel valAt 9820833 28672 32768 pairTotal9849505_32768 pairTotal9820833_28672 okpairTotal9849505_32768 okpairTotal9820833_28672
def pairTotal9763489_118784 := pairTotal9820833_61440+pairTotal9763489_57344
theorem okpairTotal9763489_118784 : querySum sel valAt 9763489 118784=pairTotal9763489_118784 := pair_interval_join sel valAt 9763489 57344 61440 pairTotal9820833_61440 pairTotal9763489_57344 okpairTotal9820833_61440 okpairTotal9763489_57344
def pairTotal9886369_8192 := qv2392+qv2391
theorem okpairTotal9886369_8192 : querySum sel valAt 9886369 8192=pairTotal9886369_8192 := pair_interval_join sel valAt 9886369 4096 4096 qv2392 qv2391 qc2392 qc2391
def pairTotal9882273_12288 := pairTotal9886369_8192+qv2390
theorem okpairTotal9882273_12288 : querySum sel valAt 9882273 12288=pairTotal9882273_12288 := pair_interval_join sel valAt 9882273 4096 8192 pairTotal9886369_8192 qv2390 okpairTotal9886369_8192 qc2390
def pairTotal9894561_8192 := qv2394+qv2393
theorem okpairTotal9894561_8192 : querySum sel valAt 9894561 8192=pairTotal9894561_8192 := pair_interval_join sel valAt 9894561 4096 4096 qv2394 qv2393 qc2394 qc2393
def pairTotal9902753_8192 := qv2396+qv2395
theorem okpairTotal9902753_8192 : querySum sel valAt 9902753 8192=pairTotal9902753_8192 := pair_interval_join sel valAt 9902753 4096 4096 qv2396 qv2395 qc2396 qc2395
def pairTotal9894561_16384 := pairTotal9902753_8192+pairTotal9894561_8192
theorem okpairTotal9894561_16384 : querySum sel valAt 9894561 16384=pairTotal9894561_16384 := pair_interval_join sel valAt 9894561 8192 8192 pairTotal9902753_8192 pairTotal9894561_8192 okpairTotal9902753_8192 okpairTotal9894561_8192
def pairTotal9882273_28672 := pairTotal9894561_16384+pairTotal9882273_12288
theorem okpairTotal9882273_28672 : querySum sel valAt 9882273 28672=pairTotal9882273_28672 := pair_interval_join sel valAt 9882273 12288 16384 pairTotal9894561_16384 pairTotal9882273_12288 okpairTotal9894561_16384 okpairTotal9882273_12288
def pairTotal9915041_8192 := qv2399+qv2398
theorem okpairTotal9915041_8192 : querySum sel valAt 9915041 8192=pairTotal9915041_8192 := pair_interval_join sel valAt 9915041 4096 4096 qv2399 qv2398 qc2399 qc2398
def pairTotal9910945_12288 := pairTotal9915041_8192+qv2397
theorem okpairTotal9910945_12288 : querySum sel valAt 9910945 12288=pairTotal9910945_12288 := pair_interval_join sel valAt 9910945 4096 8192 pairTotal9915041_8192 qv2397 okpairTotal9915041_8192 qc2397
def pairTotal9923233_8192 := qv2401+qv2400
theorem okpairTotal9923233_8192 : querySum sel valAt 9923233 8192=pairTotal9923233_8192 := pair_interval_join sel valAt 9923233 4096 4096 qv2401 qv2400 qc2401 qc2400
def pairTotal9931425_8192 := qv2403+qv2402
theorem okpairTotal9931425_8192 : querySum sel valAt 9931425 8192=pairTotal9931425_8192 := pair_interval_join sel valAt 9931425 4096 4096 qv2403 qv2402 qc2403 qc2402
def pairTotal9923233_16384 := pairTotal9931425_8192+pairTotal9923233_8192
theorem okpairTotal9923233_16384 : querySum sel valAt 9923233 16384=pairTotal9923233_16384 := pair_interval_join sel valAt 9923233 8192 8192 pairTotal9931425_8192 pairTotal9923233_8192 okpairTotal9931425_8192 okpairTotal9923233_8192
def pairTotal9910945_28672 := pairTotal9923233_16384+pairTotal9910945_12288
theorem okpairTotal9910945_28672 : querySum sel valAt 9910945 28672=pairTotal9910945_28672 := pair_interval_join sel valAt 9910945 12288 16384 pairTotal9923233_16384 pairTotal9910945_12288 okpairTotal9923233_16384 okpairTotal9910945_12288
def pairTotal9882273_57344 := pairTotal9910945_28672+pairTotal9882273_28672
theorem okpairTotal9882273_57344 : querySum sel valAt 9882273 57344=pairTotal9882273_57344 := pair_interval_join sel valAt 9882273 28672 28672 pairTotal9910945_28672 pairTotal9882273_28672 okpairTotal9910945_28672 okpairTotal9882273_28672
def pairTotal9943713_8192 := qv2406+qv2405
theorem okpairTotal9943713_8192 : querySum sel valAt 9943713 8192=pairTotal9943713_8192 := pair_interval_join sel valAt 9943713 4096 4096 qv2406 qv2405 qc2406 qc2405
def pairTotal9939617_12288 := pairTotal9943713_8192+qv2404
theorem okpairTotal9939617_12288 : querySum sel valAt 9939617 12288=pairTotal9939617_12288 := pair_interval_join sel valAt 9939617 4096 8192 pairTotal9943713_8192 qv2404 okpairTotal9943713_8192 qc2404
def pairTotal9951905_8192 := qv2408+qv2407
theorem okpairTotal9951905_8192 : querySum sel valAt 9951905 8192=pairTotal9951905_8192 := pair_interval_join sel valAt 9951905 4096 4096 qv2408 qv2407 qc2408 qc2407
def pairTotal9960097_8192 := qv2410+qv2409
theorem okpairTotal9960097_8192 : querySum sel valAt 9960097 8192=pairTotal9960097_8192 := pair_interval_join sel valAt 9960097 4096 4096 qv2410 qv2409 qc2410 qc2409
def pairTotal9951905_16384 := pairTotal9960097_8192+pairTotal9951905_8192
theorem okpairTotal9951905_16384 : querySum sel valAt 9951905 16384=pairTotal9951905_16384 := pair_interval_join sel valAt 9951905 8192 8192 pairTotal9960097_8192 pairTotal9951905_8192 okpairTotal9960097_8192 okpairTotal9951905_8192
def pairTotal9939617_28672 := pairTotal9951905_16384+pairTotal9939617_12288
theorem okpairTotal9939617_28672 : querySum sel valAt 9939617 28672=pairTotal9939617_28672 := pair_interval_join sel valAt 9939617 12288 16384 pairTotal9951905_16384 pairTotal9939617_12288 okpairTotal9951905_16384 okpairTotal9939617_12288
def pairTotal9968289_8192 := qv2412+qv2411
theorem okpairTotal9968289_8192 : querySum sel valAt 9968289 8192=pairTotal9968289_8192 := pair_interval_join sel valAt 9968289 4096 4096 qv2412 qv2411 qc2412 qc2411
def pairTotal9976481_8192 := qv2414+qv2413
theorem okpairTotal9976481_8192 : querySum sel valAt 9976481 8192=pairTotal9976481_8192 := pair_interval_join sel valAt 9976481 4096 4096 qv2414 qv2413 qc2414 qc2413
def pairTotal9968289_16384 := pairTotal9976481_8192+pairTotal9968289_8192
theorem okpairTotal9968289_16384 : querySum sel valAt 9968289 16384=pairTotal9968289_16384 := pair_interval_join sel valAt 9968289 8192 8192 pairTotal9976481_8192 pairTotal9968289_8192 okpairTotal9976481_8192 okpairTotal9968289_8192
def pairTotal9984673_8192 := qv2416+qv2415
theorem okpairTotal9984673_8192 : querySum sel valAt 9984673 8192=pairTotal9984673_8192 := pair_interval_join sel valAt 9984673 4096 4096 qv2416 qv2415 qc2416 qc2415
def pairTotal9992865_7135 := qv2418+qv2417
theorem okpairTotal9992865_7135 : querySum sel valAt 9992865 7135=pairTotal9992865_7135 := pair_interval_join sel valAt 9992865 4096 3039 qv2418 qv2417 qc2418 qc2417
def pairTotal9984673_15327 := pairTotal9992865_7135+pairTotal9984673_8192
theorem okpairTotal9984673_15327 : querySum sel valAt 9984673 15327=pairTotal9984673_15327 := pair_interval_join sel valAt 9984673 8192 7135 pairTotal9992865_7135 pairTotal9984673_8192 okpairTotal9992865_7135 okpairTotal9984673_8192
def pairTotal9968289_31711 := pairTotal9984673_15327+pairTotal9968289_16384
theorem okpairTotal9968289_31711 : querySum sel valAt 9968289 31711=pairTotal9968289_31711 := pair_interval_join sel valAt 9968289 16384 15327 pairTotal9984673_15327 pairTotal9968289_16384 okpairTotal9984673_15327 okpairTotal9968289_16384
def pairTotal9939617_60383 := pairTotal9968289_31711+pairTotal9939617_28672
theorem okpairTotal9939617_60383 : querySum sel valAt 9939617 60383=pairTotal9939617_60383 := pair_interval_join sel valAt 9939617 28672 31711 pairTotal9968289_31711 pairTotal9939617_28672 okpairTotal9968289_31711 okpairTotal9939617_28672
def pairTotal9882273_117727 := pairTotal9939617_60383+pairTotal9882273_57344
theorem okpairTotal9882273_117727 : querySum sel valAt 9882273 117727=pairTotal9882273_117727 := pair_interval_join sel valAt 9882273 57344 60383 pairTotal9939617_60383 pairTotal9882273_57344 okpairTotal9939617_60383 okpairTotal9882273_57344
def pairTotal9763489_236511 := pairTotal9882273_117727+pairTotal9763489_118784
theorem okpairTotal9763489_236511 : querySum sel valAt 9763489 236511=pairTotal9763489_236511 := pair_interval_join sel valAt 9763489 118784 117727 pairTotal9882273_117727 pairTotal9763489_118784 okpairTotal9882273_117727 okpairTotal9763489_118784
def pairTotal9530017_469983 := pairTotal9763489_236511+pairTotal9530017_233472
theorem okpairTotal9530017_469983 : querySum sel valAt 9530017 469983=pairTotal9530017_469983 := pair_interval_join sel valAt 9530017 233472 236511 pairTotal9763489_236511 pairTotal9530017_233472 okpairTotal9763489_236511 okpairTotal9530017_233472
end FiroozCount.WordCert14
