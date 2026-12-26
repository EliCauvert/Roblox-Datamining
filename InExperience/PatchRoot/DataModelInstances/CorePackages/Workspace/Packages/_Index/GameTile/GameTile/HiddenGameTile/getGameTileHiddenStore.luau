-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CreateGameTileHiddenStoreModule = require(script:FindFirstAncestor("GameTile").HiddenGameTile.createGameTileHiddenStore)
local T = {}

return function(Key)
	-- upvalues: T (copy), CreateGameTileHiddenStoreModule (copy)
	local Entry = T[Key]
	
	if Entry == nil then
		T[Key] = CreateGameTileHiddenStoreModule()
		Entry = T[Key]
	end
	return Entry
end