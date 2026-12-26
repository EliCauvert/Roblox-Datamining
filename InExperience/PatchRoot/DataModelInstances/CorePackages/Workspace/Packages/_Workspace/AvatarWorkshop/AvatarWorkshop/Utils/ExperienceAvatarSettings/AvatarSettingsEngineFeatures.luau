-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return {
	isPlaceAvatarRulesSupported = function()
		return game:GetEngineFeature("AvatarSettingsPlaceAvatarRules")
	end,
	isOverridesSchemaSupported = function()
		return game:GetEngineFeature("AvatarSettingsApiCleanup")
	end,
	isClothingOverrideRenamesSupported = function()
		return game:GetEngineFeature("AvatarSettingsClothingOverrideRenames")
	end
}