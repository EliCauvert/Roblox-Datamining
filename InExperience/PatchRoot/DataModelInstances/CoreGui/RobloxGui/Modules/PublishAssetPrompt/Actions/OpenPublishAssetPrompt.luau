-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return require(game:GetService("CorePackages").Packages.Rodux).makeActionCreator(script.Name, function(PromptType, AssetInstance, AssetType, Guid, Scopes)
	return {
		promptInfo = {
			promptType = PromptType,
			assetInstance = AssetInstance,
			assetType = AssetType,
			guid = Guid,
			scopes = Scopes
		}
	}
end)