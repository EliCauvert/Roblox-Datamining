-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.5ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local DashModule = require(Parent.Dash)
local DiscoveryUtilsModule = require(Parent.DiscoveryUtils)
local LogResponseErrorFunction = DiscoveryUtilsModule.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtilsModule.DiscoveryEventErrorLogger
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchGameDetailsModule = require(script.Parent.fetchGameDetails)
local GameInfoStoreTypesModule = require(script.Parent.GameInfoStoreTypes)
local TrimFunction = require(Parent.LuauPolyfill).String.trim
local FFlagLuaAppInExperienceDetailsPrompt = require(Parent.SharedFlags).FFlagLuaAppInExperienceDetailsPrompt
local GetFIntLuaAppThrottleRefreshPlayabilityIntervalSecondsFunction = require(Parent.SharedFlags).GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds
local FFlagLuaAppDataHydrationUpdateItem = require(Parent.SharedFlags).FFlagLuaAppDataHydrationUpdateItem
local FFlagSduiUniverseOnlyFetchFetchableFields = require(Parent.SharedFlags).FFlagSduiUniverseOnlyFetchFetchableFields
local FIntLuaAppThrottleRefreshPlayabilityIntervalSeconds = if FFlagLuaAppInExperienceDetailsPrompt then GetFIntLuaAppThrottleRefreshPlayabilityIntervalSecondsFunction() else nil
local Frozen = nil

if FFlagSduiUniverseOnlyFetchFetchableFields then
	local Set = {
		name = true,
		rootPlaceId = true,
		universeId = true,
		playerCount = true,
		totalVisits = true
	}
	
	if FFlagLuaAppInExperienceDetailsPrompt then
		Set.description = true
		Set.creator = true
		Set.isUnavailable = true
	end
	Frozen = table.freeze(Set)
end
local function sanitizeGameInfo(p1)
	-- upvalues: TrimFunction (copy)
	if p1.name then
		p1.name = TrimFunction(p1.name)
	end
	return p1
end

