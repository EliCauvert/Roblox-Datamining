-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagAXBackgroundsOutfitPersistenceModule = require(script.Parent.FFlagAXBackgroundsOutfitPersistence)
local AXBackgroundsOutfitHighlight = game:DefineFastFlag("AXBackgroundsOutfitHighlight", false)

return require(script.Parent.FFlagAXBackgroundsRoot) and (FFlagAXBackgroundsOutfitPersistenceModule and AXBackgroundsOutfitHighlight)