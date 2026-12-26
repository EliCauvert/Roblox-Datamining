-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.5ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CryoModule = require(Parent.Cryo)
local DashModule = require(Parent.Dash)
local SignalsModule = require(Parent.Signals)
local HttpService = game:GetService("HttpService")
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local VotesStoreTypesModule = require(script.Parent.VotesStoreTypes)
local VotesUtilsModule = require(script.Parent.VotesUtils)
local DiscoveryUtilsModule = require(Parent.DiscoveryUtils)
local StatusCodes = require(Parent.Http).StatusCodes
local LogResponseErrorFunction = DiscoveryUtilsModule.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtilsModule.DiscoveryEventErrorLogger
local FetchVotesModule = require(script.Parent.fetchVotes)
local FetchUserVoteModule = require(script.Parent.fetchUserVote)
local RequestUserVoteUpdateModule = require(script.Parent.requestUserVoteUpdate)
local SharedFlagsModule = require(Parent.SharedFlags)
local ReasonNotVoteable = VotesStoreTypesModule.ReasonNotVoteable
local FFlagLuaAppInExperienceDetailsPrompt = require(Parent.SharedFlags).FFlagLuaAppInExperienceDetailsPrompt
local FFlagLuaAppDataHydrationUpdateItem = SharedFlagsModule.FFlagLuaAppDataHydrationUpdateItem
local GetGameInfoStoreModule = require(DataHydration.Game.GameInfo.getGameInfoStore)
local UserVoteCacheTtlSeconds = game:DefineFastInt("USER_VOTE_CACHE_TTL_SECONDS", 600)

