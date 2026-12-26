-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local IsSourceAssetModule = require(script:FindFirstAncestor("SceneUnderstanding").isSourceAsset)

return function(p1)
	-- upvalues: IsSourceAssetModule (copy)
	local Parents = {}
	local Parent = p1.Parent
	while Parent do
		if IsSourceAssetModule(Parent) then
			table.insert(Parents, Parent)
		end
		Parent = Parent.Parent
	end
	return Parents
end