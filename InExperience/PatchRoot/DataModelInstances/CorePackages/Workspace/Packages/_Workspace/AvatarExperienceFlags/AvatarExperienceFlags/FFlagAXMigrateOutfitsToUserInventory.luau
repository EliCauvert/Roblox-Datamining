-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FFlagAXInventoryDurablesSupportModule = require(script.Parent.FFlagAXInventoryDurablesSupport)
local FFlagAXAvatarEditorStoresContextModule = require(script.Parent.FFlagAXAvatarEditorStoresContext)

return game:DefineFastFlag("AXMigrateOutfitsToUserInventory2", false) and (FFlagAXInventoryDurablesSupportModule and FFlagAXAvatarEditorStoresContextModule)