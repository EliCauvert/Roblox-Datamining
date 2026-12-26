-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return require(script:FindFirstAncestor("GameVotesRodux").Parent.Rodux).makeActionCreator(script.Name, function(UniverseId)
	assert(type(UniverseId) == "string", "ClearUserGameVotes: universeId must be a string")
	
	return { universeId = UniverseId }
end)