import Range11Rows0
import Range11Rows1
import Range11Rows2
import Range11Rows3
import Range11Rows4
import Range11Rows5
import Range11Rows6
import Range11Rows7
import Range11Rows8
import Range11Rows9
import Range11Rows10
import Range11Rows11
import Range11Rows12
import Range11Rows13
import Range11Rows14
import Range11Rows15
import Range11Rows16
import Range11Rows17
import Range11Rows18
import Range11Rows19
import Range11Rows20
import Range11Rows21
import Range11Rows22
import Range11Rows23
import Range11Rows24
import Range11Rows25
import Range11Rows26
import Range11Rows27
import Range11Rows28
import Range11Rows29
import Range11Rows30
import Range11Rows31
import Range11Rows32
import Range11Rows33
import Range11Rows34
import Range11Rows35
import Range11Rows36
import Range11Rows37
import Range11Rows38
import Range11Rows39
import Range11Rows40
import Range11Rows41
import Range11Rows42
import Range11Rows43
import Range11Rows44
import Range11Rows45
import Range11Rows46
import Range11Rows47
import Range11Rows48
import Range11Rows49
import Range11Rows50
import Range11Rows51
import Range11Rows52
import Range11Rows53
import Range11Rows54
import Range11Rows55
import Range11Rows56
import Range11Rows57
import Range11Rows58
import Range11Rows59
import Range11Rows60
import Range11Rows61
import Range11Rows62
import Range11Rows63
import Range11Rows64
import Range11Rows65
import Range11Rows66
import Range11Rows67
import Range11Rows68
import Range11Rows69
import Range11Rows70
import Range11Rows71
import Range11Rows72
import Range11Rows73
import Range11Rows74
import Range11Rows75
import Range11Rows76
import Range11Rows77
import Range11Rows78
import Range11Rows79
import Range11Rows80
import Range11Rows81
import Range11Rows82
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def table : CountRange 0 21544960 0 1362234 := (joinRange (joinRange (joinRange (joinRange (joinRange (joinRange group0 group1) (joinRange group2 (joinRange group3 group4))) (joinRange (joinRange group5 group6) (joinRange group7 (joinRange group8 group9)))) (joinRange (joinRange (joinRange group10 group11) (joinRange group12 (joinRange group13 group14))) (joinRange (joinRange group15 group16) (joinRange group17 (joinRange group18 group19))))) (joinRange (joinRange (joinRange (joinRange group20 group21) (joinRange group22 (joinRange group23 group24))) (joinRange (joinRange group25 group26) (joinRange group27 (joinRange group28 group29)))) (joinRange (joinRange (joinRange group30 group31) (joinRange group32 (joinRange group33 group34))) (joinRange (joinRange group35 (joinRange group36 group37)) (joinRange group38 (joinRange group39 group40)))))) (joinRange (joinRange (joinRange (joinRange (joinRange group41 group42) (joinRange group43 (joinRange group44 group45))) (joinRange (joinRange group46 group47) (joinRange group48 (joinRange group49 group50)))) (joinRange (joinRange (joinRange group51 group52) (joinRange group53 (joinRange group54 group55))) (joinRange (joinRange group56 (joinRange group57 group58)) (joinRange group59 (joinRange group60 group61))))) (joinRange (joinRange (joinRange (joinRange group62 group63) (joinRange group64 (joinRange group65 group66))) (joinRange (joinRange group67 group68) (joinRange group69 (joinRange group70 group71)))) (joinRange (joinRange (joinRange group72 group73) (joinRange group74 (joinRange group75 group76))) (joinRange (joinRange group77 (joinRange group78 group79)) (joinRange group80 (joinRange group81 group82)))))))
def pc (t : ℕ) := table.rank (t+1)
def sel := table.primeAt
theorem oracle : ∀ t≤21537798,pc t=t.primeCounting := range_oracle table (by decide)
theorem primes_match : desc sel 4643 311585=(fastList 316227).filter (fun p=>4642<p) := range_primes (y:=4642) (root:=316227) table (by decide) (by decide) (by decide)
def ps : List ℕ := eval% fastLevels 4642
theorem ps_ok : ps=fastLevels 4642 := by decide +kernel
def p0 := ps
def k0 := ps.length+4
def valAt (p : ℕ) := pc (99999999999/p)
def p1 := p0.drop 4
def k1 := k0-4
def p2 := p1.drop 4
def k2 := k1-4
def p3 := p2.drop 4
def k3 := k2-4
def p4 := p3.drop 4
def k4 := k3-4
def p5 := p4.drop 4
def k5 := k4-4
def p6 := p5.drop 4
def k6 := k5-4
def p7 := p6.drop 4
def k7 := k6-4
def p8 := p7.drop 4
def k8 := k7-4
def p9 := p8.drop 4
def k9 := k8-4
def p10 := p9.drop 4
def k10 := k9-4
def p11 := p10.drop 4
def k11 := k10-4
def p12 := p11.drop 4
def k12 := k11-4
def p13 := p12.drop 4
def k13 := k12-4
def p14 := p13.drop 4
def k14 := k13-4
def p15 := p14.drop 4
def k15 := k14-4
def p16 := p15.drop 4
def k16 := k15-4
def p17 := p16.drop 4
def k17 := k16-4
def p18 := p17.drop 4
def k18 := k17-4
def p19 := p18.drop 4
def k19 := k18-4
def p20 := p19.drop 4
def k20 := k19-4
def p21 := p20.drop 4
def k21 := k20-4
def p22 := p21.drop 4
def k22 := k21-4
def p23 := p22.drop 4
def k23 := k22-4
def p24 := p23.drop 4
def k24 := k23-4
def p25 := p24.drop 4
def k25 := k24-4
def p26 := p25.drop 4
def k26 := k25-4
def p27 := p26.drop 4
def k27 := k26-4
def p28 := p27.drop 4
def k28 := k27-4
def p29 := p28.drop 4
def k29 := k28-4
def p30 := p29.drop 4
def k30 := k29-4
def p31 := p30.drop 4
def k31 := k30-4
def p32 := p31.drop 4
def k32 := k31-4
def p33 := p32.drop 4
def k33 := k32-4
def p34 := p33.drop 4
def k34 := k33-4
def p35 := p34.drop 4
def k35 := k34-4
def p36 := p35.drop 4
def k36 := k35-4
def p37 := p36.drop 4
def k37 := k36-4
def p38 := p37.drop 4
def k38 := k37-4
def p39 := p38.drop 4
def k39 := k38-4
def p40 := p39.drop 4
def k40 := k39-4
def p41 := p40.drop 4
def k41 := k40-4
def p42 := p41.drop 4
def k42 := k41-4
def p43 := p42.drop 4
def k43 := k42-4
def p44 := p43.drop 4
def k44 := k43-4
def p45 := p44.drop 4
def k45 := k44-4
def p46 := p45.drop 4
def k46 := k45-4
def p47 := p46.drop 4
def k47 := k46-4
def p48 := p47.drop 4
def k48 := k47-4
def p49 := p48.drop 4
def k49 := k48-4
def p50 := p49.drop 4
def k50 := k49-4
def p51 := p50.drop 4
def k51 := k50-4
def p52 := p51.drop 4
def k52 := k51-4
def p53 := p52.drop 4
def k53 := k52-4
def p54 := p53.drop 4
def k54 := k53-4
def p55 := p54.drop 4
def k55 := k54-4
def p56 := p55.drop 4
def k56 := k55-4
def p57 := p56.drop 4
def k57 := k56-4
def p58 := p57.drop 4
def k58 := k57-4
def p59 := p58.drop 4
def k59 := k58-4
def p60 := p59.drop 4
def k60 := k59-4
def p61 := p60.drop 4
def k61 := k60-4
def p62 := p61.drop 4
def k62 := k61-4
def p63 := p62.drop 4
def k63 := k62-4
def p64 := p63.drop 4
def k64 := k63-4
def p65 := p64.drop 4
def k65 := k64-4
def p66 := p65.drop 4
def k66 := k65-4
def p67 := p66.drop 4
def k67 := k66-4
def p68 := p67.drop 4
def k68 := k67-4
def p69 := p68.drop 4
def k69 := k68-4
def p70 := p69.drop 4
def k70 := k69-4
def p71 := p70.drop 4
def k71 := k70-4
def p72 := p71.drop 4
def k72 := k71-4
def p73 := p72.drop 4
def k73 := k72-4
def p74 := p73.drop 4
def k74 := k73-4
def p75 := p74.drop 4
def k75 := k74-4
def p76 := p75.drop 4
def k76 := k75-4
def p77 := p76.drop 4
def k77 := k76-4
def p78 := p77.drop 4
def k78 := k77-4
def p79 := p78.drop 4
def k79 := k78-4
def p80 := p79.drop 4
def k80 := k79-4
def p81 := p80.drop 4
def k81 := k80-4
def p82 := p81.drop 4
def k82 := k81-4
def p83 := p82.drop 4
def k83 := k82-4
def p84 := p83.drop 4
def k84 := k83-4
def p85 := p84.drop 4
def k85 := k84-4
def p86 := p85.drop 4
def k86 := k85-4
def p87 := p86.drop 4
def k87 := k86-4
def p88 := p87.drop 4
def k88 := k87-4
def p89 := p88.drop 4
def k89 := k88-4
def p90 := p89.drop 4
def k90 := k89-4
def p91 := p90.drop 4
def k91 := k90-4
def p92 := p91.drop 4
def k92 := k91-4
def p93 := p92.drop 4
def k93 := k92-4
def p94 := p93.drop 4
def k94 := k93-4
def p95 := p94.drop 4
def k95 := k94-4
def p96 := p95.drop 4
def k96 := k95-4
def p97 := p96.drop 4
def k97 := k96-4
def p98 := p97.drop 4
def k98 := k97-4
def p99 := p98.drop 4
def k99 := k98-4
def p100 := p99.drop 4
def k100 := k99-4
def p101 := p100.drop 4
def k101 := k100-4
def p102 := p101.drop 4
def k102 := k101-4
def p103 := p102.drop 4
def k103 := k102-4
def p104 := p103.drop 4
def k104 := k103-4
def p105 := p104.drop 4
def k105 := k104-4
def p106 := p105.drop 4
def k106 := k105-4
def p107 := p106.drop 4
def k107 := k106-4
def p108 := p107.drop 4
def k108 := k107-4
def p109 := p108.drop 4
def k109 := k108-4
def p110 := p109.drop 4
def k110 := k109-4
def p111 := p110.drop 4
def k111 := k110-4
def p112 := p111.drop 4
def k112 := k111-4
def p113 := p112.drop 4
def k113 := k112-4
def p114 := p113.drop 4
def k114 := k113-4
def p115 := p114.drop 4
def k115 := k114-4
def p116 := p115.drop 4
def k116 := k115-4
def p117 := p116.drop 4
def k117 := k116-4
def p118 := p117.drop 4
def k118 := k117-4
def p119 := p118.drop 4
def k119 := k118-4
def p120 := p119.drop 4
def k120 := k119-4
def p121 := p120.drop 4
def k121 := k120-4
def p122 := p121.drop 4
def k122 := k121-4
def p123 := p122.drop 4
def k123 := k122-4
def p124 := p123.drop 4
def k124 := k123-4
def p125 := p124.drop 4
def k125 := k124-4
def p126 := p125.drop 4
def k126 := k125-4
def p127 := p126.drop 4
def k127 := k126-4
def p128 := p127.drop 4
def k128 := k127-4
def p129 := p128.drop 4
def k129 := k128-4
def p130 := p129.drop 4
def k130 := k129-4
def p131 := p130.drop 4
def k131 := k130-4
def p132 := p131.drop 4
def k132 := k131-4
def p133 := p132.drop 4
def k133 := k132-4
def p134 := p133.drop 4
def k134 := k133-4
def p135 := p134.drop 4
def k135 := k134-4
def p136 := p135.drop 4
def k136 := k135-4
def p137 := p136.drop 4
def k137 := k136-4
def p138 := p137.drop 4
def k138 := k137-4
def p139 := p138.drop 4
def k139 := k138-4
def p140 := p139.drop 4
def k140 := k139-4
def p141 := p140.drop 4
def k141 := k140-4
def p142 := p141.drop 4
def k142 := k141-4
def p143 := p142.drop 4
def k143 := k142-4
def p144 := p143.drop 4
def k144 := k143-4
def p145 := p144.drop 4
def k145 := k144-4
def p146 := p145.drop 4
def k146 := k145-4
def p147 := p146.drop 4
def k147 := k146-4
def p148 := p147.drop 4
def k148 := k147-4
def p149 := p148.drop 4
def k149 := k148-4
def p150 := p149.drop 4
def k150 := k149-4
def p151 := p150.drop 4
def k151 := k150-4
def p152 := p151.drop 4
def k152 := k151-4
def p153 := p152.drop 4
def k153 := k152-4
def p154 := p153.drop 4
def k154 := k153-4
def p155 := p154.drop 4
def k155 := k154-4
def p156 := p155.drop 4
def k156 := k155-4
end FiroozCount.R11
