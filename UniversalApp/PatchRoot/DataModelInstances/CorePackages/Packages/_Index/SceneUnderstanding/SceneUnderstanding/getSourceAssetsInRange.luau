-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local FindSourceAssetsFromDescendantModule = require(SceneUnderstanding.findSourceAssetsFromDescendant)
local GetSourceAssetsFromDescendantsModule = require(SceneUnderstanding.getSourceAssetsFromDescendants)
local IsSourceAssetModule = require(SceneUnderstanding.isSourceAsset)
local RangeQueryOptionsModule = require(SceneUnderstanding.options.RangeQueryOptions)

return function(Position, p1)
	-- upvalues: RangeQueryOptionsModule (copy), IsSourceAssetModule (copy), FindSourceAssetsFromDescendantModule (copy), GetSourceAssetsFromDescendantsModule (copy)
	local List = {}
	
	for _, Value in workspace:GetPartBoundsInRadius(Position, RangeQueryOptionsModule.new(p1).maxDistance) do
		if IsSourceAssetModule(Value) or #FindSourceAssetsFromDescendantModule(Value) > 0 then
			table.insert(List, Value)
		end
	end
	return GetSourceAssetsFromDescendantsModule(List)
end