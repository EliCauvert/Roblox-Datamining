-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagAXMigrateOutfitsToUserInventoryModule = require(script.Parent.FFlagAXMigrateOutfitsToUserInventory)
local MakeupOutfitsEngineFeature = game:GetEngineFeature("MakeupOutfits")

return game:DefineFastFlag("AXOutfitPageRevamp3", false) and (FFlagAXMigrateOutfitsToUserInventoryModule and MakeupOutfitsEngineFeature)