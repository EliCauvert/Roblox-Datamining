-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local GameInfosRodux = script:FindFirstAncestor("GameInfosRodux")
local GameInfosReducerModule = require(GameInfosRodux.GameInfosReducer)
local AddGamesModule = require(GameInfosRodux.AddGames)
local SyncGameInfosToStoreModule = require(GameInfosRodux.syncGameInfosToStore)
local Parent = GameInfosRodux.Parent
local TutilsModule = require(Parent.tutils)
local DataHydrationModule = require(Parent.DataHydration)
local _ = require(Parent.DiscoveryTypes)

return function(_, p1, List, Callback, Callback1, Callback2)
	-- upvalues: GameInfosReducerModule (copy), TutilsModule (copy), AddGamesModule (copy), SyncGameInfosToStoreModule (copy), DataHydrationModule (copy)
	local PersonalizationEntry = p1:getState().Personalization[GameInfosReducerModule.key]
	local T = {}
	local UniverseIds = {}
	local T1 = {}
	
	for _, Value in List do
		Callback(Value):match(function(p2)
			-- upvalues: T1 (copy), TutilsModule (upval), PersonalizationEntry (copy), T (copy), Callback2 (copy), UniverseIds (copy), Callback1 (copy), Value (copy)
			local UniverseId = p2.universeId
			T1[UniverseId] = p2
			
			if not TutilsModule.shallowEqual(p2, PersonalizationEntry[UniverseId]) then
				T[UniverseId] = p2
				
				if not Callback2 or Callback2(UniverseId) then
					table.insert(UniverseIds, UniverseId)
				end
			end
			if Callback1 then
				Callback1(Value, p2)
			end
		end):matchError(function(p2)
			warn(`parseAndAddGameInfos could not parse gameInfo: {p2}`)
		end)
	end
	if next(T) then
		p1:dispatch(AddGamesModule(T))
	end
	if next(T1) then
		SyncGameInfosToStoreModule(T1)
	end
	if #UniverseIds > 0 then
		DataHydrationModule.Game.getGameIconStore(false).getAndFetchGameIcons(UniverseIds)
	end
end