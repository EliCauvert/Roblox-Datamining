local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(Parent.HttpClient)
local StatusCodes = require(Parent.Http).StatusCodes
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local PromiseModule = require(Parent.Promise)
local FFlagAssetUserAuthPollUntilDoneOptionsModule = require(script.Parent.FFlagAssetUserAuthPollUntilDoneOptions)
local FetchAssetUserAuthModule = require(script.Parent.fetchAssetUserAuth)
local _ = require(script.Parent.AssetUserAuthStoreTypes)

local function ALWAYS_REFRESH(): boolean
	return true
end

local function resolvePollSchedule(p1)
	local P0 = p1 or {}
	local IntervalSeconds = P0.intervalSeconds or 2
	local TimeoutSeconds = P0.timeoutSeconds or 60
	
	if IntervalSeconds <= 0 then
		error(`PollOptions.intervalSeconds must be greater than 0, got {IntervalSeconds}`)
	end
	if TimeoutSeconds <= 0 then
		error(`PollOptions.timeoutSeconds must be greater than 0, got {TimeoutSeconds}`)
	end
	return IntervalSeconds, TimeoutSeconds
end

local function _(REQUESTTIMEOUT): boolean
	-- upvalues: StatusCodes (copy)
	return StatusCodes.BAD_REQUEST <= REQUESTTIMEOUT and REQUESTTIMEOUT < StatusCodes.INTERNAL_SERVER_ERROR and (REQUESTTIMEOUT ~= StatusCodes.REQUEST_TIMEOUT and REQUESTTIMEOUT ~= StatusCodes.TOO_MANY_REQUESTS)
