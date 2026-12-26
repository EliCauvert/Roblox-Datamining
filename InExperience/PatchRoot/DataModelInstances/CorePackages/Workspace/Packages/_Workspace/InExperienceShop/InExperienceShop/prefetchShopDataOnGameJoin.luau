-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local SignalsModule = require(InExperienceShop.Parent.Signals)
local ConstantsModule = require(InExperienceShop.Constants)
local _ = require(InExperienceShop.Types)
local FFlagEnableShopPrefetchModule = require(InExperienceShop.Flags.FFlagEnableShopPrefetch)
local FFlagShopPrefetchProductInfoModule = require(InExperienceShop.Flags.FFlagShopPrefetchProductInfo)
local FIntShopPrefetchMaxRetriesModule = require(InExperienceShop.Flags.FIntShopPrefetchMaxRetries)
local FIntShopPrefetchRetryBackoffMsModule = require(InExperienceShop.Flags.FIntShopPrefetchRetryBackoffMs)
local FIntShopPrefetchDelayMsModule = require(InExperienceShop.Flags.FIntShopPrefetchDelayMs)
local GetInExperienceShopStoreModule = require(InExperienceShop.Stores.getInExperienceShopStore)
local WhenJoinSettlesModule = require(InExperienceShop.Internal.whenJoinSettles)
local SchedulePrefetchDelayModule = require(InExperienceShop.Internal.schedulePrefetchDelay)
local ScheduleRetryModule = require(InExperienceShop.Internal.scheduleRetry)
local LogCounterModule = require(InExperienceShop.Internal.logCounter)
local ShopDebugLoggerModule = require(InExperienceShop.Internal.ShopDebugLogger)
local PrefetchOnJoinFiredFallbackPathCounterModule = require(InExperienceShop.Events.PrefetchOnJoinFiredFallbackPathCounter)
local PrefetchOnJoinFiredPrimaryPathCounterModule = require(InExperienceShop.Events.PrefetchOnJoinFiredPrimaryPathCounter)
local PrefetchOnJoinRetriedCounterModule = require(InExperienceShop.Events.PrefetchOnJoinRetriedCounter)

local function hasNonSyntheticCategory(List): boolean
	-- upvalues: ConstantsModule (copy)
	for _, Value in List do
		if Value.id ~= ConstantsModule.HOME_CATEGORY_ID then
			return true
		end
	end
	return false
end

local function awaitPrefetchOutcome(p1)
	-- upvalues: GetInExperienceShopStoreModule (copy), SignalsModule (copy)
	local InExperienceShopStoreModule = GetInExperienceShopStoreModule(false)
	local Enabled = false
	local Effect = nil
	Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: Enabled (ref), InExperienceShopStoreModule (copy), p1 (copy), Effect (ref)
		if Enabled then return end
		if not InExperienceShopStoreModule.getLoading(p2) then
			local Categories = InExperienceShopStoreModule.getCategories(p2)
			local Error = InExperienceShopStoreModule.getError(p2)
			Enabled = true
			task.spawn(function()
				-- upvalues: p1 (upval), Error (copy), Categories (copy)
				p1(Error, Categories)
			end)
			task.defer(function()
				-- upvalues: Effect (upval)
				if Effect then
					Effect()
				end
			end)
		end
	end)
end

