-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return require(game:GetService("CorePackages").Packages.Rodux).createReducer({ viewingDetails = false, assetId = nil }, {
	[require(script.Parent.Parent.Actions.SetDetailsInformation).name] = function(_, p1)
		return { viewingDetails = p1.viewingDetails, assetId = p1.assetId }
	end
})