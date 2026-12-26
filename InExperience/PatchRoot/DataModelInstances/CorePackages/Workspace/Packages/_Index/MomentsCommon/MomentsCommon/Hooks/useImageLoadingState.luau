-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UseAssetFetchStatusFunction = require(script:FindFirstAncestor("MomentsCommon").Parent.RoactUtils).Hooks.useAssetFetchStatus

return function(p1): boolean
	-- upvalues: UseAssetFetchStatusFunction (copy)
	return UseAssetFetchStatusFunction(p1) == Enum.AssetFetchStatus.Success
end