import Flat9Rows0
import Flat9Rows1
import Flat9Rows2
import Flat9Rows3
import Flat9Rows4
import Flat9Rows5
import Flat9Rows6
import Flat9Rows7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat9
def masks (j : ℕ) := (if j<61 then (if j<30 then (if j<15 then (if j<7 then (if j<3 then (if j<1 then b0 else (if j<2 then b1 else b2)) else (if j<5 then (if j<4 then b3 else b4) else (if j<6 then b5 else b6))) else (if j<11 then (if j<9 then (if j<8 then b7 else b8) else (if j<10 then b9 else b10)) else (if j<13 then (if j<12 then b11 else b12) else (if j<14 then b13 else b14)))) else (if j<22 then (if j<18 then (if j<16 then b15 else (if j<17 then b16 else b17)) else (if j<20 then (if j<19 then b18 else b19) else (if j<21 then b20 else b21))) else (if j<26 then (if j<24 then (if j<23 then b22 else b23) else (if j<25 then b24 else b25)) else (if j<28 then (if j<27 then b26 else b27) else (if j<29 then b28 else b29))))) else (if j<45 then (if j<37 then (if j<33 then (if j<31 then b30 else (if j<32 then b31 else b32)) else (if j<35 then (if j<34 then b33 else b34) else (if j<36 then b35 else b36))) else (if j<41 then (if j<39 then (if j<38 then b37 else b38) else (if j<40 then b39 else b40)) else (if j<43 then (if j<42 then b41 else b42) else (if j<44 then b43 else b44)))) else (if j<53 then (if j<49 then (if j<47 then (if j<46 then b45 else b46) else (if j<48 then b47 else b48)) else (if j<51 then (if j<50 then b49 else b50) else (if j<52 then b51 else b52))) else (if j<57 then (if j<55 then (if j<54 then b53 else b54) else (if j<56 then b55 else b56)) else (if j<59 then (if j<58 then b57 else b58) else (if j<60 then b59 else b60)))))) else (if j<91 then (if j<76 then (if j<68 then (if j<64 then (if j<62 then b61 else (if j<63 then b62 else b63)) else (if j<66 then (if j<65 then b64 else b65) else (if j<67 then b66 else b67))) else (if j<72 then (if j<70 then (if j<69 then b68 else b69) else (if j<71 then b70 else b71)) else (if j<74 then (if j<73 then b72 else b73) else (if j<75 then b74 else b75)))) else (if j<83 then (if j<79 then (if j<77 then b76 else (if j<78 then b77 else b78)) else (if j<81 then (if j<80 then b79 else b80) else (if j<82 then b81 else b82))) else (if j<87 then (if j<85 then (if j<84 then b83 else b84) else (if j<86 then b85 else b86)) else (if j<89 then (if j<88 then b87 else b88) else (if j<90 then b89 else b90))))) else (if j<106 then (if j<98 then (if j<94 then (if j<92 then b91 else (if j<93 then b92 else b93)) else (if j<96 then (if j<95 then b94 else b95) else (if j<97 then b96 else b97))) else (if j<102 then (if j<100 then (if j<99 then b98 else b99) else (if j<101 then b100 else b101)) else (if j<104 then (if j<103 then b102 else b103) else (if j<105 then b104 else b105)))) else (if j<114 then (if j<110 then (if j<108 then (if j<107 then b106 else b107) else (if j<109 then b108 else b109)) else (if j<112 then (if j<111 then b110 else b111) else (if j<113 then b112 else b113))) else (if j<118 then (if j<116 then (if j<115 then b114 else b115) else (if j<117 then b116 else b117)) else (if j<120 then (if j<119 then b118 else b119) else (if j<121 then b120 else b121)))))))
def tables (j : ℕ) := (if j<61 then (if j<30 then (if j<15 then (if j<7 then (if j<3 then (if j<1 then t0 else (if j<2 then t1 else t2)) else (if j<5 then (if j<4 then t3 else t4) else (if j<6 then t5 else t6))) else (if j<11 then (if j<9 then (if j<8 then t7 else t8) else (if j<10 then t9 else t10)) else (if j<13 then (if j<12 then t11 else t12) else (if j<14 then t13 else t14)))) else (if j<22 then (if j<18 then (if j<16 then t15 else (if j<17 then t16 else t17)) else (if j<20 then (if j<19 then t18 else t19) else (if j<21 then t20 else t21))) else (if j<26 then (if j<24 then (if j<23 then t22 else t23) else (if j<25 then t24 else t25)) else (if j<28 then (if j<27 then t26 else t27) else (if j<29 then t28 else t29))))) else (if j<45 then (if j<37 then (if j<33 then (if j<31 then t30 else (if j<32 then t31 else t32)) else (if j<35 then (if j<34 then t33 else t34) else (if j<36 then t35 else t36))) else (if j<41 then (if j<39 then (if j<38 then t37 else t38) else (if j<40 then t39 else t40)) else (if j<43 then (if j<42 then t41 else t42) else (if j<44 then t43 else t44)))) else (if j<53 then (if j<49 then (if j<47 then (if j<46 then t45 else t46) else (if j<48 then t47 else t48)) else (if j<51 then (if j<50 then t49 else t50) else (if j<52 then t51 else t52))) else (if j<57 then (if j<55 then (if j<54 then t53 else t54) else (if j<56 then t55 else t56)) else (if j<59 then (if j<58 then t57 else t58) else (if j<60 then t59 else t60)))))) else (if j<91 then (if j<76 then (if j<68 then (if j<64 then (if j<62 then t61 else (if j<63 then t62 else t63)) else (if j<66 then (if j<65 then t64 else t65) else (if j<67 then t66 else t67))) else (if j<72 then (if j<70 then (if j<69 then t68 else t69) else (if j<71 then t70 else t71)) else (if j<74 then (if j<73 then t72 else t73) else (if j<75 then t74 else t75)))) else (if j<83 then (if j<79 then (if j<77 then t76 else (if j<78 then t77 else t78)) else (if j<81 then (if j<80 then t79 else t80) else (if j<82 then t81 else t82))) else (if j<87 then (if j<85 then (if j<84 then t83 else t84) else (if j<86 then t85 else t86)) else (if j<89 then (if j<88 then t87 else t88) else (if j<90 then t89 else t90))))) else (if j<106 then (if j<98 then (if j<94 then (if j<92 then t91 else (if j<93 then t92 else t93)) else (if j<96 then (if j<95 then t94 else t95) else (if j<97 then t96 else t97))) else (if j<102 then (if j<100 then (if j<99 then t98 else t99) else (if j<101 then t100 else t101)) else (if j<104 then (if j<103 then t102 else t103) else (if j<105 then t104 else t105)))) else (if j<114 then (if j<110 then (if j<108 then (if j<107 then t106 else t107) else (if j<109 then t108 else t109)) else (if j<112 then (if j<111 then t110 else t111) else (if j<113 then t112 else t113))) else (if j<118 then (if j<116 then (if j<115 then t114 else t115) else (if j<117 then t116 else t117)) else (if j<120 then (if j<119 then t118 else t119) else (if j<121 then t120 else t121)))))))
def start (j : ℕ) := entry 0x1327c0001302d00012ddf00012ba400012952000126f3000124b00001226d0001201300011dce00011b6300011923000116bd0001146f0001121900010fc300010d6a00010b04000108b30001065e0001040a000101ba0000ff440000fcf90000faa20000f8480000f5e20000f3800000f1290000eec40000ec5d0000ea020000e7bb0000e5600000e2f00000e0a60000de340000dbd50000d9780000d7100000d4a70000d2440000cfec0000cd810000cb1f0000c8c00000c6750000c4090000c1a10000bf3a0000bcd40000ba5f0000b7f00000b57f0000b3220000b0b30000ae4e0000abeb0000a97e0000a6f90000a4940000a22f00009fb300009d4800009acb00009844000095e00000937d0000910600008e8d00008c0b0000898d00008713000084a90000823700007fab00007d3700007ac700007845000075c800007340000070c100006e3f00006bae0000691300006688000064070000618d00005efe00005c78000059d800005756000054bf0000521e00004f9b00004cfd00004a65000047bf000045280000428800003fe500003d3600003a97000037f70000353f0000328d00002fdb00002d2200002a5e000027a7000024df0000221700001f4900001c710000198e000016b6000013bb000010c000000db800000aa50000076c0000040400000000 j
def pc (n : ℕ) := blockQuery masks tables start 8192 (n+1)
theorem oracle : ∀ t≤999000,pc t=t.primeCounting := by
  apply flat_primeCounting (bytes:=1024) (by decide) (by decide)
  · intro j i hi hc
    have bound : j<122 := by omega
    interval_cases j
    · apply buffer_bits (base:=0) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask0
    · apply buffer_bits (base:=8192) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask1
    · apply buffer_bits (base:=16384) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask2
    · apply buffer_bits (base:=24576) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask3
    · apply buffer_bits (base:=32768) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask4
    · apply buffer_bits (base:=40960) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask5
    · apply buffer_bits (base:=49152) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask6
    · apply buffer_bits (base:=57344) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask7
    · apply buffer_bits (base:=65536) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask8
    · apply buffer_bits (base:=73728) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask9
    · apply buffer_bits (base:=81920) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask10
    · apply buffer_bits (base:=90112) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask11
    · apply buffer_bits (base:=98304) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask12
    · apply buffer_bits (base:=106496) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask13
    · apply buffer_bits (base:=114688) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask14
    · apply buffer_bits (base:=122880) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask15
    · apply buffer_bits (base:=131072) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask16
    · apply buffer_bits (base:=139264) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask17
    · apply buffer_bits (base:=147456) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask18
    · apply buffer_bits (base:=155648) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask19
    · apply buffer_bits (base:=163840) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask20
    · apply buffer_bits (base:=172032) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask21
    · apply buffer_bits (base:=180224) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask22
    · apply buffer_bits (base:=188416) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask23
    · apply buffer_bits (base:=196608) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask24
    · apply buffer_bits (base:=204800) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask25
    · apply buffer_bits (base:=212992) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask26
    · apply buffer_bits (base:=221184) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask27
    · apply buffer_bits (base:=229376) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask28
    · apply buffer_bits (base:=237568) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask29
    · apply buffer_bits (base:=245760) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask30
    · apply buffer_bits (base:=253952) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask31
    · apply buffer_bits (base:=262144) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask32
    · apply buffer_bits (base:=270336) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask33
    · apply buffer_bits (base:=278528) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask34
    · apply buffer_bits (base:=286720) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask35
    · apply buffer_bits (base:=294912) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask36
    · apply buffer_bits (base:=303104) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask37
    · apply buffer_bits (base:=311296) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask38
    · apply buffer_bits (base:=319488) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask39
    · apply buffer_bits (base:=327680) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask40
    · apply buffer_bits (base:=335872) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask41
    · apply buffer_bits (base:=344064) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask42
    · apply buffer_bits (base:=352256) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask43
    · apply buffer_bits (base:=360448) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask44
    · apply buffer_bits (base:=368640) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask45
    · apply buffer_bits (base:=376832) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask46
    · apply buffer_bits (base:=385024) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask47
    · apply buffer_bits (base:=393216) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask48
    · apply buffer_bits (base:=401408) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask49
    · apply buffer_bits (base:=409600) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask50
    · apply buffer_bits (base:=417792) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask51
    · apply buffer_bits (base:=425984) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask52
    · apply buffer_bits (base:=434176) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask53
    · apply buffer_bits (base:=442368) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask54
    · apply buffer_bits (base:=450560) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask55
    · apply buffer_bits (base:=458752) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask56
    · apply buffer_bits (base:=466944) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask57
    · apply buffer_bits (base:=475136) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask58
    · apply buffer_bits (base:=483328) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask59
    · apply buffer_bits (base:=491520) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask60
    · apply buffer_bits (base:=499712) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask61
    · apply buffer_bits (base:=507904) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask62
    · apply buffer_bits (base:=516096) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask63
    · apply buffer_bits (base:=524288) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask64
    · apply buffer_bits (base:=532480) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask65
    · apply buffer_bits (base:=540672) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask66
    · apply buffer_bits (base:=548864) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask67
    · apply buffer_bits (base:=557056) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask68
    · apply buffer_bits (base:=565248) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask69
    · apply buffer_bits (base:=573440) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask70
    · apply buffer_bits (base:=581632) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask71
    · apply buffer_bits (base:=589824) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask72
    · apply buffer_bits (base:=598016) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask73
    · apply buffer_bits (base:=606208) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask74
    · apply buffer_bits (base:=614400) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask75
    · apply buffer_bits (base:=622592) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask76
    · apply buffer_bits (base:=630784) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask77
    · apply buffer_bits (base:=638976) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask78
    · apply buffer_bits (base:=647168) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask79
    · apply buffer_bits (base:=655360) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask80
    · apply buffer_bits (base:=663552) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask81
    · apply buffer_bits (base:=671744) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask82
    · apply buffer_bits (base:=679936) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask83
    · apply buffer_bits (base:=688128) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask84
    · apply buffer_bits (base:=696320) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask85
    · apply buffer_bits (base:=704512) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask86
    · apply buffer_bits (base:=712704) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask87
    · apply buffer_bits (base:=720896) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask88
    · apply buffer_bits (base:=729088) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask89
    · apply buffer_bits (base:=737280) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask90
    · apply buffer_bits (base:=745472) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask91
    · apply buffer_bits (base:=753664) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask92
    · apply buffer_bits (base:=761856) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask93
    · apply buffer_bits (base:=770048) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask94
    · apply buffer_bits (base:=778240) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask95
    · apply buffer_bits (base:=786432) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask96
    · apply buffer_bits (base:=794624) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask97
    · apply buffer_bits (base:=802816) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask98
    · apply buffer_bits (base:=811008) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask99
    · apply buffer_bits (base:=819200) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask100
    · apply buffer_bits (base:=827392) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask101
    · apply buffer_bits (base:=835584) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask102
    · apply buffer_bits (base:=843776) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask103
    · apply buffer_bits (base:=851968) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask104
    · apply buffer_bits (base:=860160) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask105
    · apply buffer_bits (base:=868352) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask106
    · apply buffer_bits (base:=876544) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask107
    · apply buffer_bits (base:=884736) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask108
    · apply buffer_bits (base:=892928) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask109
    · apply buffer_bits (base:=901120) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask110
    · apply buffer_bits (base:=909312) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask111
    · apply buffer_bits (base:=917504) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask112
    · apply buffer_bits (base:=925696) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask113
    · apply buffer_bits (base:=933888) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask114
    · apply buffer_bits (base:=942080) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask115
    · apply buffer_bits (base:=950272) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask116
    · apply buffer_bits (base:=958464) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask117
    · apply buffer_bits (base:=966656) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask118
    · apply buffer_bits (base:=974848) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask119
    · apply buffer_bits (base:=983040) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask120
    · apply buffer_bits (base:=991232) psBase_ok _ (by decide) hi (by omega)
      rw [sieveRows_ok,smallFlags_ok]; exact mask121
  · intro j hj
    have bound : j<122 := by omega
    interval_cases j
    · exact tab0
    · exact tab1
    · exact tab2
    · exact tab3
    · exact tab4
    · exact tab5
    · exact tab6
    · exact tab7
    · exact tab8
    · exact tab9
    · exact tab10
    · exact tab11
    · exact tab12
    · exact tab13
    · exact tab14
    · exact tab15
    · exact tab16
    · exact tab17
    · exact tab18
    · exact tab19
    · exact tab20
    · exact tab21
    · exact tab22
    · exact tab23
    · exact tab24
    · exact tab25
    · exact tab26
    · exact tab27
    · exact tab28
    · exact tab29
    · exact tab30
    · exact tab31
    · exact tab32
    · exact tab33
    · exact tab34
    · exact tab35
    · exact tab36
    · exact tab37
    · exact tab38
    · exact tab39
    · exact tab40
    · exact tab41
    · exact tab42
    · exact tab43
    · exact tab44
    · exact tab45
    · exact tab46
    · exact tab47
    · exact tab48
    · exact tab49
    · exact tab50
    · exact tab51
    · exact tab52
    · exact tab53
    · exact tab54
    · exact tab55
    · exact tab56
    · exact tab57
    · exact tab58
    · exact tab59
    · exact tab60
    · exact tab61
    · exact tab62
    · exact tab63
    · exact tab64
    · exact tab65
    · exact tab66
    · exact tab67
    · exact tab68
    · exact tab69
    · exact tab70
    · exact tab71
    · exact tab72
    · exact tab73
    · exact tab74
    · exact tab75
    · exact tab76
    · exact tab77
    · exact tab78
    · exact tab79
    · exact tab80
    · exact tab81
    · exact tab82
    · exact tab83
    · exact tab84
    · exact tab85
    · exact tab86
    · exact tab87
    · exact tab88
    · exact tab89
    · exact tab90
    · exact tab91
    · exact tab92
    · exact tab93
    · exact tab94
    · exact tab95
    · exact tab96
    · exact tab97
    · exact tab98
    · exact tab99
    · exact tab100
    · exact tab101
    · exact tab102
    · exact tab103
    · exact tab104
    · exact tab105
    · exact tab106
    · exact tab107
    · exact tab108
    · exact tab109
    · exact tab110
    · exact tab111
    · exact tab112
    · exact tab113
    · exact tab114
    · exact tab115
    · exact tab116
    · exact tab117
    · exact tab118
    · exact tab119
    · exact tab120
    · exact tab121
  · decide +kernel
  · intro j hj
    have bound : j<121 := by omega
    interval_cases j <;> decide +kernel
end FiroozCount.Flat9
