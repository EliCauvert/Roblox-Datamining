-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SafelyAccessPropertyModule = require(script:FindFirstAncestor("SceneUnderstanding").safelyAccessProperty)

return function(p1): boolean
	-- upvalues: SafelyAccessPropertyModule (copy)
	return SafelyAccessPropertyModule(p1, "SourceAssetId", -1) > 0
end