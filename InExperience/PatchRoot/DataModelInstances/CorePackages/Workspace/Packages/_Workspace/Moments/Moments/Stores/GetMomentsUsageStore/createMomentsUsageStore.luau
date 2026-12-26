-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local HttpClientModule = require(Parent.HttpClient)
local MomentsCommonModule = require(Parent.MomentsCommon)
local CreateMomentsUsageHeartbeatModule = require(Parent.MomentsCommon.createMomentsUsageHeartbeat)
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local FIntMomentsUsageHeartbeatIntervalSecModule = require(Moments.Flags.FIntMomentsUsageHeartbeatIntervalSec)
local FIntMomentsUsageResumePollSecModule = require(Moments.Flags.FIntMomentsUsageResumePollSec)
local Analytics = MomentsCommonModule.Analytics

local function defaultPostHeartbeat()
	-- upvalues: Parent (copy), HttpClientModule (copy)
	return HttpClientModule.asPromise(require(Parent.DataHydration.MomentsPostMomentsUsageHeartbeat)())
end

local function defaultGetUsage()
	-- upvalues: Parent (copy), HttpClientModule (copy)
	return HttpClientModule.asPromise(require(Parent.DataHydration.MomentsGetMomentsUsage)())
end

local function defaultGetHasDailyLimit(p1)
	-- upvalues: MomentsCommonModule (copy)
	return MomentsCommonModule.Stores.GetMomentsCapabilities(false).getHasDailyLimit(p1)
end

local function defaultGetIsInExperience(p1)
	-- upvalues: Moments (copy)
	return require(Moments.Stores.GetMomentsPreferencesStore)(false).getIsTeleporting(p1)
end

local function defaultLifecycleObserver()
	local Success, Result = pcall(function()
		return game:GetService("AppLifecycleObserverService")
	end)
	
	return if Success then Result else nil
end

