-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ConstantsModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Constants)

return function(p1): boolean
	-- upvalues: ConstantsModule (copy)
	return ConstantsModule.LAYERED_ASSET_TYPES[p1] ~= nil
end