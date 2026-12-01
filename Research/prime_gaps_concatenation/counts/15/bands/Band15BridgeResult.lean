import Band15BridgePart0
import Band15BridgePart1
import Band15BridgePart2
import Band15BridgePart3
import Band15BridgePart4
import Band15BridgePart5
import Band15BridgePart6
import Band15BridgePart7
import Band15BridgePart8
import Band15BridgePart9
import Band15BridgePart10
import Band15BridgePart11
import Band15BridgePart12
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo15
theorem Band15Bridgeband49938_6 : layerSum 999999999999999 400000 49938 6=(-358224525:ℤ) := layer_join 999999999999999 400000 49938 2 4 (-179152891:ℤ) (-179071634:ℤ) hBand15Bridgel49939 hBand15Bridgel49943
theorem Band15Bridgeband49935_9 : layerSum 999999999999999 400000 49935 9=(-537446729:ℤ) := layer_join 999999999999999 400000 49935 3 6 (-179222204:ℤ) (-358224525:ℤ) hBand15Bridgel49937 Band15Bridgeband49938_6
theorem Band15Bridgeband49958_36 : layerSum 999999999999999 400000 49958 36=(-357274209:ℤ) := layer_join 999999999999999 400000 49958 34 2 (-178671729:ℤ) (-178602480:ℤ) hBand15Bridgel49991 hBand15Bridgel49993
theorem Band15Bridgeband49944_50 : layerSum 999999999999999 400000 49944 50=(-536205003:ℤ) := layer_join 999999999999999 400000 49944 14 36 (-178930794:ℤ) (-357274209:ℤ) hBand15Bridgel49957 Band15Bridgeband49958_36
theorem Band15Bridgeband49935_59 : layerSum 999999999999999 400000 49935 59=(-1073651732:ℤ) := layer_join 999999999999999 400000 49935 9 50 (-537446729:ℤ) (-536205003:ℤ) Band15Bridgeband49935_9 Band15Bridgeband49944_50
theorem Band15Bridgeband50000_24 : layerSum 999999999999999 400000 50000 24=(-356574769:ℤ) := layer_join 999999999999999 400000 50000 22 2 (-178322064:ℤ) (-178252705:ℤ) hBand15Bridgel50021 hBand15Bridgel50023
theorem Band15Bridgeband49994_30 : layerSum 999999999999999 400000 49994 30=(-535084164:ℤ) := layer_join 999999999999999 400000 49994 6 24 (-178509395:ℤ) (-356574769:ℤ) hBand15Bridgel49999 Band15Bridgeband50000_24
theorem Band15Bridgeband50024_24 : layerSum 999999999999999 400000 50024 24=(-356131799:ℤ) := layer_join 999999999999999 400000 50024 10 14 (-178135844:ℤ) (-177995955:ℤ) hBand15Bridgel50033 hBand15Bridgel50047
theorem Band15Bridgeband50048_17 : layerSum 999999999999999 400000 50048 17=(-355761008:ℤ) := layer_join 999999999999999 400000 50048 4 13 (-177915166:ℤ) (-177845842:ℤ) hBand15Bridgel50051 Band15Bridgeband50052_13
theorem Band15Bridgeband50024_41 : layerSum 999999999999999 400000 50024 41=(-711892807:ℤ) := layer_join 999999999999999 400000 50024 24 17 (-356131799:ℤ) (-355761008:ℤ) Band15Bridgeband50024_24 Band15Bridgeband50048_17
theorem Band15Bridgeband49994_71 : layerSum 999999999999999 400000 49994 71=(-1246976971:ℤ) := layer_join 999999999999999 400000 49994 30 41 (-535084164:ℤ) (-711892807:ℤ) Band15Bridgeband49994_30 Band15Bridgeband50024_41
theorem Band15Bridgeband49935_130 : layerSum 999999999999999 400000 49935 130=(-2320628703:ℤ) := layer_join 999999999999999 400000 49935 59 71 (-1073651732:ℤ) (-1246976971:ℤ) Band15Bridgeband49935_59 Band15Bridgeband49994_71
theorem Band15BridgeExact : layerSum 999999999999999 400000 49935 130=(-2320628703:ℤ) := Band15Bridgeband49935_130
end FiroozCount.Lmo15
#print axioms FiroozCount.Lmo15.Band15BridgeExact
