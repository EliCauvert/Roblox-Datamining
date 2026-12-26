-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return require(game:GetService("CorePackages").Packages.Rodux).createReducer({ tryingOn = false, assetId = nil, assetTypeId = nil }, {
	[require(script.Parent.Parent.Actions.SetTryingOnInfo).name] = function(_, p1)
		return {
			tryingOn = p1.tryingOn,
			assetId = p1.assetId,
			assetTypeId = p1.assetTypeId
		}
	end
})