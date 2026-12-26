-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SignalsReactModule = require(Parent.SignalsReact)
local DataHydrationModule = require(Parent.DataHydration)
local GetGameInfoStoreFunction = DataHydrationModule.Game.getGameInfoStore
local GetVotesStoreFunction = DataHydrationModule.Game.getVotesStore
local DataStatus = DataHydrationModule.DataStatus

return function(p1)
	-- upvalues: GetGameInfoStoreFunction (copy), GetVotesStoreFunction (copy), SignalsReactModule (copy), DataStatus (copy)
	local Text = tostring(p1)
	local AndFetchGameInfo = GetGameInfoStoreFunction(false).getAndFetchGameInfo(Text)
	local AndFetchVote = GetVotesStoreFunction(false).getAndFetchVote(Text)
	local UseSignalStateResult = SignalsReactModule.useSignalState(AndFetchGameInfo.data)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(AndFetchGameInfo.status)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(AndFetchVote.data)
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(AndFetchVote.status)
	local IsUseSignalStateResultMatch = UseSignalStateResult1 == DataStatus.NotReady
	
	return {
		visits = if UseSignalStateResult == nil then nil else UseSignalStateResult.totalVisits,
		players = if UseSignalStateResult == nil then nil else UseSignalStateResult.playerCount,
		likes = if UseSignalStateResult2 == nil then nil else UseSignalStateResult2.upVotes,
		visitsLoading = IsUseSignalStateResultMatch,
		playersLoading = IsUseSignalStateResultMatch,
		likesLoading = UseSignalStateResult3 == DataStatus.NotReady
	}
end