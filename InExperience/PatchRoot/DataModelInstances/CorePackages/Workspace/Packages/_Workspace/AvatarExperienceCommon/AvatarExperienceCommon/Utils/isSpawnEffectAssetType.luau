-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ConstantsModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Constants)

return function(SpawnEffectAssetTypeIdString): boolean
	-- upvalues: ConstantsModule (copy)
	return SpawnEffectAssetTypeIdString == ConstantsModule.SPAWN_EFFECT_ASSET_TYPE_ID_STRING
end