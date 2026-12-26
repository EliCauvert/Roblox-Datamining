-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagAXRefetchInventoryOnUpdateModule = require(script.Parent.FFlagAXRefetchInventoryOnUpdate)
local FFlagAXSkipTapDetectionModule = require(script.Parent.FFlagAXSkipTapDetection)
local FFlagAXSpawnEffectsModule = require(script.Parent.FFlagAXSpawnEffects)

return game:DefineFastFlag("AXSpawnEffectTilesForSubscribers", false) and (FFlagAXSpawnEffectsModule and (FFlagAXRefetchInventoryOnUpdateModule and FFlagAXSkipTapDetectionModule))