return function(p1)
	-- upvalues: defaultPostHeartbeat (copy), defaultGetUsage (copy), defaultGetHasDailyLimit (copy), defaultGetIsInExperience (copy), SignalsModule (copy), CreateMomentsUsageHeartbeatModule (copy), FIntMomentsUsageHeartbeatIntervalSecModule (copy), Analytics (copy), FIntMomentsUsageResumePollSecModule (copy)
	local p2 = p1 or {}
	local PostHeartbeat = p2.postHeartbeat or defaultPostHeartbeat
	local GetUsage = p2.getUsage or defaultGetUsage
	local GetHasDailyLimit = p2.getHasDailyLimit or defaultGetHasDailyLimit
	local GetIsInExperience = p2.getIsInExperience or defaultGetIsInExperience
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local v1 = false
	local Foregrounded = true
	local v2 = false
	local IsWatching = false
	local Flag = false
	local v3 = nil
	local MomentsSessionHeartbeat = nil
	
	local function reconcile()
		-- upvalues: Signal (copy), v3 (ref), v1 (ref), IsWatching (ref), MomentsSessionHeartbeat (ref)
		local SignalResult = Signal(false)
		v3.setSuspended(SignalResult or not v1)
		local IsWatching1 = SignalResult and v3.getIsWatching()
		
		if IsWatching1 ~= IsWatching then
			IsWatching = IsWatching1
			
			if IsWatching1 then
				MomentsSessionHeartbeat.start("time_limit_poll")
				
				return
			end
			MomentsSessionHeartbeat.stop()
		end
	end
	
	local function markLimitReached(LimitSeconds) --[[ Line: 125 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Signal2_1 (copy), Signal2 (copy), reconcile (copy)
		Signal2_1(LimitSeconds)
		Signal2(true)
		reconcile()
	end
	
	local function applyUsage(Result)
		-- upvalues: Flag (ref), Signal2_1 (copy), Signal2 (copy), reconcile (copy), Signal (copy), markLimitReached (copy)
		if Flag then return end
		if Result.limitSeconds >= 0 and Result.remainingSeconds <= 0 then
			markLimitReached(Result.limitSeconds)
			
			return
		end
		if Signal(false) then
			Signal2(false)
			reconcile()
		end
	end
	
	local function ignoreFailure() end
	
	local function checkUsage() --[[ Line: 150 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: GetUsage (copy), applyUsage (copy), ignoreFailure (copy)
		GetUsage():andThen(applyUsage):catch(ignoreFailure)
	end
	
	v3 = CreateMomentsUsageHeartbeatModule(FIntMomentsUsageHeartbeatIntervalSecModule, function()
		-- upvalues: PostHeartbeat (copy), applyUsage (copy), ignoreFailure (copy)
		PostHeartbeat():andThen(applyUsage):catch(ignoreFailure)
	end, function(p3)
		-- upvalues: Signal (copy), GetUsage (copy), applyUsage (copy), ignoreFailure (copy), checkUsage (copy)
		if p3 and Signal(false) then
			checkUsage()
		end
	end, p2.scheduler, p2.clock)
	MomentsSessionHeartbeat = Analytics.createMomentsSessionHeartbeat(FIntMomentsUsageResumePollSecModule, function(_)
		-- upvalues: GetUsage (copy), applyUsage (copy), ignoreFailure (copy), checkUsage (copy)
		checkUsage()
	end, p2.scheduler)
	
	local function applyForeground() --[[ Line: 169 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: v3 (ref), Foregrounded (ref), v2 (ref), reconcile (copy)
		v3.setForegrounded(Foregrounded and not v2)
		reconcile()
	end
	
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: v1 (ref), GetHasDailyLimit (copy), reconcile (copy)
		v1 = GetHasDailyLimit(p3)
		reconcile()
	end)
	local Effect1 = SignalsModule.createEffect(function(p3)
		-- upvalues: v2 (ref), GetIsInExperience (copy), v3 (ref), Foregrounded (ref), reconcile (copy), applyForeground (copy)
		v2 = GetIsInExperience(p3)
		applyForeground()
	end)
	
	local function setTabFocused(p3) --[[ Line: 183 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: v3 (ref), reconcile (copy)
		v3.setTabFocused(p3)
		reconcile()
	end
	
	local function setForegrounded(Value)
		-- upvalues: Foregrounded (ref), v3 (ref), v2 (ref), reconcile (copy), applyForeground (copy)
		Foregrounded = Value
		applyForeground()
	end
	
	local Count = 0
	
	local function retainWatching()
		-- upvalues: Count (ref), v3 (ref), reconcile (copy), setTabFocused (copy)
		Count += 1
		setTabFocused(true)
		local Flag = false
		
		return function()
			-- upvalues: Flag (ref), Count (upval), v3 (upval), reconcile (upval), setTabFocused (upval)
			if not Flag then
				Flag = true
				Count -= 1
				setTabFocused(Count > 0)
			end
		end
	end
	
	local LifecycleObserver = p2.lifecycleObserver
	
	if not LifecycleObserver then
		local Success, Result = pcall(function()
			return game:GetService("AppLifecycleObserverService")
		end)
		LifecycleObserver = if Success then Result else nil
	end
	local List = {}
	
	if LifecycleObserver ~= nil then
		table.insert(List, LifecycleObserver.OnHide:Connect(function()
			-- upvalues: Foregrounded (ref), v3 (ref), v2 (ref), reconcile (copy), applyForeground (copy)
			Foregrounded = false
			applyForeground()
		end))
		table.insert(List, LifecycleObserver.OnUnhide:Connect(function()
			-- upvalues: Foregrounded (ref), v3 (ref), v2 (ref), reconcile (copy), applyForeground (copy)
			Foregrounded = true
			applyForeground()
		end))
	end
	return {
		getIsLimitReached = Signal,
		getLimitSeconds = Signal1,
		markLimitReached = markLimitReached,
		checkForMoreTime = function()
			-- upvalues: Signal (copy), GetUsage (copy), applyUsage (copy), ignoreFailure (copy), checkUsage (copy)
			if Signal(false) then
				checkUsage()
			end
		end,
		setTabFocused = setTabFocused,
		setForegrounded = setForegrounded,
		retainWatching = retainWatching,
		dispose = function()
			-- upvalues: Flag (ref), Effect (copy), Effect1 (copy), v3 (ref), MomentsSessionHeartbeat (ref), List (copy)
			Flag = true
			Effect()
			Effect1()
			v3.stop()
			MomentsSessionHeartbeat.stop()
			
			for _, Connection in List do
				Connection:Disconnect()
			end
		end
	}
end