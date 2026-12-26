-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")

return require(ExpChatShared.Parent.Rodux).createReducer(nil, {
	[require(ExpChatShared.Actions.LocalTeamChanged).name] = function(_, p1)
		return p1.team
	end,
	[require(ExpChatShared.Actions.ClientAppLoaded).name] = function(_, p1)
		return p1.team
	end
})