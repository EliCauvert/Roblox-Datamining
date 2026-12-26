-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("SocialCarousel").Parent
local ReactModule = require(Parent.React)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local ProfileInsightsStore = require(Parent.DataHydration.ProfileInsights).ProfileInsightsStore
local GameGetGameInfoStoreModule = require(Parent.DataHydration.GameGetGameInfoStore)

return function(p1, p2)
	-- upvalues: ReactModule (copy), ProfileInsightsStore (copy), UseSignalStateFunction (copy), GameGetGameInfoStoreModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(ReactModule.useMemo(function()
		-- upvalues: ProfileInsightsStore (upval), p1 (copy), p2 (copy)
		return ProfileInsightsStore.get().GetProfileInsight(p1, {
			rankingStrategy = "profile_info_boost",
			count = 3,
			skipFetch = not p2
		})
	end, { p1, p2 }).data)
	local IsIsOfflineFrequents: boolean = UseSignalStateResult ~= nil and (UseSignalStateResult.isOfflineFrequents == true or UseSignalStateResult.mostFrequentUniverseId ~= nil)
	local MostFrequentUniverseId = if UseSignalStateResult then UseSignalStateResult.mostFrequentUniverseId else nil
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), MostFrequentUniverseId (copy), GameGetGameInfoStoreModule (upval)
		if p2 and MostFrequentUniverseId ~= nil and MostFrequentUniverseId ~= "" then
			GameGetGameInfoStoreModule(false).getAndFetchGameInfo(MostFrequentUniverseId)
		end
	end, { p2, MostFrequentUniverseId })
	
	return ReactModule.useMemo(function()
		-- upvalues: IsIsOfflineFrequents (copy), MostFrequentUniverseId (copy)
		return {
			hasCoplayHistory = IsIsOfflineFrequents,
			mostFrequentUniverseId = MostFrequentUniverseId
		}
	end, { IsIsOfflineFrequents, MostFrequentUniverseId })
end