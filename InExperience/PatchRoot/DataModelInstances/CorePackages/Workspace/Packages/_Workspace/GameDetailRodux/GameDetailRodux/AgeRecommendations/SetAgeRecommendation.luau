-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return require(script:FindFirstAncestor("GameDetailRodux").Parent.Rodux).makeActionCreator(script.Name, function(UniverseId, AgeRecommendationDetails)
	return {
		universeId = UniverseId,
		ageRecommendationDetails = AgeRecommendationDetails
	}
end)