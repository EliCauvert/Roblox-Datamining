-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GameCollections = script:FindFirstAncestor("GameCollections")
local Parent = GameCollections.Parent
local _ = require(Parent.Style)
local CollectionViewsModule = require(Parent.CollectionViews)
local GameCollectionLayoutCalculatorsModule = require(GameCollections.GameCollectionLayoutCalculators)
local CollectionItemSize = CollectionViewsModule.CollectionViewTypes.CollectionItemSize
local UseCollectionLayoutParamsFunction = CollectionViewsModule.useCollectionLayoutParams
local GameTileLayoutType = require(Parent.GameTile).GameTileTypes.GameTileLayoutType
local Map = {
	[GameTileLayoutType.Event] = CollectionItemSize.Large,
	[GameTileLayoutType.Wide] = CollectionItemSize.Medium,
	[GameTileLayoutType.Narrow] = CollectionItemSize.Small
}

return function(p1, p2, p3, p4, p5)
	-- upvalues: Map (copy), CollectionItemSize (copy), UseCollectionLayoutParamsFunction (copy), GameCollectionLayoutCalculatorsModule (copy)
	return UseCollectionLayoutParamsFunction(Map[p1] or CollectionItemSize.Small, p2, p3, p4, GameCollectionLayoutCalculatorsModule, p5)
end