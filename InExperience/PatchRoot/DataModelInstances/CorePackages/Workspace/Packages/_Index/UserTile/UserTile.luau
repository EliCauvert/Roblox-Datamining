-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	["jest.config"] = script["jest.config"],
	UserTileEventHandlers = require(script.Components.UserTileEventHandlers),
	UserTile = if game:DefineFastFlag("UserTileAddDataHydrationWrapper", false) then require(script.UserTileEntry.UserTileContainer) else require(script.Components.UserTile),
	LayoutMode = require(script.Enums.LayoutMode)
}