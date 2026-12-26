-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return require(game:GetService("CorePackages").Packages.Rodux).makeActionCreator(script.Name, function(TryingOn, AssetId, AssetTypeId)
	return {
		tryingOn = TryingOn,
		assetId = AssetId,
		assetTypeId = AssetTypeId
	}
end)