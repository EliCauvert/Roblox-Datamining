-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagAXBackgroundGenerationModule = require(script.Parent.FFlagAXBackgroundGeneration)
local FFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabledModule = require(script.Parent.FFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled)

return game:DefineFastFlag("AXBackgroundsHideCreateTileWithoutAiEntitlement", false) and (FFlagAXBackgroundGenerationModule and FFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabledModule)