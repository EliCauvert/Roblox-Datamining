-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local IsSourceAssetModule = require(SceneUnderstanding.isSourceAsset)
local FindSourceAssetsFromDescendantModule = require(SceneUnderstanding.findSourceAssetsFromDescendant)

return function(List)
	-- upvalues: IsSourceAssetModule (copy), FindSourceAssetsFromDescendantModule (copy)
	local List1 = {}
	
	for _, Value in List do
		if IsSourceAssetModule(Value) then
			table.insert(List1, Value)
		end
		for _, Value1 in FindSourceAssetsFromDescendantModule(Value) do
			if not table.find(List1, Value1) then
				table.insert(List1, Value1)
			end
		end
	end
	return List1
end