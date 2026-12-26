-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagAXBackgroundsRootModule = require(script.Parent.FFlagAXBackgroundsRoot)
local FFlagAXBackgroundsCustomizeHydrationModule = require(script.Parent.FFlagAXBackgroundsCustomizeHydration)
local FFlagAXBackgroundGenerationResultActionButtonsModule = require(script.Parent.FFlagAXBackgroundGenerationResultActionButtons)
local AXBackgroundGenerationBuildGate = game:DefineFastFlag("AXBackgroundGenerationBuildGate", false)

return if game:DefineFastFlag("AXBackgroundGenerationV2", false) or AXBackgroundGenerationBuildGate then FFlagAXBackgroundsRootModule and FFlagAXBackgroundsCustomizeHydrationModule else FFlagAXBackgroundGenerationResultActionButtonsModule and (FFlagAXBackgroundsRootModule and FFlagAXBackgroundsCustomizeHydrationModule)