return function()
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), DashModule (copy), FetchVotesModule (copy), FFlagLuaAppInExperienceDetailsPrompt (copy), VotesUtilsModule (copy), UserVoteCacheTtlSeconds (copy), LogResponseErrorFunction (copy), FetchUserVoteModule (copy), VotesStoreTypesModule (copy), DiscoveryEventErrorLogger (copy), SignalsModule (copy), CryoModule (copy), GetGameInfoStoreModule (copy), RequestUserVoteUpdateModule (copy), HttpService (copy), ReasonNotVoteable (copy), StatusCodes (copy), FFlagLuaAppDataHydrationUpdateItem (copy)
	local DataCacheModule = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		cache = DataCacheModule,
		fetchFn = function(p1)
			-- upvalues: DashModule (upval), FetchVotesModule (upval), FFlagLuaAppInExperienceDetailsPrompt (upval), VotesUtilsModule (upval)
			return FetchVotesModule((DashModule.keys(p1))):andThen(function(Result)
				-- upvalues: FFlagLuaAppInExperienceDetailsPrompt (upval), DashModule (upval), VotesUtilsModule (upval)
				if not Result then
					error("No response")
				end
				if not Result.responseBody or not Result.responseBody.data then
					if FFlagLuaAppInExperienceDetailsPrompt then
						error(`Response Code: {Result.responseCode}`)
					else
						error(`Response Code: {Result.reponseCode}`)
					end
				end
				local T = {}
				DashModule.forEach(Result.responseBody.data, function(p2)
					-- upvalues: VotesUtilsModule (upval), T (copy)
					local Rating = nil
					local UpVotes = p2.upVotes
					local DownVotes = p2.downVotes
					
					if typeof(UpVotes) == "number" and typeof(DownVotes) == "number" then
						Rating = VotesUtilsModule.calculateRating(UpVotes, DownVotes)
					end
					T[tostring(p2.id)] = {
						upVotes = UpVotes,
						downVotes = DownVotes,
						rating = Rating
					}
				end)
				
				return T
			end):catch(function(Err)
				error(`Error requesting votes: {Err}`)
			end)
		end
	})
	local DataCacheModule1 = CreateDataCacheModule(UserVoteCacheTtlSeconds)
	local DataResolverModule1 = CreateDataResolverModule({
		supportsMultiGet = false,
		supportsMutations = true,
		cache = DataCacheModule1,
		logError = function(p1)
			-- upvalues: LogResponseErrorFunction (upval)
			LogResponseErrorFunction("v1/games/votes/user", p1)
		end,
		fetchFn = function(UniverseId, _)
			-- upvalues: FetchUserVoteModule (upval), VotesStoreTypesModule (upval), DiscoveryEventErrorLogger (upval)
			return FetchUserVoteModule(UniverseId):andThen(function(Result)
				-- upvalues: VotesStoreTypesModule (upval), DiscoveryEventErrorLogger (upval), UniverseId (copy)
				local ResponseBody = Result.responseBody
				
				if not VotesStoreTypesModule.userVoteResponseValidator(ResponseBody) then
					DiscoveryEventErrorLogger.reportError("createVotesStore", "Invalid user vote response", { universeId = UniverseId, responseBody = ResponseBody })
					error({ StatusCode = Result.responseCode })
				end
				return ResponseBody
			end)
		end
	})
	
	return {
		fetchVote = DataResolverModule.fetchItem,
		fetchVotes = DataResolverModule.fetchItems,
		getVote = DataResolverModule.getCachedItem,
		getVotes = DataResolverModule.getCachedItems,
		getAndFetchVote = DataResolverModule.getAndFetchItem,
		getAndFetchVotes = DataResolverModule.getAndFetchItems,
		fetchUserVote = DataResolverModule1.fetchItem,
		fetchUserVotes = DataResolverModule1.fetchItems,
		getUserVote = DataResolverModule1.getOptimisticCachedItem,
		getUserVotes = DataResolverModule1.getOptimisticCachedItems,
		getAndFetchUserVote = DataResolverModule1.getOptimisticAndFetchItem,
		getAndFetchUserVotes = DataResolverModule1.getOptimisticAndFetchItems,
		updateUserVote = function(UniverseId, Enabled)
			-- upvalues: SignalsModule (upval), DataResolverModule1 (copy), DataCacheModule (copy), CryoModule (upval), VotesUtilsModule (upval), GetGameInfoStoreModule (upval), RequestUserVoteUpdateModule (upval), HttpService (upval), VotesStoreTypesModule (upval), ReasonNotVoteable (upval), StatusCodes (upval), DiscoveryEventErrorLogger (upval), LogResponseErrorFunction (upval)
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			local OptimisticCachedItem, OptimisticCachedItem2 = DataResolverModule1.getOptimisticCachedItem(UniverseId)
			local DataResult = OptimisticCachedItem and OptimisticCachedItem.data(false)
			local UserVote = if DataResult then DataResult.userVote else nil
			local Item = DataCacheModule.getItem(UniverseId)
			local DataResult1 = Item and Item.data(false)
			
			if not OptimisticCachedItem2 and DataResult and not DataResult.canVote then
				Signal2({
					type = "error",
					reasonForNotVoteable = DataResult.reasonForNotVoteable
				})
				
				return Signal
			end
			DataResolverModule1.setMutation(UniverseId, {
				userVote = if Enabled == nil then CryoModule.None else Enabled
			})
			
			if DataResult1 then
				local NewDownVotes = DataResult1.downVotes + ((if Enabled == false then 1 else 0) - (if UserVote == false then 1 else 0))
				local Largest = math.max(0, DataResult1.upVotes + ((if Enabled == true then 1 else 0) - (if UserVote == true then 1 else 0)))
				local Largest1 = math.max(0, NewDownVotes)
				DataCacheModule.updateItem(UniverseId, {
					upVotes = Largest,
					downVotes = Largest1,
					rating = VotesUtilsModule.calculateRating(Largest, Largest1)
				})
			end
			local ApplyVoteChangeResult = nil
			ApplyVoteChangeResult = GetGameInfoStoreModule(false).applyVoteChange(UniverseId, UserVote, Enabled)
			RequestUserVoteUpdateModule(UniverseId, Enabled):andThen(function(_)
				-- upvalues: DataResolverModule1 (upval), UniverseId (copy), Signal2 (copy), Enabled (copy)
				DataResolverModule1.commitMutation(UniverseId)
				Signal2({ type = "success", userVote = Enabled })
			end):catch(function(Err)
				-- upvalues: DataResolverModule1 (upval), UniverseId (copy), DataResult1 (copy), DataCacheModule (upval), ApplyVoteChangeResult (ref), GetGameInfoStoreModule (upval), HttpService (upval), VotesStoreTypesModule (upval), ReasonNotVoteable (upval), StatusCodes (upval), Signal2 (copy), DiscoveryEventErrorLogger (upval), LogResponseErrorFunction (upval)
				DataResolverModule1.clearMutation(UniverseId)
				
				if DataResult1 then
					DataCacheModule.updateItem(UniverseId, DataResult1)
				end
				if ApplyVoteChangeResult then
					GetGameInfoStoreModule(false).updateGameInfo(UniverseId, ApplyVoteChangeResult)
				end
				local StatusCode = if type(Err) == "table" and Err.StatusCode then Err.StatusCode else nil
				local FloodCheckThresholdMet = nil
				
				if StatusCode then
					local Success, Result = pcall(function()
						-- upvalues: HttpService (upval), Err (copy)
						return HttpService:JSONDecode(Err.Body)
					end)
					
					if Success and Result and Result.errors then
						for _, Error1 in ipairs(Result.errors) do
							if Error1.code == VotesStoreTypesModule.PLAY_GAME_ERROR_CODE then
								FloodCheckThresholdMet = ReasonNotVoteable.PlayGame
							end
						end
					end
					if StatusCode == StatusCodes.TOO_MANY_REQUESTS then
						FloodCheckThresholdMet = ReasonNotVoteable.FloodCheckThresholdMet
					end
				end
				Signal2({
					type = "error",
					reasonForNotVoteable = FloodCheckThresholdMet
				})
				DiscoveryEventErrorLogger.reportError("updateUserVote", "Error updating user vote", {
					universeId = UniverseId,
					statusCode = StatusCode,
					statusMessage = if type(Err) == "table" and Err.StatusMessage then Err.StatusMessage else nil
				})
				LogResponseErrorFunction("v1/games/votes/user-votes", { StatusCode = StatusCode })
			end)
			
			return Signal
		end,
		updateVoteItem = if FFlagLuaAppDataHydrationUpdateItem then function(p1, DownVotes, UpVotes)
			-- upvalues: DataCacheModule (copy), VotesUtilsModule (upval)
			DataCacheModule.updateItem(p1, {
				downVotes = DownVotes,
				upVotes = UpVotes,
				rating = VotesUtilsModule.calculateRating(UpVotes, DownVotes)
			})
		end else nil,
		updateVoteItems = function(List)
			-- upvalues: VotesUtilsModule (upval), DataCacheModule (copy)
			local T = {}
			
			for i, Value in List do
				T[i] = {
					upVotes = Value.upVotes,
					downVotes = Value.downVotes,
					rating = VotesUtilsModule.calculateRating(Value.upVotes, Value.downVotes)
				}
			end
			DataCacheModule.updateItems(T)
		end,
		updateUserVoteItem = if FFlagLuaAppDataHydrationUpdateItem then DataCacheModule1.updateItem else nil,
		updateUserVoteItems = DataCacheModule1.updateItems,
		clear = function()
			-- upvalues: DataCacheModule (copy), DataResolverModule (copy), DataCacheModule1 (copy), DataResolverModule1 (copy)
			DataCacheModule.clear()
			DataResolverModule.clear()
			DataCacheModule1.clear()
			DataResolverModule1.clear()
		end,
		dispose = function()
			-- upvalues: DataCacheModule (copy), DataResolverModule (copy), DataResolverModule1 (copy)
			DataCacheModule.dispose()
			DataResolverModule.dispose()
			DataResolverModule1.dispose()
		end
	}
end