end

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), FetchAssetUserAuthModule (copy), FFlagAssetUserAuthPollUntilDoneOptionsModule (copy), resolvePollSchedule (copy), PromiseModule (copy), StatusCodes (copy), ALWAYS_REFRESH (copy)
	local P2 = p1 or {}
	local config = { network = P2.network, baseUrl = P2.baseUrl }
	local config1 = {
		retry = false,
		network = P2.network,
		baseUrl = P2.baseUrl
	}
	local DataCacheModule = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		cache = DataCacheModule,
		fetchFn = function(p2, _)
			-- upvalues: FetchAssetUserAuthModule (upval), config (copy)
			return FetchAssetUserAuthModule.fetchOperation(p2, config)
		end
	})
	
	local function seedAndReturn(Result)
		-- upvalues: DataCacheModule (copy)
		local Path: string = Result.path
		
		if typeof(Path) == "string" and #Path > 0 then
			DataCacheModule.updateItem(string.match(Path, "operations/(.+)$") or Path, Result)
		end
		return Result
	end
	
	return {
		patchAssetIcon = function(p2, p3)
			-- upvalues: FetchAssetUserAuthModule (upval), config (copy), DataCacheModule (copy)
			return FetchAssetUserAuthModule.patchAssetIcon(p2, p3, config):andThen(function(Result)
				-- upvalues: DataCacheModule (upval)
				local Path: string = Result.path
				
				if typeof(Path) == "string" and #Path > 0 then
					DataCacheModule.updateItem(string.match(Path, "operations/(.+)$") or Path, Result)
				end
				return Result
			end)
		end,
		updateIcon = function(p2, p3)
			-- upvalues: FetchAssetUserAuthModule (upval), config (copy), seedAndReturn (copy)
			return FetchAssetUserAuthModule.updateIcon(p2, p3, config):andThen(seedAndReturn)
		end,
		getAsset = function(AssetId, p2)
			-- upvalues: FetchAssetUserAuthModule (upval), config (copy)
			return FetchAssetUserAuthModule.getAsset(AssetId, p2, config)
		end,
		getPreviews = function(p2)
			-- upvalues: FetchAssetUserAuthModule (upval), config (copy)
			return FetchAssetUserAuthModule.getPreviews(p2, config)
		end,
		updatePreviews = function(p2, p3)
			-- upvalues: FetchAssetUserAuthModule (upval), config (copy), seedAndReturn (copy)
			return FetchAssetUserAuthModule.updatePreviews(p2, p3, config):andThen(seedAndReturn)
		end,
		createImageAsset = function(p2, p3, p4)
			-- upvalues: FetchAssetUserAuthModule (upval), config (copy), seedAndReturn (copy)
			return FetchAssetUserAuthModule.createImageAsset(p2, p3, p4, config):andThen(seedAndReturn)
		end,
		pollUntilDone = function(p2, p3)
			-- upvalues: FFlagAssetUserAuthPollUntilDoneOptionsModule (upval), resolvePollSchedule (upval), PromiseModule (upval), FetchAssetUserAuthModule (upval), config (copy), DataCacheModule (copy)
			local Delay = nil
			local Largest = nil
			
			if FFlagAssetUserAuthPollUntilDoneOptionsModule then
				local ResolvePollScheduleResult2
				Delay, ResolvePollScheduleResult2 = resolvePollSchedule(p3)
				Largest = math.max(1, (math.ceil(ResolvePollScheduleResult2 / Delay)))
			else
				Delay = 2
				Largest = 30
			end
			local Match = nil
			
			if typeof(p2) == "string" then
				Match = p2
			else
				local Path = p2.path or ""
				Match = string.match(Path, "operations/(.+)$") or (p2.operationId or Path)
			end
			return PromiseModule.new(function(Callback, Callback1)
				-- upvalues: Match (ref), FetchAssetUserAuthModule (upval), config (upval), DataCacheModule (upval), Largest (ref), Delay (ref)
				local Count = 0
				local Count1 = 0
				
				local function poll()
					-- upvalues: Count (ref), Match (upval), FetchAssetUserAuthModule (upval), config (upval), DataCacheModule (upval), Count1 (ref), Callback1 (copy), Callback (copy), Largest (upval), Delay (upval), poll (copy)
					Count += 1
					local Match1 = Match
					FetchAssetUserAuthModule.fetchOperation(Match1, config):andThen(function(Result)
						-- upvalues: DataCacheModule (upval), Match1 (copy)
						DataCacheModule.updateItem(Match1, Result)
						
						return Result
					end):andThen(function(Result)
						-- upvalues: Count1 (upval), Callback1 (upval), Callback (upval), Count (upval), Largest (upval), Match (upval), Delay (upval), poll (upval)
						Count1 = 0
						
						if Result.done then
							if Result.error then
								Callback1(Result.error.message or "Operation failed")
								
								return
							else
								Callback({ status = "done", operation = Result })
								
								return
							end
						elseif Largest <= Count then
							Callback({ status = "timed_out", operationId = Match })
							
							return
						else
							task.delay(Delay, poll)
						end
					end):catch(function(Err)
						-- upvalues: Count1 (upval), Delay (upval), poll (upval), Callback1 (upval)
						Count1 += 1
						
						if Count1 <= 3 then
							task.delay(Delay * math.pow(2, Count1 - 1), poll)
							
							return
						else
							Callback1(Err)
						end
					end)
				end
				
				poll()
			end)
		end,
		pollModeration = function(AssetId, p2)
			-- upvalues: resolvePollSchedule (upval), PromiseModule (upval), FetchAssetUserAuthModule (upval), config1 (copy), StatusCodes (upval)
			local ResolvePollScheduleResult, ResolvePollScheduleResult2 = resolvePollSchedule(p2)
			
			return PromiseModule.new(function(Callback1, _, Callback: (any) -> ())
				-- upvalues: ResolvePollScheduleResult2 (copy), AssetId (copy), ResolvePollScheduleResult (copy), FetchAssetUserAuthModule (upval), config1 (upval), StatusCodes (upval)
				local Flag = false
				local v1 = nil
				local DelayedThread = nil
				local Total = 0
				local Count = 0
				Callback(function()
					-- upvalues: Flag (ref), v1 (ref), DelayedThread (ref)
					Flag = true
					
					if v1 ~= nil then
						v1:cancel()
					end
					if DelayedThread ~= nil then
						task.cancel(DelayedThread)
					end
				end)
				local v2 = nil
				
				local function _(Delay)
					-- upvalues: Total (ref), ResolvePollScheduleResult2 (upval), Callback1 (copy), AssetId (upval), DelayedThread (ref), v2 (ref)
					if ResolvePollScheduleResult2 <= Total + Delay then
						Callback1({ status = "timed_out", assetId = AssetId })
						
						return
					else
						Total += Delay
						DelayedThread = task.delay(Delay, v2)
					end
				end
				
				local _ = function()
					-- upvalues: Count (ref), ResolvePollScheduleResult (upval), Total (ref), ResolvePollScheduleResult2 (upval), Callback1 (copy), AssetId (upval), DelayedThread (ref), v2 (ref)
					Count += 1
					local ScaledResolvePollScheduleResult = ResolvePollScheduleResult * math.pow(2, math.min(Count, 3) - 1)
					
					if ResolvePollScheduleResult2 <= Total + ScaledResolvePollScheduleResult then
						Callback1({ status = "timed_out", assetId = AssetId })
						
						return
					else
						Total += ScaledResolvePollScheduleResult
						DelayedThread = task.delay(ScaledResolvePollScheduleResult, v2)
					end
				end
				
				v2 = function()
					-- upvalues: DelayedThread (ref), Flag (ref), FetchAssetUserAuthModule (upval), AssetId (upval), config1 (upval), v1 (ref), Count (ref), ResolvePollScheduleResult (upval), Total (ref), ResolvePollScheduleResult2 (upval), Callback1 (copy), v2 (ref), StatusCodes (upval)
					DelayedThread = nil
					
					if not Flag then
						local ModerationResultAsset = FetchAssetUserAuthModule.getAsset(AssetId, "moderationResult", config1)
						v1 = ModerationResultAsset
						ModerationResultAsset:andThen(function(Result)
							-- upvalues: Flag (upval), Count (upval), ResolvePollScheduleResult (upval), Total (upval), ResolvePollScheduleResult2 (upval), Callback1 (upval), AssetId (upval), DelayedThread (upval), v2 (upval)
							if Flag then return end
							if typeof(Result) == "table" then
								Count = 0
								local ModerationResult = Result.moderationResult
								local ModerationState = if ModerationResult then ModerationResult.moderationState else nil
								
								if ModerationState == "Approved" then
									Callback1({ status = "approved", asset = Result })
									
									return
								end
								if ModerationState ~= nil and ModerationState ~= "Reviewing" then
									Callback1({ status = "rejected", asset = Result })
									
									return
								end
								if ResolvePollScheduleResult2 <= Total + ResolvePollScheduleResult then
									Callback1({ status = "timed_out", assetId = AssetId })
									
									return
								else
									Total += ResolvePollScheduleResult
									DelayedThread = task.delay(ResolvePollScheduleResult, v2)
									
									return
								end
							else
								Count += 1
								local ScaledResolvePollScheduleResult = ResolvePollScheduleResult * math.pow(2, math.min(Count, 3) - 1)
								
								if ResolvePollScheduleResult2 <= Total + ScaledResolvePollScheduleResult then
									Callback1({ status = "timed_out", assetId = AssetId })
									
									return
								else
									Total += ScaledResolvePollScheduleResult
									DelayedThread = task.delay(ScaledResolvePollScheduleResult, v2)
								end
							end
						end, function(p3)
							-- upvalues: Flag (upval), StatusCodes (upval), Callback1 (upval), AssetId (upval), Count (upval), ResolvePollScheduleResult (upval), Total (upval), ResolvePollScheduleResult2 (upval), DelayedThread (upval), v2 (upval)
							if Flag then return end
							local Response = if typeof(p3) == "table" then p3.response else nil
							
							if Response ~= nil then
								local StatusCode = Response.statusCode
								
								if StatusCodes.BAD_REQUEST <= StatusCode and (StatusCode < StatusCodes.INTERNAL_SERVER_ERROR and (StatusCode ~= StatusCodes.REQUEST_TIMEOUT and StatusCode ~= StatusCodes.TOO_MANY_REQUESTS)) then
									Callback1({
										status = "failed",
										assetId = AssetId,
										statusCode = Response.statusCode
									})
									
									return
								end
							end
							Count += 1
							local ScaledResolvePollScheduleResult = ResolvePollScheduleResult * math.pow(2, math.min(Count, 3) - 1)
							
							if ResolvePollScheduleResult2 <= Total + ScaledResolvePollScheduleResult then
								Callback1({ status = "timed_out", assetId = AssetId })
								
								return
							else
								Total += ScaledResolvePollScheduleResult
								DelayedThread = task.delay(ScaledResolvePollScheduleResult, v2)
							end
						end)
						
						return
					end
				end
				
				v2()
			end)
		end,
		getOperation = DataResolverModule.getCachedItem,
		fetchOperation = DataResolverModule.fetchItem,
		getAndFetchOperation = function(p2)
			-- upvalues: DataResolverModule (copy), ALWAYS_REFRESH (upval)
			return DataResolverModule.getAndFetchItem(p2, ALWAYS_REFRESH)
		end,
		refreshOperation = function(p2)
			-- upvalues: FetchAssetUserAuthModule (upval), config (copy), DataCacheModule (copy)
			return FetchAssetUserAuthModule.fetchOperation(p2, config):andThen(function(Result)
				-- upvalues: DataCacheModule (upval), p2 (copy)
				DataCacheModule.updateItem(p2, Result)
				
				return Result
			end)
		end,
		updateOperation = DataCacheModule.updateItem,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end