-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.Rodux).makeActionCreator(script.Name, function(p1)
	return {
		hydratedBundles = p1.hydratedBundles,
		assetsInBundle = p1.assetsInBundle,
		hydratedAssets = p1.hydratedAssets
	}
end)