local function triggerPrefetch(p1, Callback)
	-- upvalues: ShopDebugLoggerModule (copy), LogCounterModule (copy), PrefetchOnJoinFiredPrimaryPathCounterModule (copy), PrefetchOnJoinFiredFallbackPathCounterModule (copy), GetInExperienceShopStoreModule (copy), FFlagShopPrefetchProductInfoModule (copy), FIntShopPrefetchMaxRetriesModule (copy), FIntShopPrefetchRetryBackoffMsModule (copy), ConstantsModule (copy), PrefetchOnJoinRetriedCounterModule (copy), ScheduleRetryModule (copy), SignalsModule (copy)
	ShopDebugLoggerModule.logLazy(function(): string
		-- upvalues: p1 (copy)
		return "prefetchShopDataOnGameJoin: triggerPrefetch path=" .. p1
	end)
	
	if p1 == "primary" then
		LogCounterModule(PrefetchOnJoinFiredPrimaryPathCounterModule)
	else
		LogCounterModule(PrefetchOnJoinFiredFallbackPathCounterModule)
	end
	local InExperienceShopStoreModule = GetInExperienceShopStoreModule(false)
	local StartTimerResult = ShopDebugLoggerModule.startTimer()
	
	local function v28() --[[ Line: 84 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: FFlagShopPrefetchProductInfoModule (upval), ShopDebugLoggerModule (upval), InExperienceShopStoreModule (copy)
		if FFlagShopPrefetchProductInfoModule then
			ShopDebugLoggerModule.log("prefetchShopDataOnGameJoin: starting fetchAllShopData")
			InExperienceShopStoreModule.fetchAllShopData()
		else
			ShopDebugLoggerModule.log("prefetchShopDataOnGameJoin: starting prefetchWidgetsOnly")
			InExperienceShopStoreModule.prefetchWidgetsOnly()
		end
	end
	
	if Callback then
		local FIntShopPrefetchRetryBackoffMsModuleRatio = FIntShopPrefetchRetryBackoffMsModule / 1000
		local FIntShopPrefetchMaxRetriesModule1 = FIntShopPrefetchMaxRetriesModule
		
		local function tryFetch()
			-- upvalues: ShopDebugLoggerModule (upval), FIntShopPrefetchMaxRetriesModule (copy), FIntShopPrefetchMaxRetriesModule1 (ref), FFlagShopPrefetchProductInfoModule (upval), InExperienceShopStoreModule (copy), ConstantsModule (upval), FIntShopPrefetchRetryBackoffMsModuleRatio (copy), LogCounterModule (upval), PrefetchOnJoinRetriedCounterModule (upval), ScheduleRetryModule (upval), tryFetch (copy), StartTimerResult (copy), Callback (copy), GetInExperienceShopStoreModule (upval), SignalsModule (upval), v28 (copy)
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: FIntShopPrefetchMaxRetriesModule (upval), FIntShopPrefetchMaxRetriesModule1 (upval)
				return "prefetchShopDataOnGameJoin: attempt=" .. FIntShopPrefetchMaxRetriesModule - FIntShopPrefetchMaxRetriesModule1 + 1 .. " of " .. FIntShopPrefetchMaxRetriesModule + 1
			end)
			v28()
			local function v32(Error, Categories)
				-- upvalues: ConstantsModule (upval), FIntShopPrefetchMaxRetriesModule1 (upval), ShopDebugLoggerModule (upval), FIntShopPrefetchRetryBackoffMsModuleRatio (upval), LogCounterModule (upval), PrefetchOnJoinRetriedCounterModule (upval), ScheduleRetryModule (upval), tryFetch (upval), StartTimerResult (upval), Callback (upval)
				local Flag = false
				
				if Error == nil then
					Flag = false
					
					for _, Category in Categories do
						if Category.id ~= ConstantsModule.HOME_CATEGORY_ID then
							Flag = true
							break
						end
					end
				end
				if Error ~= nil and FIntShopPrefetchMaxRetriesModule1 > 0 then
					FIntShopPrefetchMaxRetriesModule1 -= 1
					ShopDebugLoggerModule.logLazy(function(): string
						-- upvalues: FIntShopPrefetchMaxRetriesModule1 (upval), FIntShopPrefetchRetryBackoffMsModuleRatio (upval)
						return "prefetchShopDataOnGameJoin: error, retrying attemptsRemaining=" .. FIntShopPrefetchMaxRetriesModule1 .. " backoffSeconds=" .. FIntShopPrefetchRetryBackoffMsModuleRatio
					end)
					LogCounterModule(PrefetchOnJoinRetriedCounterModule)
					ScheduleRetryModule(FIntShopPrefetchRetryBackoffMsModuleRatio, tryFetch)
				else
					ShopDebugLoggerModule.logElapsedLazy(function(): string
						-- upvalues: Flag (copy)
						return "prefetchShopDataOnGameJoin: settled hasItems=" .. tostring(Flag)
					end, StartTimerResult)
					Callback(Flag)
				end
			end
			
			local InExperienceShopStoreModule1 = GetInExperienceShopStoreModule(false)
			local Enabled = false
			local Callback1 = nil
			Callback1 = SignalsModule.createEffect(function(p2)
				-- upvalues: Enabled (ref), InExperienceShopStoreModule1 (copy), v32 (copy), Callback1 (ref)
				if Enabled then return end
				if not InExperienceShopStoreModule1.getLoading(p2) then
					local Categories = InExperienceShopStoreModule1.getCategories(p2)
					local Error = InExperienceShopStoreModule1.getError(p2)
					Enabled = true
					task.spawn(function()
						-- upvalues: v32 (upval), Error (copy), Categories (copy)
						v32(Error, Categories)
					end)
					task.defer(function()
						-- upvalues: Callback1 (upval)
						if Callback1 then
							Callback1()
						end
					end)
				end
			end)
		end
		
		tryFetch()
		
		return
	end
	if FFlagShopPrefetchProductInfoModule then
		ShopDebugLoggerModule.log("prefetchShopDataOnGameJoin: starting fetchAllShopData")
		InExperienceShopStoreModule.fetchAllShopData()
	else
		ShopDebugLoggerModule.log("prefetchShopDataOnGameJoin: starting prefetchWidgetsOnly")
		InExperienceShopStoreModule.prefetchWidgetsOnly()
	end
end

return function(p2)
	-- upvalues: FFlagEnableShopPrefetchModule (copy), ShopDebugLoggerModule (copy), WhenJoinSettlesModule (copy), FIntShopPrefetchDelayMsModule (copy), triggerPrefetch (copy), SchedulePrefetchDelayModule (copy)
	if FFlagEnableShopPrefetchModule then
		ShopDebugLoggerModule.log("prefetchShopDataOnGameJoin: waiting for join to settle")
		WhenJoinSettlesModule(function(p3)
			-- upvalues: ShopDebugLoggerModule (upval), FIntShopPrefetchDelayMsModule (upval), triggerPrefetch (upval), p2 (copy), SchedulePrefetchDelayModule (upval)
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: p3 (copy)
				return "prefetchShopDataOnGameJoin: join settled path=" .. p3
			end)
			
			if FIntShopPrefetchDelayMsModule <= 0 then
				triggerPrefetch(p3, p2)
			else
				SchedulePrefetchDelayModule(FIntShopPrefetchDelayMsModule / 1000, function()
					-- upvalues: triggerPrefetch (upval), p3 (copy), p2 (upval)
					triggerPrefetch(p3, p2)
				end)
			end
		end)
	end
end