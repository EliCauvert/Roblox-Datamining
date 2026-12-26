-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagAXCatalogBackgroundsSupportModule = require(script.Parent.FFlagAXCatalogBackgroundsSupport)
local FFlagAXBackgroundsEndTryOnOnSelectModule = require(script.Parent.FFlagAXBackgroundsEndTryOnOnSelect)
local FFlagAXSlotsScrollAwayOnlyWithSlotsModule = require(script.Parent.FFlagAXSlotsScrollAwayOnlyWithSlots)
local AXBackgroundsYouMayAlsoLike = game:DefineFastFlag("AXBackgroundsYouMayAlsoLike", false)

return require(script.Parent.FFlagAXBackgroundsCustomizeHydration) and (FFlagAXCatalogBackgroundsSupportModule and (FFlagAXBackgroundsEndTryOnOnSelectModule and (FFlagAXSlotsScrollAwayOnlyWithSlotsModule and AXBackgroundsYouMayAlsoLike)))