-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GameTile = script:FindFirstAncestor("GameTile")
local GameTileLayoutType = require(GameTile.GameTileTypes).GameTileLayoutType
local CollectionItemSize = require(GameTile.Parent.CollectionViews).CollectionViewTypes.CollectionItemSize

return function(Event)
	-- upvalues: GameTileLayoutType (copy), CollectionItemSize (copy)
	return if Event == GameTileLayoutType.Narrow then CollectionItemSize.Small elseif Event == GameTileLayoutType.Wide then CollectionItemSize.Medium elseif Event == GameTileLayoutType.Event then CollectionItemSize.Large else CollectionItemSize.Small
end