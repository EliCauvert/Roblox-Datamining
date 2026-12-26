-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local CoreScriptsRoactCommon = script:FindFirstAncestor("CoreScriptsRoactCommon")
local Parent = CoreScriptsRoactCommon.Parent
local DataHydrationModule = require(Parent.DataHydration)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ReactModule = require(Parent.React)
local Default = require(CoreScriptsRoactCommon.Traversal.LocalTraversalHistory).default
local GetGameInfoStoreFunction = DataHydrationModule.Game.getGameInfoStore
local GetVotesStoreFunction = DataHydrationModule.Game.getVotesStore

local function getNMostRecentUniqueUniverseIds(List, _)
	local List1 = {}
	local T = {}
	
	for _, Value in List do
		if not T[Value] then
			T[Value] = true
			table.insert(List1, Value)
		end
	end
	return List1
end

local function getHistoryInfo(HistoryInfo, p1)
	return {
		name = HistoryInfo.name,
		placeId = tonumber(HistoryInfo.rootPlaceId),
		universeId = tonumber(HistoryInfo.universeId),
		rating = p1.rating
	}
end

return function(p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy), Default (copy), getNMostRecentUniqueUniverseIds (copy), GetGameInfoStoreFunction (copy), GetVotesStoreFunction (copy), SignalsReactModule (copy)
	local p2 = p1 or 2
	
	return (SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Default (upval), p2 (copy), getNMostRecentUniqueUniverseIds (upval), GetGameInfoStoreFunction (upval), GetVotesStoreFunction (upval)
		return (SignalsModule.createComputed(function(p3)
			-- upvalues: Default (upval), p2 (upval), getNMostRecentUniqueUniverseIds (upval), GetGameInfoStoreFunction (upval), GetVotesStoreFunction (upval)
			local List = {}
			local NMostRecentUniqueUniverseIds = getNMostRecentUniqueUniverseIds(Default:getUniverseHistorySignal(p2)(p3), p2)
			local AndFetchGameInfos = GetGameInfoStoreFunction(p3).getAndFetchGameInfos(NMostRecentUniqueUniverseIds)
			local AndFetchVotes = GetVotesStoreFunction(p3).getAndFetchVotes(NMostRecentUniqueUniverseIds)
			
			for _, NMostRecentUniqueUniverseId in NMostRecentUniqueUniverseIds do
				local DataResult = if AndFetchGameInfos[NMostRecentUniqueUniverseId] and AndFetchGameInfos[NMostRecentUniqueUniverseId].data then AndFetchGameInfos[NMostRecentUniqueUniverseId].data(p3) else nil
				local DataResult1 = if AndFetchVotes[NMostRecentUniqueUniverseId] and AndFetchVotes[NMostRecentUniqueUniverseId].data then AndFetchVotes[NMostRecentUniqueUniverseId].data(p3) else nil
				
				if DataResult and DataResult1 then
					table.insert(List, {
						name = DataResult.name,
						placeId = tonumber(DataResult.rootPlaceId),
						universeId = tonumber(DataResult.universeId),
						rating = DataResult1.rating
					})
				end
			end
			return List
		end))
	end, { p2, GetGameInfoStoreFunction, GetVotesStoreFunction }))))
end