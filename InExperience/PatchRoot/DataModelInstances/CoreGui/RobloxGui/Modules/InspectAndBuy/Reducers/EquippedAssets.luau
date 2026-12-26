-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return require(game:GetService("CorePackages").Packages.Rodux).createReducer({}, {
	[require(script.Parent.Parent.Actions.SetEquippedAssets).name] = function(_, p1)
		local T = {}
		
		for _, EquippedAsset in ipairs(p1.equippedAssets) do
			T[tostring(EquippedAsset.assetId)] = true
		end
		return T
	end
})