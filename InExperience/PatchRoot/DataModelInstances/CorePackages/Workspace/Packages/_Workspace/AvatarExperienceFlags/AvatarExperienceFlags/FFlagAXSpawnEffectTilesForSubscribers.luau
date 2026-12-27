local FFlagAXRefetchInventoryOnUpdateModule = require(script.Parent.FFlagAXRefetchInventoryOnUpdate)
local FFlagAXSkipTapDetectionModule = require(script.Parent.FFlagAXSkipTapDetection)
local FFlagAXSpawnEffectsModule = require(script.Parent.FFlagAXSpawnEffects)

return game:DefineFastFlag("AXSpawnEffectTilesForSubscribers", false) and (FFlagAXSpawnEffectsModule and (FFlagAXRefetchInventoryOnUpdateModule and FFlagAXSkipTapDetectionModule))