return function()
	-- upvalues: FFlagLuaAppInExperienceDetailsPrompt (copy), CreateDataCacheModule (copy), FIntLuaAppThrottleRefreshPlayabilityIntervalSeconds (copy), sanitizeGameInfo (copy), CreateDataResolverModule (copy), LogResponseErrorFunction (copy), DiscoveryEventErrorLogger (copy), DashModule (copy), FetchGameDetailsModule (copy), GameInfoStoreTypesModule (copy), FFlagLuaAppDataHydrationUpdateItem (copy), Frozen (ref)
	local T = {}
	
	local function indexPlaceId(p1, p2) --[[ Line: 67 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T (copy)
		if p2 and p2.rootPlaceId then
			T[tostring(p2.rootPlaceId)] = p1
		end
	end
	
	local DataCacheModule = if FFlagLuaAppInExperienceDetailsPrompt then CreateDataCacheModule(FIntLuaAppThrottleRefreshPlayabilityIntervalSeconds, nil, { sanitizeItem = sanitizeGameInfo }) else CreateDataCacheModule(nil, nil, { sanitizeItem = sanitizeGameInfo })
	local DataResolverModule = CreateDataResolverModule({
		cache = DataCacheModule,
		logError = if FFlagLuaAppInExperienceDetailsPrompt then function(p1)
			-- upvalues: LogResponseErrorFunction (upval), DiscoveryEventErrorLogger (upval)
			if type(p1) == "table" then
				if p1.responseCode then
					LogResponseErrorFunction("v1/games/universeIds", { StatusCode = tonumber(p1.responseCode) })
				end
				if p1.errorType and p1.errorMessage then
					DiscoveryEventErrorLogger.reportError(p1.errorType, p1.errorMessage, p1.customFields)
				end
			else
				DiscoveryEventErrorLogger.reportError("FetchGameDetailsError", (tostring(p1)))
			end
		end else nil,
		fetchFn = function(p1)
			-- upvalues: DashModule (upval), FetchGameDetailsModule (upval), FFlagLuaAppInExperienceDetailsPrompt (upval), GameInfoStoreTypesModule (upval), T (copy)
			local KeysResult = DashModule.keys(p1)
			
			return FetchGameDetailsModule(KeysResult):andThen(function(Result)
				-- upvalues: FFlagLuaAppInExperienceDetailsPrompt (upval), KeysResult (copy), GameInfoStoreTypesModule (upval), DashModule (upval), T (upval)
				if FFlagLuaAppInExperienceDetailsPrompt then
					if not Result or not Result.responseBody then
						error({
							errorType = "FetchGameDetailsResponseError",
							responseCode = Result and Result.responseCode,
							errorMessage = if Result then "Missing response body" else "No response",
							customFields = { universeIds = KeysResult }
						})
					end
				else
					if not Result then
						error("No response")
					end
					if not Result.responseBody or not Result.responseBody.data then
						error(`Response Code: {Result.reponseCode}`)
					end
				end
				if FFlagLuaAppInExperienceDetailsPrompt then
					local GameInfoResponseValidatorResult, GameInfoResponseValidatorResult2 = GameInfoStoreTypesModule.gameInfoResponseValidator(Result.responseBody)
					
					if not GameInfoResponseValidatorResult then
						error({
							errorType = "FetchGameDetailsResponseInvalidInterface",
							responseCode = Result.responseCode,
							errorMessage = GameInfoResponseValidatorResult2,
							customFields = { universeIds = KeysResult }
						})
					end
				end
				local T1 = {}
				local Data = Result.responseBody.data
				
				if FFlagLuaAppInExperienceDetailsPrompt then
					for _, Entry in Data do
						if Entry then
							T1[tostring(Entry.id)] = {
								name = Entry.name,
								rootPlaceId = tostring(Entry.rootPlaceId),
								universeId = tostring(Entry.id),
								description = Entry.description,
								creator = if Entry.creator then {
									id = tostring(Entry.creator.id),
									name = Entry.creator.name,
									hasVerifiedBadge = Entry.creator.hasVerifiedBadge
								} else nil,
								playerCount = Entry.playing,
								totalVisits = Entry.visits
							}
						end
					end
					for _, Value in KeysResult do
						if not T1[tostring(Value)] then
							T1[tostring(Value)] = { isUnavailable = true }
						end
					end
				else
					DashModule.forEach(Data, function(p2)
						-- upvalues: T1 (copy)
						T1[tostring(p2.id)] = {
							name = p2.name,
							rootPlaceId = tostring(p2.rootPlaceId),
							universeId = tostring(p2.id),
							playerCount = p2.playing,
							totalVisits = p2.visits
						}
					end)
				end
				for i, Value in T1 do
					if Value and Value.rootPlaceId then
						T[tostring(Value.rootPlaceId)] = i
					end
				end
				return T1
			end):catch(function(Err)
				error(Err)
			end)
		end
	})
	
	local function updateGameInfo(p2, p3, p4)
		-- upvalues: T (copy), DataCacheModule (copy), indexPlaceId (copy)
		indexPlaceId(p2, p3)
		DataCacheModule.updateItem(p2, p3, p4)
	end
	
	local function clear()
		-- upvalues: FFlagLuaAppInExperienceDetailsPrompt (upval), DataCacheModule (copy), DataResolverModule (copy)
		if not FFlagLuaAppInExperienceDetailsPrompt then
			DataCacheModule.clear()
			DataResolverModule.clear()
		end
	end
	
	local function dispose()
		-- upvalues: FFlagLuaAppInExperienceDetailsPrompt (upval), DataCacheModule (copy), DataResolverModule (copy)
		if not FFlagLuaAppInExperienceDetailsPrompt then
			DataCacheModule.dispose()
			DataResolverModule.dispose()
		end
	end
	
	return {
		fetchGameInfo = DataResolverModule.fetchItem,
		fetchGameInfos = DataResolverModule.fetchItems,
		getGameInfo = DataResolverModule.getCachedItem,
		getGameInfos = DataResolverModule.getCachedItems,
		getAndFetchGameInfo = DataResolverModule.getAndFetchItem,
		getAndFetchGameInfos = DataResolverModule.getAndFetchItems,
		updateGameInfo = if FFlagLuaAppDataHydrationUpdateItem then updateGameInfo else nil,
		updateGameInfos = function(List, p2)
			-- upvalues: T (copy), DataCacheModule (copy)
			for i, Value in List do
				if Value and Value.rootPlaceId then
					T[tostring(Value.rootPlaceId)] = i
				end
			end
			DataCacheModule.updateItems(List, p2)
		end,
		getUniverseIdForPlaceId = function(p3)
			-- upvalues: T (copy)
			return T[tostring(p3)]
		end,
		fetchableFields = Frozen,
		applyVoteChange = function(p3, Enabled1, Enabled)
			-- upvalues: DataResolverModule (copy), DataCacheModule (copy)
			local CachedItem = DataResolverModule.getCachedItem(p3)
			local DataResult = CachedItem and CachedItem.data(false)
			
			if DataResult and DataResult.totalUpVotes ~= nil then
				local Data = {
					totalUpVotes = DataResult.totalUpVotes,
					totalDownVotes = DataResult.totalDownVotes
				}
				DataCacheModule.updateItem(p3, {
					totalUpVotes = tostring((math.max(0, (tonumber(DataResult.totalUpVotes) or 0) + ((if Enabled == true then 1 else 0) - (if Enabled1 == true then 1 else 0))))),
					totalDownVotes = tostring((math.max(0, (tonumber(DataResult.totalDownVotes) or 0) + ((if Enabled == false then 1 else 0) - (if Enabled1 == false then 1 else 0)))))
				}, false)
				
				return Data
			else
				return nil
			end
		end,
		clear = if FFlagLuaAppInExperienceDetailsPrompt then DataResolverModule.clear else clear,
		dispose = if FFlagLuaAppInExperienceDetailsPrompt then DataResolverModule.dispose else dispose
	}
end